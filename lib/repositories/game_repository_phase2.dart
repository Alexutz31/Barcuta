part of 'game_repository.dart';

extension GameRepositoryPhase2 on GameRepository {

  /// Play cards in Phase 2 and assign penalties
  Future<void> playCardsInPhase2({
    required String gameId,
    required String playerId,
    required int rank,
    required int count,
    required String targetPlayerId,
    required int multiplier,
  }) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
    final targetPlayerRef = gameRef.collection(FirestorePaths.players).doc(targetPlayerId);

    await _firestore.runTransaction((tx) async {
      // DO ALL READS FIRST
      final playerSnap = await tx.get(playerRef);
      final targetPlayerSnap = await tx.get(targetPlayerRef);
      final gameSnap = await tx.get(gameRef);

      if (!playerSnap.exists || !targetPlayerSnap.exists || !gameSnap.exists) {
        throw Exception('Required documents not found');
      }

      final playerData = playerSnap.data()!;
      final targetPlayerData = targetPlayerSnap.data()!;
      final gameData = gameSnap.data()!;

      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];
      final targetPenalties = (targetPlayerData[FirestorePaths.penalties] as int?) ?? 0;
      final targetPenaltyRecords = (targetPlayerData[FirestorePaths.penaltyRecords] as List?)?.cast<Map<String, dynamic>>() ?? [];
      final discardPile = (gameData[FirestorePaths.discardPile] as List?)?.cast<int>() ?? [];
      final currentSeries = gameData[FirestorePaths.currentSeries] as int? ?? 0;
      final playerName = playerData[FirestorePaths.name] as String? ?? playerId;

      // Find cards of the specified rank in player's hand
      final cardsToPlay = <int>[];
      final remainingHand = <int>[];

      for (final cardId in hand) {
        final card = PlayingCard(id: cardId);
        if (card.rank == rank && cardsToPlay.length < count) {
          cardsToPlay.add(cardId);
        } else {
          remainingHand.add(cardId);
        }
      }

      if (cardsToPlay.length != count) {
        throw Exception('Not enough cards of rank $rank in hand');
      }

      // NOW DO ALL WRITES
      // Update player's hand
      tx.update(playerRef, {FirestorePaths.hand: remainingHand});

      // Add penalties to target player
      final penaltiesToAdd = count * multiplier;
      final newPenaltyRecord = {
        'fromPlayerId': playerId,
        'fromPlayerName': playerName,
        'amount': penaltiesToAdd,
        'series': currentSeries,
      };

      tx.update(targetPlayerRef, {
        FirestorePaths.penalties: targetPenalties + penaltiesToAdd,
        FirestorePaths.penaltyRecords: [...targetPenaltyRecords, newPenaltyRecord],
      });

      // Add played cards to discard pile
      tx.update(gameRef, {
        FirestorePaths.discardPile: [...discardPile, ...cardsToPlay],
      });
    });

    // No automatic turn advancement - players can play simultaneously
  }


  /// Play multiple ranks in Phase 2 and assign penalties in a single transaction
  Future<void> playMultipleCardsInPhase2({
    required String gameId,
    required String playerId,
    required Map<int, int> rankCounts, // rank -> count
    required String targetPlayerId,
    required int multiplier,
  }) async {
    if (rankCounts.isEmpty) return;

    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
    final targetPlayerRef = gameRef.collection(FirestorePaths.players).doc(targetPlayerId);

    await _firestore.runTransaction((tx) async {
      // Reads
      final playerSnap = await tx.get(playerRef);
      final targetPlayerSnap = await tx.get(targetPlayerRef);
      final gameSnap = await tx.get(gameRef);

      if (!playerSnap.exists || !targetPlayerSnap.exists || !gameSnap.exists) {
        throw Exception('Required documents not found');
      }

      final playerData = playerSnap.data()!;
      final targetPlayerData = targetPlayerSnap.data()!;
      final gameData = gameSnap.data()!;

      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];
      final discardPile = (gameData[FirestorePaths.discardPile] as List?)?.cast<int>() ?? [];
      final currentSeries = gameData[FirestorePaths.currentSeries] as int? ?? 0;
      final playerName = playerData[FirestorePaths.name] as String? ?? playerId;

      final targetPenalties = (targetPlayerData[FirestorePaths.penalties] as int?) ?? 0;
      final targetPenaltyRecords = (targetPlayerData[FirestorePaths.penaltyRecords] as List?)?.cast<Map<String, dynamic>>() ?? [];

      // Prepare to collect cards to play per rank
      final needed = Map<int, int>.from(rankCounts);
      final cardsToPlay = <int>[];
      final remainingHand = <int>[];

      for (final cardId in hand) {
        final rank = PlayingCard(id: cardId).rank;
        final need = needed[rank] ?? 0;
        if (need > 0) {
          cardsToPlay.add(cardId);
          needed[rank] = need - 1;
        } else {
          remainingHand.add(cardId);
        }
      }

      // Validate all requested ranks satisfied
      final unmet = needed.entries.where((e) => e.value > 0).toList();
      if (unmet.isNotEmpty) {
        final details = unmet.map((e) => '${e.key}x${e.value}').join(', ');
        throw Exception('Not enough cards to play for ranks: $details');
      }

      // Writes
      tx.update(playerRef, {FirestorePaths.hand: remainingHand});

      final totalCount = rankCounts.values.fold<int>(0, (a, b) => a + b);
      final penaltiesToAdd = totalCount * multiplier;
      final newPenaltyRecord = {
        'fromPlayerId': playerId,
        'fromPlayerName': playerName,
        'amount': penaltiesToAdd,
        'series': currentSeries,
      };

      tx.update(targetPlayerRef, {
        FirestorePaths.penalties: targetPenalties + penaltiesToAdd,
        FirestorePaths.penaltyRecords: [...targetPenaltyRecords, newPenaltyRecord],
      });

      tx.update(gameRef, {
        FirestorePaths.discardPile: [...discardPile, ...cardsToPlay],
      });
    });
  }

  /// Toggle a player's vote to advance to the next series
  Future<void> toggleAdvanceVote({
    required String gameId,
    required String playerId,
  }) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    bool allPlayersVoted = false;

    await _firestore.runTransaction((tx) async {
      // DO ALL READS FIRST
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final data = gameSnap.data()!;
      final playerOrder = (data[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? [];
      final advanceVotes = (data[FirestorePaths.advanceVotes] as List?)?.cast<String>() ?? [];
      final currentSeries = data[FirestorePaths.currentSeries] as int? ?? 0;

      // Toggle the vote
      final updatedVotes = List<String>.from(advanceVotes);
      if (updatedVotes.contains(playerId)) {
        updatedVotes.remove(playerId); // Cancel vote
      } else {
        updatedVotes.add(playerId); // Add vote
      }

      // Check if all players have voted
      allPlayersVoted = playerOrder.every((id) => updatedVotes.contains(id));

      // NOW DO ALL WRITES
      if (allPlayersVoted) {
        // First, mark voting as complete to show delay state
        tx.update(gameRef, {
          FirestorePaths.advanceVotes: updatedVotes,
          FirestorePaths.votingComplete: true,
        });
      } else {
        // Just update the votes
        tx.update(gameRef, {
          FirestorePaths.advanceVotes: updatedVotes,
          FirestorePaths.votingComplete: false,
        });
      }
    });

    // If all players voted, wait and then advance in a separate transaction
    if (allPlayersVoted) {
        // Add a delay before advancing to give players time to see the final vote
        await Future.delayed(const Duration(seconds: 3));

        // Start a new transaction for the advancement
        await _firestore.runTransaction((tx) async {
          // Re-read game state
          final gameSnap = await tx.get(gameRef);
          if (!gameSnap.exists) return;

          final data = gameSnap.data()!;
          final playerOrder = (data[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? [];
          final currentSeries = data[FirestorePaths.currentSeries] as int? ?? 0;
          final deck = (data[FirestorePaths.deck] as List?)?.cast<int>() ?? [];
          final drawIndex = data[FirestorePaths.drawIndex] as int? ?? 0;

          // Re-read player data if going to Phase 3
          List<Map<String, dynamic>>? phase3PlayersData;
          if (currentSeries + 1 >= 5) {
            final playerSnapshots = <DocumentSnapshot>[];
            for (final playerId in playerOrder) {
              final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
              final playerSnap = await tx.get(playerRef);
              playerSnapshots.add(playerSnap);
            }
            phase3PlayersData = playerSnapshots.map((snap) => snap.data() as Map<String, dynamic>).toList();
          }

        // All players voted, advance to next series
        final nextSeries = currentSeries + 1;

        // Reset penalty records for all players
        for (final playerId in playerOrder) {
          final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
          tx.update(playerRef, {
            FirestorePaths.penaltyRecords: <Map<String, dynamic>>[], // Reset penalty records
          });
        }

        if (nextSeries >= 5) {
          // All 5 series complete, move to Phase 3
          await _startPhase3(tx, gameRef, phase3PlayersData!, deck, drawIndex);
        } else {
          // Start next series
          final cardsToDeal = 5 - nextSeries; // Series 0=5 cards, 1=4 cards, etc.

          if (drawIndex + cardsToDeal > deck.length) {
            throw Exception('Not enough cards in deck for series ${nextSeries + 1}');
          }

          final commonTableCards = deck.sublist(drawIndex, drawIndex + cardsToDeal);

          tx.update(gameRef, {
            FirestorePaths.currentSeries: nextSeries,
            FirestorePaths.commonTable: commonTableCards,
            FirestorePaths.drawIndex: drawIndex + cardsToDeal,
            FirestorePaths.advanceVotes: <String>[], // Reset votes for next series
            FirestorePaths.votingComplete: false, // Reset voting complete flag
          });
        }
        });
      }
  }





  String _generate4DigitCode() {
    final n = _rng.nextInt(10000); // 0..9999
    return n.toString().padLeft(4, '0');
  }

}
