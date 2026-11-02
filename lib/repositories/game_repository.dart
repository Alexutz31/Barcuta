import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../constants/firestore_paths.dart';
import '../models/playing_card.dart';

class GameRepository {
  final FirebaseFirestore _firestore;
  final math.Random _rng;

  GameRepository({required FirebaseFirestore firestore, math.Random? rng})
      : _firestore = firestore,
        _rng = rng ?? math.Random.secure();

  /// Creates a new game with a unique 4-digit code and a shuffled deck.
  /// Also creates the host as the first player in the room.
  /// Returns (gameId, hostPlayerId).
  Future<(String gameId, String hostPlayerId)> hostGame({
    required String hostName,
    int maxPlayers = GameConstants.maxPlayers,
  }) async {
    // Generate a unique 4-digit code. Retry a few times on collision.
    const int maxAttempts = 8;
    String code = _generate4DigitCode();
    for (int attempt = 0; attempt < maxAttempts; attempt++) {
      final exists = await _codeExists(code);
      if (!exists) break;
      code = _generate4DigitCode();
    }

    final deck = PlayingCard.shuffledDeckIds(random: _rng);
    final gamesCol = _firestore.collection(FirestorePaths.games);
    final gameDoc = gamesCol.doc();

    final playersCol = gameDoc.collection(FirestorePaths.players);
    final hostPlayerRef = playersCol.doc();

    final batch = _firestore.batch();
    batch.set(gameDoc, {
      FirestorePaths.id: gameDoc.id,
      FirestorePaths.code: code,
      FirestorePaths.phase: 'created',
      FirestorePaths.deck: deck,
      FirestorePaths.drawIndex: 0,
      FirestorePaths.gameHand: <int>[],
      FirestorePaths.createdAt: FieldValue.serverTimestamp(),
      FirestorePaths.maxPlayers: maxPlayers,
      FirestorePaths.playerCount: 1, // host is first player
    });

    batch.set(hostPlayerRef, {
      FirestorePaths.id: hostPlayerRef.id,
      FirestorePaths.name: hostName,
      FirestorePaths.hand: <int>[],
      FirestorePaths.joinedAt: FieldValue.serverTimestamp(),
      FirestorePaths.penalties: 0,
    });

    await batch.commit();
    return (gameDoc.id, hostPlayerRef.id);
  }

  /// Draw N cards from the deck and return their ids. Only updates drawIndex,
  /// not any hand. Use helpers below to push into game or player hands.
  Future<List<int>> draw({required String gameId, required int count}) async {
    assert(count > 0);
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    return _firestore.runTransaction((tx) async {
      final snap = await tx.get(gameRef);
      final data = snap.data();
      final deck = (data?[FirestorePaths.deck] as List?)?.cast<int>() ?? const <int>[];
      final drawIndex = (data?[FirestorePaths.drawIndex] as int?) ?? 0;
      final next = drawIndex + count;
      if (next > deck.length) {
        // Not enough cards; return remaining
        final drawn = deck.sublist(drawIndex);
        tx.update(gameRef, {FirestorePaths.drawIndex: deck.length});
        return drawn;
      }
      final drawn = deck.sublist(drawIndex, next);
      tx.update(gameRef, {FirestorePaths.drawIndex: next});
      return drawn;
    });
  }

  /// Draws cards and appends them to the central gameHand array.
  Future<List<int>> drawToGameHand({required String gameId, required int count}) async {
    assert(count > 0);
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    return _firestore.runTransaction((tx) async {
      final snap = await tx.get(gameRef);
      final data = snap.data();
      final deck = (data?[FirestorePaths.deck] as List?)?.cast<int>() ?? const <int>[];
      final drawIndex = (data?[FirestorePaths.drawIndex] as int?) ?? 0;
      final gameHand = (data?[FirestorePaths.gameHand] as List?)?.cast<int>() ?? const <int>[];
      final available = deck.length - drawIndex;
      final take = count <= available ? count : available;
      final next = drawIndex + take;
      final drawn = deck.sublist(drawIndex, next);
      final newHand = <int>[...gameHand, ...drawn];
      tx.update(gameRef, {
        FirestorePaths.drawIndex: next,
        FirestorePaths.gameHand: newHand,
      });
      return drawn;
    });
  }

  /// Draws cards and appends them to a player's hand under games/{gameId}/players/{playerId}.
  Future<List<int>> drawToPlayerHand({
    required String gameId,
    required String playerId,
    required int count,
  }) async {
    assert(count > 0);
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
    return _firestore.runTransaction((tx) async {
      final gameSnap = await tx.get(gameRef);
      final game = gameSnap.data();
      final deck = (game?[FirestorePaths.deck] as List?)?.cast<int>() ?? const <int>[];
      final drawIndex = (game?[FirestorePaths.drawIndex] as int?) ?? 0;

      final playerSnap = await tx.get(playerRef);
      final player = playerSnap.data();
      final hand = (player?[FirestorePaths.hand] as List?)?.cast<int>() ?? const <int>[];

      final available = deck.length - drawIndex;
      final take = count <= available ? count : available;
      final next = drawIndex + take;
      final drawn = deck.sublist(drawIndex, next);

      final newHand = <int>[...hand, ...drawn];
      tx.update(gameRef, {FirestorePaths.drawIndex: next});
      if (playerSnap.exists) {
        tx.update(playerRef, {FirestorePaths.hand: newHand});
      } else {
        tx.set(playerRef, {
          FirestorePaths.id: playerId,
          FirestorePaths.hand: newHand,
          FirestorePaths.joinedAt: FieldValue.serverTimestamp(),
          FirestorePaths.name: playerId,
        });
      }
      return drawn;
    });
  }

  /// Streams to allow listeners to keep UIs in sync.
  Stream<DocumentSnapshot<Map<String, dynamic>>> watchGame(String gameId) =>
      _firestore.collection(FirestorePaths.games).doc(gameId).snapshots();

  Stream<QuerySnapshot<Map<String, dynamic>>> watchPlayers(String gameId) =>
      _firestore.collection(FirestorePaths.games).doc(gameId).collection(FirestorePaths.players).snapshots();

  Future<void> startGame(String gameId) async {
    final ref = _firestore.collection(FirestorePaths.games).doc(gameId);

    // Get all players to set up player order
    final playersSnap = await ref.collection(FirestorePaths.players).get();
    final playerIds = playersSnap.docs.map((doc) => doc.id).toList();

    // Shuffle player order for fairness
    playerIds.shuffle(_rng);

    await ref.update({
      FirestorePaths.phase: 'phase1',
      FirestorePaths.playerOrder: playerIds,
      FirestorePaths.currentPlayerIndex: 0,
      FirestorePaths.currentQuestionIndex: 0,
    });
  }

  Future<void> leaveGame({required String gameId, required String playerId}) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
    await _firestore.runTransaction((tx) async {
      // Read game state
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;
      final data = gameSnap.data();
      final count = (data?[FirestorePaths.playerCount] as int?) ?? 0;
      final phase = data?[FirestorePaths.phase] as String?;
      final playerOrder = (data?[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? <String>[];
      final boatPlayers = (data?[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? <String>[];
      final advanceVotes = (data?[FirestorePaths.advanceVotes] as List?)?.cast<String>() ?? <String>[];
      final phase3Votes = Map<String, bool>.from((data?[FirestorePaths.phase3Votes] as Map?) ?? {});
      final formerPlayers = (data?[FirestorePaths.formerPlayers] as List?)?.cast<String>() ?? <String>[];
      int currentPlayerIndex = data?[FirestorePaths.currentPlayerIndex] as int? ?? 0;

      // Remove player from order and related lists
      final removedIndex = playerOrder.indexOf(playerId);
      if (removedIndex != -1) {
        playerOrder.removeAt(removedIndex);
        if (currentPlayerIndex > removedIndex) {
          currentPlayerIndex -= 1;
        }
        if (currentPlayerIndex >= playerOrder.length) {
          currentPlayerIndex = playerOrder.isEmpty ? 0 : 0; // reset to first if needed
        }
      }

      // Phase-specific cleanups
      final updatedAdvanceVotes = List<String>.from(advanceVotes)..remove(playerId);
      final updatedBoatPlayers = List<String>.from(boatPlayers)..remove(playerId);
      final updatedPhase3Votes = Map<String, bool>.from(phase3Votes)..remove(playerId);

      // Track former players for Phase 1 display
      final updatedFormerPlayers = List<String>.from(formerPlayers);
      if (!updatedFormerPlayers.contains(playerId)) {
        updatedFormerPlayers.add(playerId);
      }

      // Delete player doc
      tx.delete(playerRef);

      // Write updates
      tx.update(gameRef, {
        FirestorePaths.playerCount: count > 0 ? count - 1 : 0,
        FirestorePaths.playerOrder: playerOrder,
        FirestorePaths.currentPlayerIndex: currentPlayerIndex,
        FirestorePaths.advanceVotes: updatedAdvanceVotes,
        FirestorePaths.boatPlayers: updatedBoatPlayers,
        FirestorePaths.phase3Votes: updatedPhase3Votes,
        FirestorePaths.formerPlayers: updatedFormerPlayers,
      });
    });
  }

  Future<void> destroyGame(String gameId) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);
    await gameRef.update({FirestorePaths.phase: 'destroyed'});
  }

  /// Find game by code and create/join a player within limits.
  /// Returns the tuple (gameId, playerId).
  Future<(String gameId, String playerId)> joinGame({
    required String code,
    required String playerName,
    String? preferPlayerId,
  }) async {
    code = code.trim();
    assert(code.length == 4);

    final query = await _firestore
        .collection(FirestorePaths.games)
        .where(FirestorePaths.code, isEqualTo: code)
        .limit(1)
        .get();
    if (query.docs.isEmpty) {
      throw StateError('game_not_found');
    }
    final gameDoc = query.docs.first.reference;

    final result = await _firestore.runTransaction<(String, String)>((tx) async {
      final snap = await tx.get(gameDoc);
      final data = snap.data();
      if (data == null) throw StateError('game_not_found');

      final maxPlayers = (data[FirestorePaths.maxPlayers] as int?) ?? GameConstants.maxPlayers;
      final playerCount = (data[FirestorePaths.playerCount] as int?) ?? 0;
      if (playerCount >= maxPlayers) {
        throw StateError('game_full');
      }

      final playersCol = gameDoc.collection(FirestorePaths.players);
      final playerId = preferPlayerId ?? playersCol.doc().id;
      final playerRef = playersCol.doc(playerId);

      tx.set(playerRef, {
        FirestorePaths.id: playerId,
        FirestorePaths.name: playerName,
        FirestorePaths.hand: <int>[],
        FirestorePaths.joinedAt: FieldValue.serverTimestamp(),
        FirestorePaths.penalties: 0,
      });
      tx.update(gameDoc, {FirestorePaths.playerCount: playerCount + 1});
      return (gameDoc.id, playerId);
    });

    return (result.$1, result.$2);
  }

  Future<bool> _codeExists(String code) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.games)
        .where(FirestorePaths.code, isEqualTo: code)
        .limit(1)
        .get();
    return snapshot.docs.isNotEmpty;
  }

  /// Add penalty to a player
  Future<void> addPenalty({required String gameId, required String playerId}) async {
    final playerRef = _firestore
        .collection(FirestorePaths.games)
        .doc(gameId)
        .collection(FirestorePaths.players)
        .doc(playerId);

    await _firestore.runTransaction((tx) async {
      final playerSnap = await tx.get(playerRef);
      if (!playerSnap.exists) return;

      final currentPenalties = (playerSnap.data()?[FirestorePaths.penalties] as int?) ?? 0;
      tx.update(playerRef, {FirestorePaths.penalties: currentPenalties + 1});
    });
  }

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


      // Read all player documents to reset penalty records
      final playerSnapshots = <DocumentSnapshot>[];
      for (final playerId in playerOrder) {
        final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
        final playerSnap = await tx.get(playerRef);
        playerSnapshots.add(playerSnap);
      }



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

  /// Start Phase 3 by determining who enters the boat and setting up initial state
  Future<void> _startPhase3(Transaction tx, DocumentReference gameRef, List<Map<String, dynamic>> playersData, List<int> deck, int drawIndex) async {
    // Use pre-read player data to determine who has the most cards

    // Find players with most cards (at least 1)
    int maxCards = 0;
    final List<String> boatPlayers = [];

    for (final playerData in playersData) {
      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];
      if (hand.length > maxCards) {
        maxCards = hand.length;
        boatPlayers.clear();
        boatPlayers.add(playerData[FirestorePaths.id] as String);
      } else if (hand.length == maxCards && hand.isNotEmpty) {
        boatPlayers.add(playerData[FirestorePaths.id] as String);
      }
    }

    // If no one has cards, skip Phase 3
    if (maxCards == 0) {
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Phase 3 uses a brand new shuffled deck (no discarded cards from previous phases)
    debugPrint('Phase 3: Creating fresh deck for Phase 3');
    final freshDeck = PlayingCard.shuffledDeckIds(random: _rng);
    final freshDrawIndex = 0;

    // Deal 5 cards for the boat (4 face up + 1 face down) from the fresh deck
    if (freshDrawIndex + 5 > freshDeck.length) {
      // This should never happen with a fresh deck, but check anyway
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    final boatCards = freshDeck.sublist(freshDrawIndex, freshDrawIndex + 5);
    debugPrint('Phase 3: Fresh deck created with ${freshDeck.length} cards, dealt 5 boat cards');

    // Set all boat players to Step 1, others to Step 0 (not in boat)
    for (final playerData in playersData) {
      final playerId = playerData[FirestorePaths.id] as String;
      final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
      final boatStep = boatPlayers.contains(playerId) ? 1 : 0;
      tx.update(playerRef, {
        FirestorePaths.boatStep: boatStep,
      });
    }

    // Initialize Phase 3 game state with fresh deck
    tx.update(gameRef, {
      FirestorePaths.phase: 'phase3',
      FirestorePaths.deck: freshDeck, // Use fresh deck for Phase 3
      FirestorePaths.drawIndex: freshDrawIndex + 5, // Start after the 5 boat cards
      FirestorePaths.boatCards: boatCards,
      FirestorePaths.boatPlayers: boatPlayers,
      FirestorePaths.waveActive: true, // Start first wave
      FirestorePaths.currentFlipCard: null,
      FirestorePaths.currentFlipStep: null,
      FirestorePaths.step5Dedicated: false,
      FirestorePaths.revealedCards: <String, int>{}, // Empty revealed cards map
      FirestorePaths.phase3Votes: <String, bool>{}, // Empty votes map
      FirestorePaths.phase3VotingComplete: false,
      // Clear Phase 2 fields
      FirestorePaths.currentSeries: 0,
      FirestorePaths.commonTable: <int>[],
      FirestorePaths.advanceVotes: <String>[],
      FirestorePaths.votingComplete: false,
    });
  }



  /// Vote for a higher/lower choice in Phase 3 (synchronized voting)
  Future<void> votePhase3Choice({
    required String gameId,
    required String playerId,
    required bool isHigher,
  }) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      // Read all necessary data first
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      final phase = gameData[FirestorePaths.phase] as String?;
      if (phase != 'phase3') return;

      final waveActive = gameData[FirestorePaths.waveActive] as bool? ?? false;

      final phase3VotingComplete = gameData[FirestorePaths.phase3VotingComplete] as bool? ?? false;
      final step5Dedicated = gameData[FirestorePaths.step5Dedicated] as bool? ?? false;
      final boatPlayers = (gameData[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? [];

      if (!waveActive || phase3VotingComplete) {
        return; // Invalid state for voting
      }

      // For Step 5 dedicated, only Step 5 players vote together
      // For other steps, players at the same step vote together
      // Players at different steps vote individually

      // Get player's current step
      final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
      final playerSnap = await tx.get(playerRef);
      if (!playerSnap.exists) return;

      final playerData = playerSnap.data() as Map<String, dynamic>;
      final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;

      // Validate player can vote
      if (step5Dedicated && boatStep != 5) return;
      if (!step5Dedicated && (boatStep < 1 || boatStep > 4)) return;

      // For non-Step 5 dedicated flips, only players at the highest step can vote
      if (!step5Dedicated) {
        // Find the highest step among all boat players
        int highestStep = 0;
        for (final otherPlayerId in boatPlayers) {
          final otherPlayerRef = gameRef.collection(FirestorePaths.players).doc(otherPlayerId);
          final otherPlayerSnap = await tx.get(otherPlayerRef);
          if (otherPlayerSnap.exists) {
            final otherPlayerData = otherPlayerSnap.data() as Map<String, dynamic>;
            final otherBoatStep = otherPlayerData[FirestorePaths.boatStep] as int? ?? 0;
            if (otherBoatStep > 0 && otherBoatStep <= 4) {
              highestStep = math.max(highestStep, otherBoatStep);
            }
          }
        }

        // Only players at the highest step can vote
        if (boatStep != highestStep) return;
      }

      // Add vote
      final currentVotes = Map<String, bool>.from((gameData[FirestorePaths.phase3Votes] as Map?) ?? {});
      currentVotes[playerId] = isHigher;

      // Read all boat players' data upfront for processing
      debugPrint('Phase 3: Vote cast - boatPlayers from Firestore: $boatPlayers');
      final allPlayersData = <String, Map<String, dynamic>>{};
      for (final playerId in boatPlayers) {
        final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
        final playerSnap = await tx.get(playerRef);
        if (playerSnap.exists) {
          final playerData = playerSnap.data() as Map<String, dynamic>;
          allPlayersData[playerId] = playerData;
          debugPrint('Phase 3: Player $playerId data: boatStep=${playerData[FirestorePaths.boatStep]}');
        } else {
          debugPrint('Phase 3: Player $playerId not found in Firestore!');
        }
      }
      debugPrint('Phase 3: allPlayersData keys: ${allPlayersData.keys.toList()}');


      // Determine eligible voters
      final eligiblePlayers = <String>[];

      if (step5Dedicated) {
        // Only Step 5 players can vote
        for (final entry in allPlayersData.entries) {
          final playerData = entry.value;
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep == 5) {
            eligiblePlayers.add(entry.key);
          }
        }
      } else {
        // Find the highest step among all boat players
        int highestStep = 0;
        for (final entry in allPlayersData.entries) {
          final playerData = entry.value;
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep > 0 && boatStep <= 4) {
            highestStep = math.max(highestStep, boatStep);
          }
        }

        // Only players at the highest step can vote
        for (final entry in allPlayersData.entries) {
          final playerData = entry.value;
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep == highestStep && boatStep >= 1 && boatStep <= 4) {
            eligiblePlayers.add(entry.key);
          }
        }
      }

      final allVoted = eligiblePlayers.every((playerId) => currentVotes.containsKey(playerId));

      debugPrint('Phase 3: Vote cast - Player: $playerId, Choice: $isHigher');
      debugPrint('Phase 3: Current votes: $currentVotes');
      debugPrint('Phase 3: Eligible players: $eligiblePlayers');
      debugPrint('Phase 3: All voted: $allVoted');

      tx.update(gameRef, {
        FirestorePaths.phase3Votes: currentVotes,
      });

      if (allVoted && eligiblePlayers.isNotEmpty) {
        // All eligible players have voted, reveal card immediately
        debugPrint('Phase 3: All players voted! Eligible: ${eligiblePlayers.length}, Votes: $currentVotes');
        tx.update(gameRef, {
          FirestorePaths.phase3VotingComplete: true,
        });

        // Reveal card immediately (no delay before reveal)
        await _revealPhase3Card(tx, gameRef, gameData, currentVotes, allPlayersData);

        // On Step 5, show the comparison card first, then turn over the Goal.
        if (step5Dedicated) {
          Timer(const Duration(seconds: 1), () async {
            try {
              await _revealPhase3Goal(gameId);
            } catch (e) {
              debugPrint('Phase 3: Error revealing Step 5 Goal: $e');
            }
          });
        }

        // Schedule processing results after 3-second delay (OUTSIDE the transaction)
        final currentBoatCards = (gameData[FirestorePaths.boatCards] as List?)?.cast<int>() ?? [];
        debugPrint('Phase 3: Scheduling result processing in 3 seconds...');
        Timer(const Duration(seconds: 3), () async {
          debugPrint('Phase 3: Timer fired! Processing results after 3-second delay');
          try {
            await _processPhase3Results(gameId, currentVotes, allPlayersData, currentBoatCards);
            debugPrint('Phase 3: Result processing completed successfully');
          } catch (e) {
            debugPrint('Phase 3: Error in result processing: $e');
          }
        });
      } else {
        debugPrint('Phase 3: Not all voted yet. Eligible: ${eligiblePlayers.length}, Voted: ${currentVotes.length}');
      }
    });
  }





  /// Exit a player from the boat
  Future<void> _exitPlayerFromBoat(Transaction tx, DocumentReference gameRef, DocumentReference playerRef) async {
    // Remove player from boat
    tx.update(playerRef, {
      FirestorePaths.boatStep: 0, // Not in boat
    });

    // Trigger boat rebuild
    await _rebuildBoat(tx, gameRef);
  }

  /// Rebuild the boat with new cards
  Future<void> _rebuildBoat(Transaction tx, DocumentReference gameRef) async {
    final gameSnap = await tx.get(gameRef);
    final gameData = gameSnap.data() as Map<String, dynamic>;
    final deck = (gameData[FirestorePaths.deck] as List?)?.cast<int>() ?? [];
    final drawIndex = gameData[FirestorePaths.drawIndex] as int? ?? 0;

    // Check if enough cards for rebuild
    if (drawIndex + 5 > deck.length) {
      // Not enough cards, end Phase 3
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Deal new boat cards
    final newBoatCards = deck.sublist(drawIndex, drawIndex + 5);

    // Reset all remaining boat players to Step 1
    final currentBoatPlayers = (gameData[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? [];
    for (final playerId in currentBoatPlayers) {
      final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
      final playerSnap = await tx.get(playerRef);
      if (playerSnap.exists) {
        final playerData = playerSnap.data() as Map<String, dynamic>;
        final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
        if (boatStep > 0) {
          // Player is still in boat, reset to Step 1
          tx.update(playerRef, {
            FirestorePaths.boatStep: 1,
          });
        }
      }
    }

    // Update game state
    tx.update(gameRef, {
      FirestorePaths.boatCards: newBoatCards,
      FirestorePaths.drawIndex: drawIndex + 5,
      FirestorePaths.currentFlipCard: null,
      FirestorePaths.currentFlipStep: null,
      FirestorePaths.step5Dedicated: false,
      FirestorePaths.revealedCards: <String, int>{}, // Clear revealed cards for new wave
      FirestorePaths.waveActive: true, // Start new wave
    });
  }



  /// Reveal card immediately and schedule processing after 3-second delay
  Future<void> _revealPhase3Card(
    Transaction tx,
    DocumentReference gameRef,
    Map<String, dynamic> gameData,
    Map<String, bool> votes,
    Map<String, Map<String, dynamic>> allPlayersData,
  ) async {
    final phase = gameData[FirestorePaths.phase] as String?;
    if (phase != 'phase3') return;

    final deck = (gameData[FirestorePaths.deck] as List?)?.cast<int>() ?? [];
    final drawIndex = gameData[FirestorePaths.drawIndex] as int? ?? 0;

    final step5Dedicated = gameData[FirestorePaths.step5Dedicated] as bool? ?? false;

    // Check if deck has cards for flip
    if (drawIndex >= deck.length) {
      // Deck exhausted, end Phase 3
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Get current revealed cards
    final revealedCards = Map<String, int>.from(
      (gameData[FirestorePaths.revealedCards] as Map?)?.map(
        (key, value) => MapEntry(key.toString(), value as int),
      ) ?? {},
    );

    // Determine which step this flip is for (use the most common step among voters)
    final stepCounts = <int, int>{};
    for (final entry in votes.entries) {
      final playerId = entry.key;
      final playerData = allPlayersData[playerId];
      if (playerData != null) {
        final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
        if (step5Dedicated && boatStep == 5) {
          stepCounts[5] = (stepCounts[5] ?? 0) + 1;
        } else if (!step5Dedicated && boatStep >= 1 && boatStep <= 4) {
          stepCounts[boatStep] = (stepCounts[boatStep] ?? 0) + 1;
        }
      }
    }

    // Use the most common step, or default to 1
    int flipStep = 1;
    int maxCount = 0;
    for (final entry in stepCounts.entries) {
      if (entry.value > maxCount) {
        maxCount = entry.value;
        flipStep = entry.key;
      }
    }

    // Reveal card immediately and update revealed cards for this step
    final revealedCard = deck[drawIndex];
    final updatedRevealedCards = Map<String, int>.from(revealedCards);
    updatedRevealedCards[flipStep.toString()] = revealedCard; // Store only the most recent card for this step

    debugPrint('Phase 3: Revealing card $revealedCard for step $flipStep');
    tx.update(gameRef, {
      FirestorePaths.currentFlipCard: revealedCard,
      FirestorePaths.currentFlipStep: flipStep,
      FirestorePaths.revealedCards: updatedRevealedCards,
      FirestorePaths.drawIndex: drawIndex + 1,
    });
    debugPrint('Phase 3: Card reveal update completed');
  }

  /// Reveal the hidden Goal after the Step 5 comparison card has been visible.
  Future<void> _revealPhase3Goal(String gameId) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      if (gameData[FirestorePaths.phase] != 'phase3' ||
          gameData[FirestorePaths.step5Dedicated] != true ||
          gameData[FirestorePaths.phase3VotingComplete] != true ||
          gameData[FirestorePaths.currentFlipStep] != 5) {
        return;
      }

      final boatCards = (gameData[FirestorePaths.boatCards] as List?)?.cast<int>() ?? [];
      if (boatCards.length < 5) return;

      final revealedCards = Map<String, int>.from(
        (gameData[FirestorePaths.revealedCards] as Map?)?.map(
          (key, value) => MapEntry(key.toString(), value as int),
        ) ?? {},
      );
      revealedCards['goal'] = boatCards[4];

      tx.update(gameRef, {
        FirestorePaths.revealedCards: revealedCards,
      });
    });
  }

  /// Process Phase 3 results after 3-second delay
  Future<void> _processPhase3Results(
    String gameId,
    Map<String, bool> votes,
    Map<String, Map<String, dynamic>> allPlayersData,
    List<int> boatCards,
  ) async {
    debugPrint('Phase 3: _processPhase3Results called');
    debugPrint('Phase 3: TESTING - This debug log should appear if my changes are working');
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      // READ PHASE: Do all reads first
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      final phase = gameData[FirestorePaths.phase] as String?;
      if (phase != 'phase3') return;

      // Get current flip card and step from game data
      final currentFlipCard = gameData[FirestorePaths.currentFlipCard] as int?;
      final currentFlipStep = gameData[FirestorePaths.currentFlipStep] as int?;

      // Use the step5Dedicated value from the current game data
      final currentStep5Dedicated = gameData[FirestorePaths.step5Dedicated] as bool? ?? false;

      debugPrint('Phase 3: currentStep5Dedicated from gameData: $currentStep5Dedicated');

      if (currentFlipCard == null || currentFlipStep == null) {
        debugPrint('No current flip card or step found');
        return;
      }

      // Read all player data that might be needed for penalties and boat operations
      final playerDataMap = <String, Map<String, dynamic>>{};
      final boatPlayers = (gameData[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? [];

      debugPrint('Phase 3: _processPhase3Results - boatPlayers from Firestore: $boatPlayers');
      debugPrint('Phase 3: _processPhase3Results - votes.keys: ${votes.keys.toList()}');

      // Read data for all boat players (not just voters) since we might need it for wave state checks
      final allPlayerIds = {...votes.keys, ...boatPlayers};
      debugPrint('Phase 3: _processPhase3Results - allPlayerIds: ${allPlayerIds.toList()}');
      for (final playerId in allPlayerIds) {
        final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
        final playerSnap = await tx.get(playerRef);
        if (playerSnap.exists) {
          playerDataMap[playerId] = playerSnap.data() as Map<String, dynamic>;
          final boatStep = (playerSnap.data() as Map<String, dynamic>)[FirestorePaths.boatStep] as int? ?? 0;
          debugPrint('Phase 3: _processPhase3Results - Player $playerId boatStep: $boatStep');
        } else {
          debugPrint('Phase 3: _processPhase3Results - Player $playerId not found!');
        }
      }
      debugPrint('Phase 3: _processPhase3Results - playerDataMap keys: ${playerDataMap.keys.toList()}');


      final revealedCard = currentFlipCard;

      // Check if any player guessed correctly
      bool anyCorrect = false;
      final results = <String, bool>{}; // playerId -> correct

      for (final entry in votes.entries) {
        final playerId = entry.key;
        final isHigher = entry.value;
        final playerData = allPlayersData[playerId];
        if (playerData == null) continue;

        final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
        if (boatStep <= 0) continue; // Player not in boat

        // Get the reference card for comparison
        int referenceCard;
        if (currentStep5Dedicated) {
          referenceCard = boatCards[4]; // Step 5 (face down)
        } else {
          referenceCard = boatCards[boatStep - 1]; // Steps 1-4 use their step card
        }

        // Compare cards (using card ranks, not IDs)
        final referenceValue = PlayingCard(id: referenceCard).rank;
        final revealedValue = PlayingCard(id: revealedCard).rank;

        bool correct;
        if (isHigher) {
          correct = revealedValue > referenceValue;
        } else {
          correct = revealedValue < referenceValue;
        }

        // Equal is always wrong
        if (revealedValue == referenceValue) {
          correct = false;
        }

        results[playerId] = correct;
        if (correct) {
          anyCorrect = true;
        }
      }

      // Apply the correct Phase 3 rules and track updated boat steps
      debugPrint('Phase 3: Applying results - anyCorrect: $anyCorrect, results: $results');
      final updatedBoatSteps = <String, int>{}; // Track updated boat steps

      if (anyCorrect) {
        // At least one player correct - advance correct players, incorrect players go to step 1
        debugPrint('Phase 3: At least one correct - applying individual results');
        await _applyIndividualResultsWithTracking(tx, gameRef, results, allPlayersData, currentStep5Dedicated, updatedBoatSteps);
      } else {
        // All players incorrect - all players return to step 1
        debugPrint('Phase 3: All incorrect - resetting all players to step 1');
        await _resetAllPlayersToStep1WithDataAndTracking(tx, gameRef, votes.keys.toList(), playerDataMap, updatedBoatSteps);
      }

      // Clear votes for next round
      tx.update(gameRef, {
        FirestorePaths.phase3Votes: <String, bool>{},
        FirestorePaths.phase3VotingComplete: false,
        FirestorePaths.currentFlipCard: null,
        FirestorePaths.currentFlipStep: null,
      });

      // Check wave state after processing
      await _checkPhase3WaveStateAfterResultsWithTracking(tx, gameRef, gameData, currentStep5Dedicated, boatPlayers, playerDataMap, updatedBoatSteps);
    });
  }





  /// Apply individual results when at least one player is correct (with tracking)
  Future<void> _applyIndividualResultsWithTracking(
    Transaction tx,
    DocumentReference gameRef,
    Map<String, bool> results,
    Map<String, Map<String, dynamic>> allPlayersData,
    bool currentStep5Dedicated,
    Map<String, int> updatedBoatSteps,
  ) async {
    debugPrint('Phase 3: _applyIndividualResultsWithTracking called');
    debugPrint('Phase 3: results: $results');
    debugPrint('Phase 3: currentStep5Dedicated: $currentStep5Dedicated');

    for (final entry in results.entries) {
      final playerId = entry.key;
      final correct = entry.value;
      final playerData = allPlayersData[playerId];
      if (playerData == null) continue;

      final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
      final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;

      debugPrint('Phase 3: Processing player $playerId: correct=$correct, currentStep=$boatStep');

      if (correct) {
        if (currentStep5Dedicated) {
          // Player exits the boat
          debugPrint('Phase 3: Player $playerId exits boat (Step 5 correct)');
          updatedBoatSteps[playerId] = 0; // Exited boat
          tx.update(playerRef, {
            FirestorePaths.boatStep: 0, // Not in boat
          });
          // Note: We skip _exitPlayerFromBoat to avoid reads, will handle rebuild separately if needed
        } else {
          // Advance to next step
          final newStep = boatStep + 1;
          debugPrint('Phase 3: Player $playerId advances from step $boatStep to $newStep');
          updatedBoatSteps[playerId] = newStep;
          tx.update(playerRef, {
            FirestorePaths.boatStep: newStep,
          });

          // If player reaches Step 5, set step5Dedicated to true immediately
          if (newStep == 5) {
            debugPrint('Phase 3: Player $playerId reached Step 5, setting step5Dedicated=true');
            tx.update(gameRef, {
              FirestorePaths.step5Dedicated: true,
            });
          }
        }
      } else {
        // Wrong answer: penalty and back to Step 1
        final currentPenalties = (playerData[FirestorePaths.penalties] as int?) ?? 0;
        debugPrint('Phase 3: Player $playerId incorrect, penalty +1, back to Step 1');
        updatedBoatSteps[playerId] = 1;
        tx.update(playerRef, {
          FirestorePaths.penalties: currentPenalties + 1,
          FirestorePaths.boatStep: 1, // Back to Step 1
        });
      }
    }
    debugPrint('Phase 3: Final updatedBoatSteps: $updatedBoatSteps');
  }





  /// Reset all players to Step 1 and add penalty using pre-read data (with tracking)
  Future<void> _resetAllPlayersToStep1WithDataAndTracking(
    Transaction tx,
    DocumentReference gameRef,
    List<String> playerIds,
    Map<String, Map<String, dynamic>> playerDataMap,
    Map<String, int> updatedBoatSteps,
  ) async {
    for (final playerId in playerIds) {
      final playerData = playerDataMap[playerId];
      if (playerData != null) {
        final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
        final currentPenalties = (playerData[FirestorePaths.penalties] as int?) ?? 0;

        updatedBoatSteps[playerId] = 1;
        tx.update(playerRef, {
          FirestorePaths.penalties: currentPenalties + 1,
          FirestorePaths.boatStep: 1, // All players back to Step 1
        });
      }
    }
  }



  /// Check wave state after processing results (with tracking)
  Future<void> _checkPhase3WaveStateAfterResultsWithTracking(
    Transaction tx,
    DocumentReference gameRef,
    Map<String, dynamic> gameData,
    bool wasStep5Dedicated,
    List<String> boatPlayers,
    Map<String, Map<String, dynamic>> playerDataMap,
    Map<String, int> updatedBoatSteps,
  ) async {
    debugPrint('Phase 3: _checkPhase3WaveStateAfterResultsWithTracking called');
    debugPrint('Phase 3: wasStep5Dedicated: $wasStep5Dedicated');
    debugPrint('Phase 3: boatPlayers: $boatPlayers');
    debugPrint('Phase 3: updatedBoatSteps: $updatedBoatSteps');

    if (wasStep5Dedicated) {
      // Step 5 flip always triggers rebuild - check if anyone escaped
      bool anyoneEscaped = false;
      for (final playerId in boatPlayers) {
        final updatedStep = updatedBoatSteps[playerId];
        debugPrint('Phase 3: Checking player $playerId with updatedStep: $updatedStep');
        if (updatedStep == 0) {
          // Player escaped the boat
          debugPrint('Phase 3: Player $playerId escaped the boat');
          anyoneEscaped = true;
          break;
        }
      }

      debugPrint('Phase 3: anyoneEscaped: $anyoneEscaped');
      // Step 5 flip ALWAYS triggers boat reconstruction (according to rules)
      debugPrint('Phase 3: Step 5 flip completed, rebuilding boat');
      await _rebuildBoatWithTracking(tx, gameRef, gameData, boatPlayers, playerDataMap, updatedBoatSteps);
      return;
    }

    // Use tracked boat steps to determine wave state
    bool allAtStep1 = true;
    bool anyAtStep5 = false;
    int remainingPlayersCount = 0;

    for (final playerId in boatPlayers) {
      final updatedStep = updatedBoatSteps[playerId];
      if (updatedStep != null && updatedStep > 0) {
        // Player is still in boat
        remainingPlayersCount++;
        if (updatedStep != 1) {
          allAtStep1 = false;
        }
        if (updatedStep == 5) {
          anyAtStep5 = true;
        }
      } else {
        // Check original data if no update tracked
        final playerData = playerDataMap[playerId];
        if (playerData != null) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep > 0) {
            remainingPlayersCount++;
            if (boatStep != 1) {
              allAtStep1 = false;
            }
            if (boatStep == 5) {
              anyAtStep5 = true;
            }
          }
        }
      }
    }

    // Check if all players have exited the boat
    if (remainingPlayersCount == 0) {
      // All players exited, end Phase 3
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Check if all remaining players are at Step 1 (wave reset condition)
    if (allAtStep1 && remainingPlayersCount > 0) {
      // All players back to Step 1, clear revealed cards and reset step5Dedicated
      tx.update(gameRef, {
        FirestorePaths.revealedCards: <String, int>{}, // Clear revealed cards
        FirestorePaths.step5Dedicated: false, // Reset Step 5 dedicated mode
      });
    }

    // Check if anyone reached Step 5 (triggers Step 5 dedicated mode)
    debugPrint('Phase 3: anyAtStep5: $anyAtStep5, allAtStep1: $allAtStep1, remainingPlayersCount: $remainingPlayersCount');
    if (anyAtStep5) {
      debugPrint('Phase 3: Setting step5Dedicated to true because someone is at Step 5');
      tx.update(gameRef, {
        FirestorePaths.step5Dedicated: true,
      });
    }
  }

  /// Rebuild boat with new cards without doing reads (for Step 5 escapes)
  Future<void> _rebuildBoatWithTracking(
    Transaction tx,
    DocumentReference gameRef,
    Map<String, dynamic> gameData,
    List<String> boatPlayers,
    Map<String, Map<String, dynamic>> playerDataMap,
    Map<String, int> updatedBoatSteps,
  ) async {
    debugPrint('Phase 3: _rebuildBoatWithTracking called');
    debugPrint('Phase 3: Original boatPlayers: $boatPlayers');
    debugPrint('Phase 3: updatedBoatSteps: $updatedBoatSteps');

    // Use passed game data (no additional reads needed)
    final deck = (gameData[FirestorePaths.deck] as List?)?.cast<int>() ?? [];
    final drawIndex = gameData[FirestorePaths.drawIndex] as int? ?? 0;

    debugPrint('Phase 3: Deck has ${deck.length} cards, drawIndex: $drawIndex');

    // Check if enough cards for rebuild
    if (drawIndex + 5 > deck.length) {
      // Not enough cards, end Phase 3
      debugPrint('Phase 3: Not enough cards for rebuild, ending Phase 3');
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Deal new boat cards
    final newBoatCards = deck.sublist(drawIndex, drawIndex + 5);
    debugPrint('Phase 3: New boat cards: $newBoatCards');

    // Check if any players remain in boat and reset them to Step 1
    int remainingPlayers = 0;
    final updatedBoatPlayers = <String>[];

    debugPrint('Phase 3: Rebuild - playerDataMap keys: ${playerDataMap.keys.toList()}');
    debugPrint('Phase 3: Rebuild - boatPlayers: $boatPlayers');

    for (final playerId in boatPlayers) {
      final updatedStep = updatedBoatSteps[playerId];
      debugPrint('Phase 3: Player $playerId has updatedStep: $updatedStep');

      // Determine if player is still in boat
      bool stillInBoat = false;
      if (updatedStep != null) {
        // Player has an update (voted or was affected by results)
        stillInBoat = updatedStep > 0;
        debugPrint('Phase 3: Player $playerId has update, stillInBoat: $stillInBoat');
      } else {
        // Player didn't vote (e.g., wasn't at Step 5 during Step 5 dedicated flip)
        // Check their original boat step
        final playerData = playerDataMap[playerId];
        debugPrint('Phase 3: Player $playerId has no update, playerData exists: ${playerData != null}');
        if (playerData != null) {
          final originalBoatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          stillInBoat = originalBoatStep > 0;
          debugPrint('Phase 3: Player $playerId original step: $originalBoatStep, stillInBoat: $stillInBoat');
        } else {
          debugPrint('Phase 3: Player $playerId has no playerData in map!');
        }
      }

      if (stillInBoat) {
        // Player is still in boat, reset to Step 1
        debugPrint('Phase 3: Player $playerId remains in boat, resetting to Step 1');
        final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
        updatedBoatSteps[playerId] = 1;
        tx.update(playerRef, {
          FirestorePaths.boatStep: 1,
        });
        remainingPlayers++;
        updatedBoatPlayers.add(playerId);
      } else {
        debugPrint('Phase 3: Player $playerId escaped the boat (step: $updatedStep)');
      }
    }

    debugPrint('Phase 3: Remaining players: $remainingPlayers, updatedBoatPlayers: $updatedBoatPlayers');

    // If no players remain in boat, end Phase 3
    if (remainingPlayers == 0) {
      debugPrint('Phase 3: No players remain in boat, ending Phase 3');
      tx.update(gameRef, {
        FirestorePaths.phase: 'finished',
      });
      return;
    }

    // Update game state with new boat and updated player list
    tx.update(gameRef, {
      FirestorePaths.boatCards: newBoatCards,
      FirestorePaths.boatPlayers: updatedBoatPlayers, // Update boat players list
      FirestorePaths.drawIndex: drawIndex + 5,
      FirestorePaths.currentFlipCard: null,
      FirestorePaths.currentFlipStep: null,
      FirestorePaths.step5Dedicated: false, // Reset Step 5 dedicated mode
      FirestorePaths.revealedCards: <String, int>{}, // Clear revealed cards for new wave
      FirestorePaths.waveActive: true, // Start new wave
    });
  }
}

