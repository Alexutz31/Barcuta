part of 'game_repository.dart';

extension GameRepositoryLobby on GameRepository {

  /// Creates a new game with a unique 4-digit code and a shuffled deck.
  /// Also creates the host as the first player in the room.
  /// Returns (gameId, hostPlayerId).
  Future<(String gameId, String hostPlayerId)> hostGame({
    required String hostName,
    int maxPlayers = GameConstants.maxPlayers,
  }) async {
    // Keep game IDs random. Reserve each code in a separate document so two
    // updated clients cannot claim the same code concurrently. The query also
    // avoids collisions with games created by older app versions.
    const int maxAttempts = 8;
    final deck = PlayingCard.shuffledDeckIds(random: _rng);
    final gamesCol = _firestore.collection(FirestorePaths.games);
    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      final code = _generate4DigitCode();
      final legacyMatch = await gamesCol
          .where(FirestorePaths.code, isEqualTo: code)
          .limit(1)
          .get();
      if (legacyMatch.docs.isNotEmpty) continue;

      final gameDoc = gamesCol.doc();
      final reservationRef = _firestore
          .collection(FirestorePaths.gameCodeReservations)
          .doc(code);
      final playersCol = gameDoc.collection(FirestorePaths.players);
      final hostPlayerRef = playersCol.doc();
      final reserved = await _firestore.runTransaction<bool>((tx) async {
        final reservation = await tx.get(reservationRef);
        if (reservation.exists) return false;

        tx.set(reservationRef, {
          FirestorePaths.id: gameDoc.id,
          FirestorePaths.createdAt: FieldValue.serverTimestamp(),
        });

        tx.set(gameDoc, {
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

        tx.set(hostPlayerRef, {
          FirestorePaths.id: hostPlayerRef.id,
          FirestorePaths.name: hostName,
          FirestorePaths.hand: <int>[],
          FirestorePaths.joinedAt: FieldValue.serverTimestamp(),
          FirestorePaths.penalties: 0,
        });
        return true;
      });

      if (reserved) return (gameDoc.id, hostPlayerRef.id);
    }

    throw StateError('room_code_unavailable');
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

}
