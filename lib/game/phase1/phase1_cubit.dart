import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../repositories/game_repository.dart';
import '../../repositories/app_state_repository.dart';
import '../../constants/firestore_paths.dart';
import '../../models/playing_card.dart';

import '../../constants/app_routes.dart';

part 'phase1_cubit.freezed.dart';
part 'phase1_state.dart';

class Phase1Cubit extends Cubit<Phase1State> {
  Phase1Cubit({
    required GameRepository gameRepository,
    required AppStateRepository appStateRepository,
  })  : _gameRepository = gameRepository,
        _appStateRepository = appStateRepository,
        super(const Phase1State.initial());

  final GameRepository _gameRepository;
  final AppStateRepository _appStateRepository;

  StreamSubscription? _gameSubscription;
  StreamSubscription? _playersSubscription;

  String? _gameId;
  String? _myPlayerId;
  Phase1ViewModel? _lastViewModel; // Store last view model to keep showing during phase complete

  Future<void> start({required String gameId}) async {
    emit(const Phase1State.loading());
    _gameId = gameId;
    
    // Get my player ID from app state
    final appState = await _appStateRepository.getState();
    _myPlayerId = appState?.playerId;
    
    if (_myPlayerId == null) {
      emit(const Phase1State.error('Player ID not found'));
      return;
    }

    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();

    // Listen to game state changes
    _gameSubscription = _gameRepository.watchGame(gameId).listen((gameSnap) {
      if (!gameSnap.exists) {
        emit(const Phase1State.error('Game not found'));
        return;
      }
      
      _handleGameUpdate(gameSnap.data()!);
    });

    // Listen to player changes for penalties and names
    _playersSubscription = _gameRepository.watchPlayers(gameId).listen((playersSnap) {
      _handlePlayersUpdate(playersSnap.docs.map((doc) => doc.data()).toList());
    });
  }

  void _handleGameUpdate(Map<String, dynamic> gameData) {
    final phase = gameData[FirestorePaths.phase] as String?;
    if (phase != 'phase1') {
      // Game moved to different phase
      if (phase == 'phase2') {
        // Keep showing the last view model, but hide answer buttons while transitioning
        // by forcing waitingForAnswer=true. The BlocListener handles delayed navigation.
        if (_lastViewModel != null) {
          final transitioningVm = _lastViewModel!.copyWith(waitingForAnswer: true);
          _lastViewModel = transitioningVm;
          emit(Phase1State.viewModel(transitioningVm));
        }
        emit(const Phase1State.phase1Complete());
      }
      return;
    }

    final playerOrder = (gameData[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? [];
    final formerPlayers = (gameData[FirestorePaths.formerPlayers] as List?)?.cast<String>() ?? [];
    final currentPlayerIndex = gameData[FirestorePaths.currentPlayerIndex] as int? ?? 0;
    final currentQuestionIndex = gameData[FirestorePaths.currentQuestionIndex] as int? ?? 0;

    if (playerOrder.isEmpty || currentPlayerIndex >= playerOrder.length) {
      emit(const Phase1State.error('Invalid game state'));
      return;
    }

    final currentPlayerId = playerOrder[currentPlayerIndex];
    final isMyTurn = currentPlayerId == _myPlayerId;

    // Determine current question
    Phase1Question currentQuestion;
    switch (currentQuestionIndex) {
      case 0:
        currentQuestion = Phase1Question.redOrBlack;
        break;
      case 1:
        currentQuestion = Phase1Question.higherOrLower;
        break;
      case 2:
        currentQuestion = Phase1Question.betweenOrOutside;
        break;
      case 3:
        currentQuestion = Phase1Question.suitSameOrDifferent;
        break;
      default:
        // This shouldn't happen with new flow
        emit(const Phase1State.error('Invalid question index'));
        return;
    }

    // Store game data for when player data arrives
    _currentGameData = {
      'currentPlayerId': currentPlayerId,
      'currentQuestion': currentQuestion,
      'isMyTurn': isMyTurn,
      'playerOrder': playerOrder,
      'formerPlayers': formerPlayers,
      'phase1LastResults': (gameData[FirestorePaths.phase1LastResults] as Map?) ?? const <String, dynamic>{},
      'questionNumber': currentQuestionIndex + 1,
    };

    // Update view model if we have player data
    _updateViewModelIfReady();
  }

  Map<String, dynamic>? _currentGameData;
  List<Map<String, dynamic>>? _currentPlayersData;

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

    final currentPlayerId = gameData['currentPlayerId'] as String;
    final currentQuestion = gameData['currentQuestion'] as Phase1Question;
    final isMyTurn = gameData['isMyTurn'] as bool;
    final playerOrder = gameData['playerOrder'] as List<String>;
    final formerPlayers = (gameData['formerPlayers'] as List?)?.cast<String>() ?? <String>[];
    final lastResultsMapRaw = Map<String, dynamic>.from((gameData['phase1LastResults'] as Map?) ?? const <String, dynamic>{});
    final questionNumber = gameData['questionNumber'] as int;

    // Build all players' cards data
    final allPlayersCards = <PlayerCards>[];
    String currentPlayerName = currentPlayerId;

    for (final playerId in playerOrder) {
      final playerData = playersData.firstWhere(
        (p) => p[FirestorePaths.id] == playerId,
        orElse: () => <String, dynamic>{},
      );

      final playerName = playerData[FirestorePaths.name] as String? ?? playerId;
      final penalties = playerData[FirestorePaths.penalties] as int? ?? 0;
      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];

      final lastRaw = lastResultsMapRaw[playerId];
      final Phase1PickResult? lastPickResult =
          lastRaw == null ? null : ((lastRaw as bool) ? Phase1PickResult.correct : Phase1PickResult.wrong);

      allPlayersCards.add(PlayerCards(
        playerId: playerId,
        playerName: playerName,
        cards: hand,
        penalties: penalties,
        isActive: true,
        lastPickResult: lastPickResult,
      ));

      if (playerId == currentPlayerId) {
        currentPlayerName = playerName;
      }
    }

    // Append former players (grayed-out) for Phase 1 display
    for (final leftId in formerPlayers) {
      if (playerOrder.contains(leftId)) continue; // skip if still active
      allPlayersCards.add(const PlayerCards(
        playerId: '',
        playerName: '',
        cards: <int>[],
        penalties: 0,
        isActive: false,
        lastPickResult: null,
      ).copyWith(playerId: leftId, playerName: leftId));
    }

    final viewModel = Phase1ViewModel(
      gameId: _gameId!,
      currentPlayerId: currentPlayerId,
      currentPlayerName: currentPlayerName,
      currentQuestion: currentQuestion,
      allPlayersCards: allPlayersCards,
      isMyTurn: isMyTurn,
      waitingForAnswer: false,
      questionNumber: questionNumber,
    );

    _lastViewModel = viewModel; // Store for phase complete state
    emit(Phase1State.viewModel(viewModel));
  }

  /// Answer Red or Black question
  Future<void> answerRedOrBlack(RedBlackAnswer answer) async {
    await _processAnswer(() async {
      // Draw a card for the player
      final drawnCards = await _gameRepository.drawToPlayerHand(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        count: 1,
      );
      
      if (drawnCards.isEmpty) {
        throw Exception('No cards left in deck');
      }

      final cardId = drawnCards.first;
      final card = PlayingCard(id: cardId);
      final isRed = card.suit.isRed;
      final isCorrect = (answer == RedBlackAnswer.red && isRed) || 
                       (answer == RedBlackAnswer.black && !isRed);

      if (!isCorrect) {
        await _addPenalty();
      }
      // Store last result for tinting
      await _gameRepository.setPhase1LastResult(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        isCorrect: isCorrect,
      );

      await _advanceToNextQuestion();
    });
  }

  /// Answer Higher or Lower question
  Future<void> answerHigherOrLower(HigherLowerAnswer answer) async {
    await _processAnswer(() async {
      final currentState = state;
      if (currentState is! _ViewModel) {
        throw Exception('Invalid state');
      }

      // Find my player cards
      final myPlayerCards = currentState.vm.allPlayersCards.firstWhere(
        (p) => p.playerId == _myPlayerId,
        orElse: () => throw Exception('Player not found'),
      );

      if (myPlayerCards.cards.isEmpty) {
        throw Exception('No first card available');
      }

      final firstCard = PlayingCard(id: myPlayerCards.cards.first);

      // Draw second card
      final drawnCards = await _gameRepository.drawToPlayerHand(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        count: 1,
      );

      if (drawnCards.isEmpty) {
        throw Exception('No cards left in deck');
      }

      final secondCard = PlayingCard(id: drawnCards.first);
      final isHigher = secondCard.rank > firstCard.rank;
      final isLower = secondCard.rank < firstCard.rank;
      final isEqual = secondCard.rank == firstCard.rank;

      // Equal is considered wrong
      final isCorrect = !isEqual &&
                       ((answer == HigherLowerAnswer.higher && isHigher) ||
                        (answer == HigherLowerAnswer.lower && isLower));

      if (!isCorrect) {
        await _addPenalty();
      }
      // Store last result for tinting
      await _gameRepository.setPhase1LastResult(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        isCorrect: isCorrect,
      );

      await _advanceToNextQuestion();
    });
  }

  /// Answer Between or Outside question
  Future<void> answerBetweenOrOutside(BetweenOutsideAnswer answer) async {
    await _processAnswer(() async {
      final currentState = state;
      if (currentState is! _ViewModel) {
        throw Exception('Invalid state');
      }

      // Find my player cards
      final myPlayerCards = currentState.vm.allPlayersCards.firstWhere(
        (p) => p.playerId == _myPlayerId,
        orElse: () => throw Exception('Player not found'),
      );

      if (myPlayerCards.cards.length < 2) {
        throw Exception('Need at least 2 cards for this question');
      }

      final hand = myPlayerCards.cards;
      final firstCard = PlayingCard(id: hand[0]);
      final secondCard = PlayingCard(id: hand[1]);

      // Draw third card
      final drawnCards = await _gameRepository.drawToPlayerHand(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        count: 1,
      );

      if (drawnCards.isEmpty) {
        throw Exception('No cards left in deck');
      }

      final thirdCard = PlayingCard(id: drawnCards.first);
      final minRank = [firstCard.rank, secondCard.rank].reduce((a, b) => a < b ? a : b);
      final maxRank = [firstCard.rank, secondCard.rank].reduce((a, b) => a > b ? a : b);

      final isBetween = thirdCard.rank > minRank && thirdCard.rank < maxRank;
      final isOutside = thirdCard.rank < minRank || thirdCard.rank > maxRank;
      final isEqual = thirdCard.rank == minRank || thirdCard.rank == maxRank;

      // Equal to boundary is considered wrong
      final isCorrect = !isEqual &&
                       ((answer == BetweenOutsideAnswer.between && isBetween) ||
                        (answer == BetweenOutsideAnswer.outside && isOutside));

      if (!isCorrect) {
        await _addPenalty();
      }
      // Store last result for tinting
      await _gameRepository.setPhase1LastResult(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        isCorrect: isCorrect,
      );

      await _advanceToNextQuestion();
    });
  }

  /// Answer Suit Same or Different question
  Future<void> answerSuitSameOrDifferent(SuitAnswer answer) async {
    await _processAnswer(() async {
      final currentState = state;
      if (currentState is! _ViewModel) {
        throw Exception('Invalid state');
      }

      // Find my player cards
      final myPlayerCards = currentState.vm.allPlayersCards.firstWhere(
        (p) => p.playerId == _myPlayerId,
        orElse: () => throw Exception('Player not found'),
      );

      if (myPlayerCards.cards.length < 3) {
        throw Exception('Need at least 3 cards for this question');
      }

      final hand = myPlayerCards.cards;
      final existingSuits = hand.map((cardId) => PlayingCard(id: cardId).suit).toSet();

      // Draw fourth card
      final drawnCards = await _gameRepository.drawToPlayerHand(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        count: 1,
      );

      if (drawnCards.isEmpty) {
        throw Exception('No cards left in deck');
      }

      final fourthCard = PlayingCard(id: drawnCards.first);
      final isSameSuit = existingSuits.contains(fourthCard.suit);

      final isCorrect = (answer == SuitAnswer.same && isSameSuit) ||
                       (answer == SuitAnswer.different && !isSameSuit);

      if (!isCorrect) {
        await _addPenalty();
      }
      // Store last result for tinting
      await _gameRepository.setPhase1LastResult(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        isCorrect: isCorrect,
      );

      await _advanceToNextQuestion();
    });
  }

  Future<void> _processAnswer(Future<void> Function() answerLogic) async {
    final currentState = state;
    if (currentState is! _ViewModel) return;

    final updatedViewModel = currentState.vm.copyWith(waitingForAnswer: true);
    _lastViewModel = updatedViewModel; // Store updated view model
    emit(Phase1State.viewModel(updatedViewModel));

    try {
      await answerLogic();
    } catch (e) {
      debugPrint('Error processing answer: $e');
      emit(Phase1State.error(e.toString()));
    }
  }

  Future<void> _addPenalty() async {
    await _gameRepository.addPenalty(
      gameId: _gameId!,
      playerId: _myPlayerId!,
    );
    debugPrint('Player $_myPlayerId gets a penalty');
  }

  Future<void> _advanceToNextQuestion() async {
    await _gameRepository.advancePhase1Turn(_gameId!);
    debugPrint('Advancing to next question/player');
  }

  /// Leave the current game and return to home
  Future<void> leaveGame() async {
    final gid = _gameId;
    final pid = _myPlayerId;
    if (gid == null || pid == null) return;
    try {
      await _gameRepository.leaveGame(gameId: gid, playerId: pid);
      await _appStateRepository.setState(const AppState(route: AppRoutes.home, isHost: false));
      debugPrint('Left game from Phase 1');
    } catch (e) {
      debugPrint('Error leaving game: $e');
      emit(Phase1State.error(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();
    return super.close();
  }
}
