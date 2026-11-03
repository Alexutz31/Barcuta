import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../repositories/game_repository.dart';
import '../repositories/name_repository.dart';
import '../repositories/app_state_repository.dart';
import '../constants/app_routes.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required GameRepository gameRepository,
    required NameRepository nameRepository,
    required AppStateRepository appStateRepository,
  }) : _repo = gameRepository,
       _names = nameRepository,
       _appState = appStateRepository,
       super(const HomeState.initial());

  final GameRepository _repo;
  final NameRepository _names;
  final AppStateRepository _appState;

  Future<String> hostGameWithName(String name) async {
    emit(const HomeState.loading());
    try {
      await _names.setName(name);
      final res = await _repo.hostGame(hostName: name);
      await _appState.setState(
        AppState(
          route: AppRoutes.lounge,
          gameId: res.$1,
          playerId: res.$2,
          isHost: true,
        ),
      );
      return res.$1; // gameId
    } finally {
      if (!isClosed) emit(const HomeState.idle());
    }
  }

  Future<(String gameId, String playerId)> joinGameWithName({
    required String code,
    required String playerName,
  }) async {
    emit(const HomeState.loading());
    try {
      await _names.setName(playerName);
      final res = await _repo.joinGame(code: code, playerName: playerName);
      await _appState.setState(
        AppState(
          route: AppRoutes.lounge,
          gameId: res.$1,
          playerId: res.$2,
          isHost: false,
        ),
      );
      return res;
    } finally {
      if (!isClosed) emit(const HomeState.idle());
    }
  }
}
