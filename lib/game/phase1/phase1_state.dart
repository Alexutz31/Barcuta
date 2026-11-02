part of 'phase1_cubit.dart';

/// Phase 1 questions in order
enum Phase1Question {
  redOrBlack,      // Question 1: Red or Black?
  higherOrLower,   // Question 2: Higher or Lower than first card?
  betweenOrOutside, // Question 3: Between or Outside first two cards?
  suitSameOrDifferent, // Question 4: Suit Same or Different from first three?
}

/// Player's answer choices for each question
enum RedBlackAnswer { red, black }
enum HigherLowerAnswer { higher, lower }
enum BetweenOutsideAnswer { between, outside }
enum SuitAnswer { same, different }


/// Last pick result for Phase 1 (for tint)
enum Phase1PickResult { correct, wrong }

@freezed
sealed class PlayerCards with _$PlayerCards {
  const factory PlayerCards({
    required String playerId,
    required String playerName,
    required List<int> cards, // cards revealed so far for this player
    required int penalties,
    @Default(true) bool isActive, // false if player left the game; used to gray out
    Phase1PickResult? lastPickResult, // null when no tint
  }) = _PlayerCards;
}

@freezed
sealed class Phase1ViewModel with _$Phase1ViewModel {
  const factory Phase1ViewModel({
    required String gameId,
    required String currentPlayerId,
    required String currentPlayerName,
    required Phase1Question currentQuestion,
    required List<PlayerCards> allPlayersCards, // all players' cards and info
    required bool isMyTurn,
    required bool waitingForAnswer,
    required int questionNumber, // 1-4 for display
  }) = _Phase1ViewModel;
}

@freezed
sealed class Phase1State with _$Phase1State {
  const factory Phase1State.initial() = _Initial;
  const factory Phase1State.loading() = _Loading;
  const factory Phase1State.viewModel(Phase1ViewModel vm) = _ViewModel;
  const factory Phase1State.waitingForNextPlayer() = _WaitingForNextPlayer;
  const factory Phase1State.phase1Complete() = _Phase1Complete;
  const factory Phase1State.error(String message) = _Error;
}
