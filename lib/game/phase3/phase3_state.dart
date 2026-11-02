part of 'phase3_cubit.dart';

/// Represents a player's information in Phase 3
@freezed
sealed class Phase3PlayerInfo with _$Phase3PlayerInfo {
  const factory Phase3PlayerInfo({
    required String playerId,
    required String playerName,
    required List<int> hand,
    required int penalties,
    required bool isMe,
    required int boatStep, // 0 = not in boat, 1-5 = current step
  }) = _Phase3PlayerInfo;
}

/// Represents the boat state with step cards
@freezed
sealed class BoatState with _$BoatState {
  const factory BoatState({
    required List<int> stepCards, // 5 cards: steps 1-4 face up, step 5 face down
    required List<String> boatPlayers, // Player IDs currently in boat
    required bool waveActive, // True if wave is in progress
    required int? currentFlipCard, // Current revealed card (null if no flip active)
    required int? currentFlipStep, // Which step (1-5) the current flip is for
    required bool step5Dedicated, // True if next flip is Step 5 only
    required Map<String, int> revealedCards, // stepNumber -> most recent revealed card ID
    required Map<String, bool> phase3Votes, // Player votes: playerId -> isHigher
    required bool phase3VotingComplete, // True when all voted but still in delay
  }) = _BoatState;
}

@freezed
sealed class Phase3ViewModel with _$Phase3ViewModel {
  const factory Phase3ViewModel({
    required String gameId,
    required List<Phase3PlayerInfo> allPlayers,
    required BoatState boatState,
    required bool waitingForAction,
    required String? statusMessage,
    required bool canMakeChoice, // True if player can make higher/lower choice
    required int? myCurrentStep, // My current step (null if not in boat)
    required bool hasVoted, // True if current player has voted
  }) = _Phase3ViewModel;
}

@freezed
sealed class Phase3State with _$Phase3State {
  const factory Phase3State.initial() = _Initial;
  const factory Phase3State.loading() = _Loading;
  const factory Phase3State.viewModel(Phase3ViewModel vm) = _ViewModel;
  const factory Phase3State.enteringBoat() = _EnteringBoat;
  const factory Phase3State.waitingForWave() = _WaitingForWave;
  const factory Phase3State.phase3Complete() = _Phase3Complete;
  const factory Phase3State.error(String message) = _Error;
}
