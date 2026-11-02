import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../repositories/game_repository.dart';
import '../../repositories/app_state_repository.dart';
import '../../constants/firestore_paths.dart';
import '../../models/playing_card.dart';

import '../../constants/app_routes.dart';

part 'phase2_cubit.freezed.dart';
part 'phase2_state.dart';

class Phase2Cubit extends Cubit<Phase2State> {
  Phase2Cubit({
    required GameRepository gameRepository,
    required AppStateRepository appStateRepository,
  })  : _gameRepository = gameRepository,
        _appStateRepository = appStateRepository,
        super(const Phase2State.initial());

  final GameRepository _gameRepository;
  final AppStateRepository _appStateRepository;

  StreamSubscription? _gameSubscription;
  StreamSubscription? _playersSubscription;

  String? _gameId;
  String? _myPlayerId;

  Future<void> start({required String gameId}) async {
    emit(const Phase2State.loading());
    _gameId = gameId;

    // Get my player ID from app state
    final appState = await _appStateRepository.getState();
    _myPlayerId = appState?.playerId;

    if (_myPlayerId == null) {
      emit(const Phase2State.error('Player ID not found'));
      return;
    }

    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();

    // Listen to game state changes
    _gameSubscription = _gameRepository.watchGame(gameId).listen((gameSnap) {
      if (!gameSnap.exists) {
        emit(const Phase2State.error('Game not found'));
        return;
      }

      _handleGameUpdate(gameSnap.data()!);
    });

    // Listen to player changes
    _playersSubscription = _gameRepository.watchPlayers(gameId).listen((playersSnap) {
      _handlePlayersUpdate(playersSnap.docs.map((doc) => doc.data()).toList());
    });
  }

  Map<String, dynamic>? _currentGameData;
  List<Map<String, dynamic>>? _currentPlayersData;

  void _handleGameUpdate(Map<String, dynamic> gameData) {
    final phase = gameData[FirestorePaths.phase] as String?;
    if (phase != 'phase2') {
      // Game moved to different phase
      if (phase == 'phase3') {
        emit(const Phase2State.phase2Complete());
      }
      return;
    }

    final playerOrder = (gameData[FirestorePaths.playerOrder] as List?)?.cast<String>() ?? [];
    final currentSeries = gameData[FirestorePaths.currentSeries] as int? ?? 0;
    final commonTable = (gameData[FirestorePaths.commonTable] as List?)?.cast<int>() ?? [];

    if (playerOrder.isEmpty) {
      emit(const Phase2State.error('Invalid game state'));
      return;
    }

    if (currentSeries >= 5) {
      emit(const Phase2State.phase2Complete());
      return;
    }

    final advanceVotes = (gameData[FirestorePaths.advanceVotes] as List?)?.cast<String>() ?? [];
    final votingComplete = gameData[FirestorePaths.votingComplete] as bool? ?? false;

    // Store game data for when player data arrives
    _currentGameData = {
      'playerOrder': playerOrder,
      'currentSeries': currentSeries,
      'commonTable': commonTable,
      'advanceVotes': advanceVotes,
      'votingComplete': votingComplete,
      'seriesInProgress': commonTable.isNotEmpty, // Series is active if there are cards on table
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

    final playerOrder = gameData['playerOrder'] as List<String>;
    final currentSeriesIndex = gameData['currentSeries'] as int;
    final commonTable = gameData['commonTable'] as List<int>;
    final advanceVotes = gameData['advanceVotes'] as List<String>;
    final votingComplete = gameData['votingComplete'] as bool;
    final seriesInProgress = gameData['seriesInProgress'] as bool;

    final currentSeries = Phase2Series.getSeries(currentSeriesIndex);
    final hasVotedToAdvance = advanceVotes.contains(_myPlayerId);

    // Build all players' info
    final allPlayers = <Phase2PlayerInfo>[];
    List<int> myHand = [];

    for (final playerId in playerOrder) {
      final playerData = playersData.firstWhere(
        (p) => p[FirestorePaths.id] == playerId,
        orElse: () => <String, dynamic>{},
      );

      final playerName = playerData[FirestorePaths.name] as String? ?? playerId;
      final penalties = playerData[FirestorePaths.penalties] as int? ?? 0;
      final hand = (playerData[FirestorePaths.hand] as List?)?.cast<int>() ?? [];
      final isMe = playerId == _myPlayerId;

      // Parse penalty records
      final penaltyRecordsData = (playerData[FirestorePaths.penaltyRecords] as List?)?.cast<Map<String, dynamic>>() ?? [];
      final penaltyRecords = penaltyRecordsData.map((record) => PenaltyRecord(
        fromPlayerId: record['fromPlayerId'] as String? ?? '',
        fromPlayerName: record['fromPlayerName'] as String? ?? '',
        amount: record['amount'] as int? ?? 0,
        series: record['series'] as int? ?? 0,
      )).toList();

      allPlayers.add(Phase2PlayerInfo(
        playerId: playerId,
        playerName: playerName,
        hand: hand,
        penalties: penalties,
        isMe: isMe,
        penaltyRecords: penaltyRecords,
      ));

      if (isMe) {
        myHand = hand;
      }
    }

    // Calculate playable cards - always available if series is in progress
    final playableCards = seriesInProgress ? _calculatePlayableCards(myHand, commonTable) : <PlayableCard>[];

    emit(Phase2State.viewModel(Phase2ViewModel(
      gameId: _gameId!,
      currentSeries: currentSeries,
      commonTable: commonTable,
      allPlayers: allPlayers,
      playableCards: playableCards,
      waitingForAction: false,
      seriesInProgress: seriesInProgress,
      advanceVotes: advanceVotes,
      hasVotedToAdvance: hasVotedToAdvance,
      votingComplete: votingComplete,
    )));

    // Auto-vote to advance if my hand is empty and I haven't voted yet
    if (myHand.isEmpty && !hasVotedToAdvance && seriesInProgress) {
      debugPrint('Auto-voting to advance series because hand is empty');
      toggleAdvanceVote();
    }
  }

  List<PlayableCard> _calculatePlayableCards(List<int> myHand, List<int> commonTable) {
    if (commonTable.isEmpty) return [];

    // Get ranks of cards on the common table
    final tableRanks = commonTable.map((cardId) => PlayingCard(id: cardId).rank).toSet();

    // Group my hand by rank
    final handByRank = <int, List<int>>{};
    for (final cardId in myHand) {
      final rank = PlayingCard(id: cardId).rank;
      handByRank.putIfAbsent(rank, () => []).add(cardId);
    }

    // Find playable ranks (ranks that match table ranks)
    final playableCards = <PlayableCard>[];
    for (final rank in tableRanks) {
      final cardsOfRank = handByRank[rank];
      if (cardsOfRank != null && cardsOfRank.isNotEmpty) {
        playableCards.add(PlayableCard(
          cardIds: cardsOfRank, // All cards of this rank
          rank: rank,
          count: cardsOfRank.length,
        ));
      }
    }

    return playableCards;
  }

  /// Play cards of a specific rank and assign penalties
  Future<void> playCards({
    required int rank,
    required int count,
    required String targetPlayerId,
  }) async {
    final currentState = state;
    if (currentState is! _ViewModel || !currentState.vm.seriesInProgress) {
      return;
    }

    // Guard: do not allow playing if this player has voted to advance in this series
    if (currentState.vm.hasVotedToAdvance) {
      debugPrint('Ignoring playCards because player has voted to advance');
      emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: false)));
      return;
    }

    // Guard: only allow playing ranks currently playable on the common table
    final allowedRanks = currentState.vm.playableCards.map((pc) => pc.rank).toSet();
    if (!allowedRanks.contains(rank)) {
      debugPrint('Ignoring playCards for non-playable rank: $rank');
      emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: false)));
      return;
    }

    emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: true)));

    try {
      await _gameRepository.playCardsInPhase2(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        rank: rank,
        count: count,
        targetPlayerId: targetPlayerId,
        multiplier: currentState.vm.currentSeries.multiplier,
      );

      debugPrint('Played $count cards of rank $rank, assigned ${count * currentState.vm.currentSeries.multiplier} penalties to $targetPlayerId');
    } catch (e) {
      debugPrint('Error playing cards: $e');
      emit(Phase2State.error(e.toString()));
    }
  }


  /// Play multiple ranks at once and assign penalties in a single request
  Future<void> playMultipleCards({
    required Map<int, int> rankCounts, // rank -> count
    required String targetPlayerId,
  }) async {
    final currentState = state;
    if (currentState is! _ViewModel || !currentState.vm.seriesInProgress) {
      return;
    }

    if (currentState.vm.hasVotedToAdvance) {
      debugPrint('Ignoring playMultipleCards because player has voted to advance');
      emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: false)));
      return;
    }

    // Validate all ranks are currently playable
    final allowedRanks = currentState.vm.playableCards.map((pc) => pc.rank).toSet();
    final invalid = rankCounts.keys.where((r) => !allowedRanks.contains(r)).toList();
    if (invalid.isNotEmpty) {
      debugPrint('Ignoring playMultipleCards for non-playable ranks: $invalid');
      emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: false)));
      return;
    }

    emit(Phase2State.viewModel(currentState.vm.copyWith(waitingForAction: true)));

    try {
      await _gameRepository.playMultipleCardsInPhase2(
        gameId: _gameId!,
        playerId: _myPlayerId!,
        rankCounts: rankCounts,
        targetPlayerId: targetPlayerId,
        multiplier: currentState.vm.currentSeries.multiplier,
      );
      final total = rankCounts.values.fold<int>(0, (a, b) => a + b);
      debugPrint('Played $total cards across ranks ${rankCounts.keys.toList()}, assigned ${total * currentState.vm.currentSeries.multiplier} penalties to $targetPlayerId');
    } catch (e) {
      debugPrint('Error playing multiple cards: $e');
      emit(Phase2State.error(e.toString()));
    }
  }

  /// Toggle vote to advance to next series
  Future<void> toggleAdvanceVote() async {
    final currentState = state;
    if (currentState is! _ViewModel) {
      return;
    }

    try {
      await _gameRepository.toggleAdvanceVote(
        gameId: _gameId!,
        playerId: _myPlayerId!,
      );
      debugPrint('Toggled advance vote');
    } catch (e) {
      debugPrint('Error toggling advance vote: $e');
      emit(Phase2State.error(e.toString()));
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
      debugPrint('Left game from Phase 2');
    } catch (e) {
      debugPrint('Error leaving game: $e');
      emit(Phase2State.error(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _gameSubscription?.cancel();
    await _playersSubscription?.cancel();
    return super.close();
  }
}
