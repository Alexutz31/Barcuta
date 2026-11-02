part of 'game_repository.dart';

extension GameRepositoryPhase3 on GameRepository {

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
      FirestorePaths.phase3FlipId: 0,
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

    final scheduledWork = await _firestore.runTransaction<(int, bool)?>(
      (tx) async {
      // Read all necessary data first
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return null;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      final phase = gameData[FirestorePaths.phase] as String?;
      if (phase != 'phase3') return null;

      final waveActive = gameData[FirestorePaths.waveActive] as bool? ?? false;

      final phase3VotingComplete = gameData[FirestorePaths.phase3VotingComplete] as bool? ?? false;
      final step5Dedicated = gameData[FirestorePaths.step5Dedicated] as bool? ?? false;
      final boatPlayers = (gameData[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? [];

      if (!waveActive || phase3VotingComplete) {
        return null; // Invalid state for voting
      }

      // For Step 5 dedicated, only Step 5 players vote together
      // For other steps, players at the same step vote together
      // Players at different steps vote individually

      // Get player's current step
      final playerRef = gameRef.collection(FirestorePaths.players).doc(playerId);
      final playerSnap = await tx.get(playerRef);
      if (!playerSnap.exists) return null;

      final playerData = playerSnap.data() as Map<String, dynamic>;
      final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
      if (!boatPlayers.contains(playerId)) return null;

      // Validate player can vote
      if (step5Dedicated && boatStep != 5) return null;
      if (!step5Dedicated && (boatStep < 1 || boatStep > 4)) return null;

      // Add vote
      final currentVotes = Map<String, bool>.from((gameData[FirestorePaths.phase3Votes] as Map?) ?? {});
      currentVotes[playerId] = isHigher;

      // Read each boat player once and reuse the snapshots for validation,
      // eligibility, reveal, and result processing.
      debugPrint('Phase 3: Vote cast - boatPlayers from Firestore: $boatPlayers');
      final allPlayersData = <String, Map<String, dynamic>>{};
      for (final boatPlayerId in boatPlayers) {
        if (boatPlayerId == playerId) {
          allPlayersData[boatPlayerId] = playerData;
          continue;
        }

        final boatPlayerRef = gameRef.collection(FirestorePaths.players).doc(boatPlayerId);
        final boatPlayerSnap = await tx.get(boatPlayerRef);
        if (boatPlayerSnap.exists) {
          final boatPlayerData = boatPlayerSnap.data() as Map<String, dynamic>;
          allPlayersData[boatPlayerId] = boatPlayerData;
          debugPrint('Phase 3: Player $boatPlayerId data: boatStep=${boatPlayerData[FirestorePaths.boatStep]}');
        } else {
          debugPrint('Phase 3: Player $boatPlayerId not found in Firestore!');
        }
      }
      debugPrint('Phase 3: allPlayersData keys: ${allPlayersData.keys.toList()}');

      // For standard flips, only players at the highest occupied step vote.
      int highestStep = 0;
      if (!step5Dedicated) {
        for (final data in allPlayersData.values) {
          final otherBoatStep = data[FirestorePaths.boatStep] as int? ?? 0;
          if (otherBoatStep > 0 && otherBoatStep <= 4) {
            highestStep = math.max(highestStep, otherBoatStep);
          }
        }
        if (boatStep != highestStep) return null;
      }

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
        final flipId = ((gameData[FirestorePaths.phase3FlipId] as int?) ?? 0) + 1;
        tx.update(gameRef, {
          FirestorePaths.phase3VotingComplete: true,
          FirestorePaths.phase3FlipId: flipId,
        });

        // Reveal card immediately (no delay before reveal)
        await _revealPhase3Card(tx, gameRef, gameData, currentVotes, allPlayersData);
        return (flipId, step5Dedicated);
      } else {
        debugPrint('Phase 3: Not all voted yet. Eligible: ${eligiblePlayers.length}, Voted: ${currentVotes.length}');
        return null;
      }
      },
    );

    // Schedule follow-up work only after Firestore confirms the transaction.
    if (scheduledWork == null) return;
    final (flipId, step5Dedicated) = scheduledWork;
    if (step5Dedicated) {
      Timer(const Duration(seconds: 1), () async {
        try {
          await _revealPhase3Goal(gameId, flipId);
        } catch (e) {
          debugPrint('Phase 3: Error revealing Step 5 Goal: $e');
        }
      });
    }

    Timer(const Duration(seconds: 3), () async {
      try {
        await _processPhase3Results(gameId, flipId);
      } catch (e) {
        debugPrint('Phase 3: Error in result processing: $e');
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
  Future<void> _revealPhase3Goal(String gameId, int expectedFlipId) async {
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      if (gameData[FirestorePaths.phase] != 'phase3' ||
          gameData[FirestorePaths.phase3FlipId] != expectedFlipId ||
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
  Future<void> _processPhase3Results(String gameId, int expectedFlipId) async {
    debugPrint('Phase 3: _processPhase3Results called');
    final gameRef = _firestore.collection(FirestorePaths.games).doc(gameId);

    await _firestore.runTransaction((tx) async {
      // READ PHASE: Do all reads first
      final gameSnap = await tx.get(gameRef);
      if (!gameSnap.exists) return;

      final gameData = gameSnap.data() as Map<String, dynamic>;
      final phase = gameData[FirestorePaths.phase] as String?;
      if (phase != 'phase3' ||
          gameData[FirestorePaths.phase3FlipId] != expectedFlipId ||
          gameData[FirestorePaths.phase3VotingComplete] != true) {
        return;
      }

      final votes = Map<String, bool>.from(
        (gameData[FirestorePaths.phase3Votes] as Map?) ?? {},
      );
      final boatCards = (gameData[FirestorePaths.boatCards] as List?)?.cast<int>() ?? [];
      if (boatCards.length < 5) return;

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
        final playerData = playerDataMap[playerId];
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
        await _applyIndividualResultsWithTracking(tx, gameRef, results, playerDataMap, currentStep5Dedicated, updatedBoatSteps);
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
