part of 'game_repository.dart';

extension GameRepositoryPhase1 on GameRepository {

  /// Advance to next player in current question, or next question if all players answered
  Future<void> advancePhase1Turn(String gameId) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final data = gameSnap.data()!;
      final playerOrder = (data[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? [];
      final currentPlayerIndex = data[FirestorePaths.currentPlayerIndex] as int? ?? 0;
      final currentQuestionIndex = data[FirestorePaths.currentQuestionIndex] as int? ?? 0;
      final lastResults = Map<String, dynamic>.from((data[FirestorePaths.phase1LastResults] as Map?) ?? {});

      final nextPlayerIndex = currentPlayerIndex + 1;

      if (nextPlayerIndex >= playerOrder.length) {
        // All players answered current question, move to next question
        if (currentQuestionIndex < 3) {
          // Move to next question, reset to first player
          // Clear tint for the next current player (index 0)
          if (playerOrder.isNotEmpty) {
            lastResults.remove(playerOrder[0]);
          }
          tx.update(gameRef, {
            FirestorePaths.currentQuestionIndex: currentQuestionIndex + 1,
            FirestorePaths.currentPlayerIndex: 0,
            FirestorePaths.phase1LastResults: lastResults,
          });
        } else {
          // All players completed all 4 questions, move to Phase 2
          // Important: do not write before _startPhase2 reads within this transaction.
          await _startPhase2(tx, gameRef);
        }
      } else {
        // Move to next player for same question
        // Clear tint for the next current player
        if (nextPlayerIndex >= 0 && nextPlayerIndex < playerOrder.length) {
          lastResults.remove(playerOrder[nextPlayerIndex]);
        }
        tx.update(gameRef, {
          FirestorePaths.currentPlayerIndex: nextPlayerIndex,
          FirestorePaths.phase1LastResults: lastResults,
        });
      }
    });
  }

  Future<void> setPhase1LastResult({required String gameId, required String playerId, required bool isCorrect}) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    await gameRef.set({
      FirestorePaths.phase1LastResults: {playerId: isCorrect},
    }, SetOptions(merge: true));
  }

  /// Start Phase 2 by dealing cards to common table
  Future<void> _startPhase2(Transaction tx, DocumentReference gameRef) async {
    // Deal 5 cards to common table for first series
    final gameSnap = await tx.get(gameRef);
    if (!gameSnap.exists) return;

    final data = gameSnap.data() as Map<String, dynamic>;
    final deck = (data[FirestorePaths.deck] as List?)?.cast<int>() ?? [];
    final drawIndex = data[FirestorePaths.drawIndex] as int? ?? 0;

    if (drawIndex + 5 > deck.length) {
      throw Exception('Not enough cards in deck for Phase 2');
    }

    final commonTableCards = deck.sublist(drawIndex, drawIndex + 5);

    tx.update(gameRef, {
      FirestorePaths.phase: 'phase2',
      FirestorePaths.currentSeries: 0, // First series (5 cards, 1x multiplier)
      FirestorePaths.commonTable: commonTableCards,
      FirestorePaths.drawIndex: drawIndex + 5,
      FirestorePaths.discardPile: <int>[],
      FirestorePaths.advanceVotes: <String>[], // No votes initially
      FirestorePaths.phase1LastResults: <String, dynamic>{}, // clear phase 1 tints
    });
  }

}
