import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../repositories/game_repository.dart';
import '../../repositories/app_state_repository.dart';
import '../../constants/firestore_paths.dart';

import '../../constants/app_routes.dart';

part 'phase3_cubit.freezed.dart';
part 'phase3_state.dart';

class Phase3Cubit extends Cubit<Phase3State> {
  Phase3Cubit({
    required GameRepository gameRepository,
    required AppStateRepository appStateRepository,
  })  : _gameRepository = gameRepository,
        _appStateRepository = appStateRepository,
        super(const Phase3State.initial());

  final GameRepository _gameRepository;
  final AppStateRepository _appStateRepository;

  String? _gameId;
  String? _myPlayerId;
  StreamSubscription? _gameSubscription;
  StreamSubscription? _playersSubscription;
  Map<String, dynamic>? _currentGameData;
  List<Map<String, dynamic>>? _currentPlayersData;

  Future<void> start({required String gameId}) async {
    emit(const Phase3State.loading());
    _gameId = gameId;
    
    // Get my player ID from app state
    final appState = await _appStateRepository.getState();
    _myPlayerId = appState?.playerId;
    
    if (_myPlayerId == null) {
      emit(const Phase3State.error('Player ID not found'));
      return;
    }

    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();

    // Listen to game state changes
    _gameSubscription = _gameRepository.watchGame(gameId).listen((gameSnap) {
      if (!gameSnap.exists) {
        emit(const Phase3State.error('Game not found'));
        return;
      }
      
      _handleGameUpdate(gameSnap.data()!);
    });

    // Listen to players data changes
    _playersSubscription = _gameRepository.watchPlayers(gameId).listen((playersSnap) {
      final playersData = playersSnap.docs.map((doc) => doc.data()).toList();
      _handlePlayersUpdate(playersData);
    });
  }

  void _handleGameUpdate(Map<String, dynamic> gameData) {
    final phase = gameData[FirestorePaths.phase] as String?;
    debugPrint('Phase 3 Cubit: Game phase is $phase, current state: $state');
    if (phase != 'phase3') {
      // Game moved to different phase
      if (phase == 'finished') {
        debugPrint('Phase 3 Cubit: Phase is finished! Emitting phase3Complete state');
        // Clear game data to prevent player updates from overwriting the completion state
        _currentGameData = null;
        _currentPlayersData = null;
        emit(const Phase3State.phase3Complete());
      } else {
        debugPrint('Phase 3 Cubit: Unknown phase $phase, staying in current state');
      }
      return;
    }

    final boatCards = (gameData[FirestorePaths.boatCards] as List?)?.cast<int>() ?? [];
    final boatPlayers = (gameData[FirestorePaths.boatPlayers] as List?)?.cast<String>() ?? [];
    final waveActive = gameData[FirestorePaths.waveActive] as bool? ?? false;
    final currentFlipCard = gameData[FirestorePaths.currentFlipCard] as int?;
    final currentFlipStep = gameData[FirestorePaths.currentFlipStep] as int?;
    final step5Dedicated = gameData[FirestorePaths.step5Dedicated] as bool? ?? false;
    final revealedCards = Map<String, int>.from(
      (gameData[FirestorePaths.revealedCards] as Map?)?.map(
        (key, value) => MapEntry(key.toString(), value as int),
      ) ?? {},
    );
    final phase3Votes = Map<String, bool>.from((gameData[FirestorePaths.phase3Votes] as Map?) ?? {});
    final phase3VotingComplete = gameData[FirestorePaths.phase3VotingComplete] as bool? ?? false;

    // Store game data for when player data arrives
    _currentGameData = {
      'boatCards': boatCards,
      'boatPlayers': boatPlayers,
      'waveActive': waveActive,
      'currentFlipCard': currentFlipCard,
      'currentFlipStep': currentFlipStep,
      'step5Dedicated': step5Dedicated,
      'revealedCards': revealedCards,
      'phase3Votes': phase3Votes,
      'phase3VotingComplete': phase3VotingComplete,
    };

    // Update view model if we have player data
    _updateViewModelIfReady();
  }

  void _handlePlayersUpdate(List<Map<String, dynamic>> playersData) {
    _currentPlayersData = playersData;
    _updateViewModelIfReady();
  }

  void _updateViewModelIfReady() {
    if (_currentGameData == null || _currentPlayersData == null) {
      return; // Wait for both game and player data
    }

    final gameData = _currentGameData!;
    final playersData = _currentPlayersData!;

    final boatCards = gameData['boatCards'] as List<int>;
    final boatPlayers = gameData['boatPlayers'] as List<String>;
    final waveActive = gameData['waveActive'] as bool;
    final currentFlipCard = gameData['currentFlipCard'] as int?;
    final currentFlipStep = gameData['currentFlipStep'] as int?;
    final step5Dedicated = gameData['step5Dedicated'] as bool;
    final revealedCards = gameData['revealedCards'] as Map<String, int>;
    final phase3Votes = gameData['phase3Votes'] as Map<String, bool>;
    final phase3VotingComplete = gameData['phase3VotingComplete'] as bool;

    // Check if boat is being set up (no cards yet)
    if (boatCards.isEmpty) {
      emit(const Phase3State.enteringBoat());
      return;
    }

    final allPlayers = <Phase3PlayerInfo>[];
    int? myCurrentStep;

    for (final playerData in playersData) {
      final playerId = playerData[FirestorePaths.id] as String;
      final playerName = playerData[FirestorePaths.name] as String;
      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];
      final penalties = playerData[FirestorePaths.penalties] as int? ?? 0;
      final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
      final isMe = playerId == _myPlayerId;

      allPlayers.add(Phase3PlayerInfo(
        playerId: playerId,
        playerName: playerName,
        hand: hand,
        penalties: penalties,
        isMe: isMe,
        boatStep: boatStep,
      ));

      if (isMe) {
        myCurrentStep = boatStep > 0 ? boatStep : null;
      }
    }

    final boatState = BoatState(
      stepCards: boatCards,
      boatPlayers: boatPlayers,
      waveActive: waveActive,
      currentFlipCard: currentFlipCard,
      currentFlipStep: currentFlipStep,
      step5Dedicated: step5Dedicated,
      revealedCards: revealedCards,
      phase3Votes: phase3Votes,
      phase3VotingComplete: phase3VotingComplete,
    );

    // Check if current player has voted
    final hasVoted = _myPlayerId != null && phase3Votes.containsKey(_myPlayerId!);

    // Determine if player can make a choice
    final canMakeChoice = _canMakeChoice(myCurrentStep, waveActive, step5Dedicated, currentFlipCard, hasVoted, phase3VotingComplete);

    // Generate status message
    final statusMessage = _generateStatusMessage(myCurrentStep, waveActive, step5Dedicated, currentFlipCard, hasVoted, phase3VotingComplete, phase3Votes, boatPlayers);

    // Debug logging - detailed state information
    debugPrint('Phase 3 State: step5Dedicated=$step5Dedicated, waveActive=$waveActive, myStep=$myCurrentStep, revealedCards=${revealedCards.length}');
    debugPrint('Phase 3 State: boatPlayers=$boatPlayers, allPlayers=${allPlayers.map((p) => '${p.playerName}:${p.boatStep}').toList()}');
    debugPrint('Phase 3 State: boatCards=${boatCards.length}, currentFlipCard=$currentFlipCard, currentFlipStep=$currentFlipStep');
    debugPrint('Phase 3 State: phase3Votes=${phase3Votes.length}, phase3VotingComplete=$phase3VotingComplete');

    emit(Phase3State.viewModel(Phase3ViewModel(
      gameId: _gameId!,
      allPlayers: allPlayers,
      boatState: boatState,
      waitingForAction: false,
      statusMessage: statusMessage,
      canMakeChoice: canMakeChoice,
      myCurrentStep: myCurrentStep,
      hasVoted: hasVoted,
    )));
  }

  bool _canMakeChoice(int? myStep, bool waveActive, bool step5Dedicated, int? currentFlipCard, bool hasVoted, bool phase3VotingComplete) {
    if (!waveActive || myStep == null || hasVoted || phase3VotingComplete) {
      return false; // Wave not active, not in boat, already voted, or voting complete
    }



    if (step5Dedicated) {
      return myStep == 5; // Only Step 5 players can act on dedicated flips
    } else {
      // Find the highest step among all boat players
      int highestStep = 0;
      for (final playerData in _currentPlayersData ?? []) {
        final playerId = playerData[FirestorePaths.id] as String?;
        if (playerId != null) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep > 0 && boatStep <= 4) {
            highestStep = math.max(highestStep, boatStep);
          }
        }
      }

      // Only players at the highest step can vote
      return myStep == highestStep && myStep >= 1 && myStep <= 4;
    }
  }

  String? _generateStatusMessage(int? myStep, bool waveActive, bool step5Dedicated, int? currentFlipCard, bool hasVoted, bool phase3VotingComplete, Map<String, bool> phase3Votes, List<String> boatPlayers) {
    if (myStep == null) {
      return 'Not in boat';
    }

    if (!waveActive) {
      return 'Waiting for wave to start';
    }

    if (phase3VotingComplete) {
      return 'All voted - revealing card...';
    }

    // Count eligible voters for this flip
    int eligibleVoters = 0;
    final votedCount = phase3Votes.length;

    if (step5Dedicated) {
      // Only Step 5 players can vote
      for (final playerId in boatPlayers) {
        final playerData = _currentPlayersData?.firstWhere(
          (p) => p[FirestorePaths.id] == playerId,
          orElse: () => <String, dynamic>{},
        );
        if (playerData != null && playerData.isNotEmpty) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep == 5) eligibleVoters++;
        }
      }
    } else {
      // Find the highest step among all boat players
      int highestStep = 0;
      for (final playerId in boatPlayers) {
        final playerData = _currentPlayersData?.firstWhere(
          (p) => p[FirestorePaths.id] == playerId,
          orElse: () => <String, dynamic>{},
        );
        if (playerData != null && playerData.isNotEmpty) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep > 0 && boatStep <= 4) {
            highestStep = math.max(highestStep, boatStep);
          }
        }
      }

      // Only players at the highest step can vote
      for (final playerId in boatPlayers) {
        final playerData = _currentPlayersData?.firstWhere(
          (p) => p[FirestorePaths.id] == playerId,
          orElse: () => <String, dynamic>{},
        );
        if (playerData != null && playerData.isNotEmpty) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep == highestStep && boatStep >= 1 && boatStep <= 4) {
            eligibleVoters++;
          }
        }
      }
    }

    if (hasVoted) {
      return 'Voted - waiting for others ($votedCount/$eligibleVoters)';
    }

    if (step5Dedicated) {
      if (myStep == 5) {
        return 'Step 5 flip - make your choice! ($votedCount/$eligibleVoters voted)';
      } else {
        return 'Waiting for Step 5 players... ($votedCount/$eligibleVoters voted)';
      }
    } else {
      // Find the highest step among all boat players
      int highestStep = 0;
      for (final playerData in _currentPlayersData ?? []) {
        final playerId = playerData[FirestorePaths.id] as String?;
        if (playerId != null) {
          final boatStep = playerData[FirestorePaths.boatStep] as int? ?? 0;
          if (boatStep > 0 && boatStep <= 4) {
            highestStep = math.max(highestStep, boatStep);
          }
        }
      }

      if (myStep == highestStep && myStep >= 1 && myStep <= 4) {
        return 'Make your choice! ($votedCount/$eligibleVoters voted)';
      } else if (myStep >= 1 && myStep <= 4 && myStep < highestStep) {
        return 'Waiting for Step $highestStep players...';
      } else if (myStep == 5) {
        return 'Waiting for Step 5 flip...';
      } else {
        return 'Waiting for next wave...';
      }
    }
  }

  /// Make a higher/lower choice for the current step
  Future<void> makeChoice({required bool isHigher}) async {
    final currentState = state;
    if (currentState is! _ViewModel || !currentState.vm.canMakeChoice) {
      return;
    }

    try {
      emit(Phase3State.viewModel(currentState.vm.copyWith(waitingForAction: true)));

      await _gameRepository.votePhase3Choice(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        isHigher: isHigher,
      );

      debugPrint('Voted Phase 3 choice: ${isHigher ? 'Higher' : 'Lower'}');
    } catch (e) {
      debugPrint('Error voting Phase 3 choice: $e');
      emit(Phase3State.error(e.toString()));
    }
  }

  /// Leave the current game and return to home
  Future<void> leaveGame() async {
    final gid = _gameId;
    final pid = _myPlayerId;
    if (gid == null || pid == null) return;
    try {
      await _gameRepository.leaveGame(gameId: gid, playerId: pid);
      await _appStateRepository.setState(const AppState(route: AppRoutes.home, isHost: false));
      debugPrint('Left game from Phase 3');
    } catch (e) {
      debugPrint('Error leaving game: $e');
      emit(Phase3State.error(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();
    return super.close();
  }
}
