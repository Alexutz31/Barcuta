part of 'lounge_cubit.dart';

@freezed
sealed class LoungeState with _$LoungeState {
  const factory LoungeState.initial() = _Initial;
  const factory LoungeState.loading() = _Loading;
  const factory LoungeState.viewModel(LoungeViewModel vm) = _ViewModel;
  const factory LoungeState.started() = _Started; // redirect later to actual game
  const factory LoungeState.closed() = _Closed; // game destroyed or left
}

