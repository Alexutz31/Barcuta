import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../repositories/game_repository.dart';
import '../repositories/app_state_repository.dart';
import '../constants/firestore_paths.dart';
import '../constants/app_routes.dart';

part 'lounge_cubit.freezed.dart';
part 'lounge_state.dart';

@freezed
sealed class LoungeViewModel with _$LoungeViewModel {
  const factory LoungeViewModel({
    required String gameId,
    required String code,
    required bool isHost,
    required List<String> players,
    required bool canStart,
  }) = _LoungeViewModel;
}

class LoungeCubit extends Cubit<LoungeState> {
  LoungeCubit({required GameRepository repo, required AppStateRepository appState})
      : _repo = repo,
        _appState = appState,
        super(const LoungeState.initial());

  final GameRepository _repo;
  final AppStateRepository _appState;
  StreamSubscription? _gameSub;
  StreamSubscription? _playersSub;
  Timer? _loadingTimeout;

  String? _playerId;
  String? _gameId;

  Future<void> start({required String gameId, required bool isHost}) async {
    emit(const LoungeState.loading());
    _gameId = gameId;

    final persisted = await _appState.getState();
    _playerId = persisted?.playerId;

    _gameSub?.cancel();
    _playersSub?.cancel();
    _loadingTimeout?.cancel();

    // Set a timeout for loading state - if we don't get a response in 10 seconds,
    // assume the game doesn't exist and navigate back to home
    _loadingTimeout = Timer(const Duration(seconds: 10), () {
      debugPrint('Loading timeout reached - game may not exist');
      _clearAppStateAndClose();
    });

    _gameSub = _repo.watchGame(gameId).listen((snap) {
      if (!snap.exists) {
        _clearAppStateAndClose();
        return;
      }
      final data = snap.data();
      if (data == null) {
        _clearAppStateAndClose();
        return;
      }
      final code = data[FirestorePaths.code] as String? ?? '';
      final phase = data[FirestorePaths.phase] as String? ?? 'created';

      if (phase == 'destroyed') {
        _clearAppStateAndClose();
        return;
      }
      if (phase == 'phase1' || phase == 'phase2' || phase == 'phase3') {
        emit(const LoungeState.started());
        return;
      }
      if (phase != 'created') {
        emit(const LoungeState.started());
        return;
      }

      // Cancel loading timeout since we got a valid response
      _loadingTimeout?.cancel();

      final current = state.maybeWhen(viewModel: (vm) => vm, orElse: () => null);
      emit(LoungeState.viewModel(LoungeViewModel(
        gameId: gameId,
        code: code,
        isHost: isHost,
        players: current?.players ?? const <String>[],
        canStart: isHost && (current?.players.length ?? 0) >= GameConstants.minPlayers,
      )));
    });

    _playersSub = _repo.watchPlayers(gameId).listen((snap) {
      final names = snap.docs
          .map((d) => (d.data()[FirestorePaths.name] as String?) ?? 'Player')
          .toList(growable: false);
      final current = state.maybeWhen(viewModel: (vm) => vm, orElse: () => null);
      if (current != null) {
        emit(LoungeState.viewModel(current.copyWith(
          players: names,
          canStart: current.isHost && names.length >= GameConstants.minPlayers,
        )));
      }
    });
  }

  Future<void> startGame(String gameId) => _repo.startGame(gameId);

  Future<void> leaveGame() async {
    final gid = _gameId;
    final pid = _playerId;
    if (gid == null || pid == null) return;
    await _repo.leaveGame(gameId: gid, playerId: pid);
    await _appState.setState(const AppState(route: AppRoutes.home, isHost: false));
    emit(const LoungeState.closed());
  }

  Future<void> destroyGame() async {
    final gid = _gameId;
    if (gid == null) return;
    await _repo.destroyGame(gid);
    await _appState.setState(const AppState(route: AppRoutes.home, isHost: false));
    emit(const LoungeState.closed());
  }

  /// Clear app state and emit closed state when game doesn't exist
  Future<void> _clearAppStateAndClose() async {
    try {
      await _appState.clear();
      debugPrint('App state cleared - game no longer exists');
    } catch (e) {
      debugPrint('Error clearing app state: $e');
    }
    emit(const LoungeState.closed());
  }

  @override
  Future<void> close() async {
    await _gameSub?.cancel();
    await _playersSub?.cancel();
    _loadingTimeout?.cancel();
    return super.close();
  }

  Future<void> dispose() async {
    await _gameSub?.cancel();
    await _playersSub?.cancel();
    _loadingTimeout?.cancel();
  }
}

