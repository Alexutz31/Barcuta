part of 'home_cubit.dart';

@sealed
@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = _Loading;
  const factory HomeState.idle() = _Idle;
}

