part of 'phase2_cubit.dart';

/// Phase 2 series configuration
class Phase2Series {
  const Phase2Series({
    required this.seriesNumber,
    required this.cardsExposed,
    required this.multiplier,
  });

  final int seriesNumber; // 1-5
  final int cardsExposed; // 5, 4, 3, 2, 1
  final int multiplier; // 1, 2, 3, 4, 5

  static const List<Phase2Series> allSeries = [
    Phase2Series(seriesNumber: 1, cardsExposed: 5, multiplier: 1),
    Phase2Series(seriesNumber: 2, cardsExposed: 4, multiplier: 2),
    Phase2Series(seriesNumber: 3, cardsExposed: 3, multiplier: 3),
    Phase2Series(seriesNumber: 4, cardsExposed: 2, multiplier: 4),
    Phase2Series(seriesNumber: 5, cardsExposed: 1, multiplier: 5),
  ];

  static Phase2Series getSeries(int seriesIndex) {
    if (seriesIndex < 0 || seriesIndex >= allSeries.length) {
      throw ArgumentError('Invalid series index: $seriesIndex');
    }
    return allSeries[seriesIndex];
  }
}

/// Represents a card that can be played from hand
@freezed
sealed class PlayableCard with _$PlayableCard {
  const factory PlayableCard({
    required List<int> cardIds, // all cards of this rank the player has
    required int rank,
    required int count, // how many of this rank the player has
  }) = _PlayableCard;
}

/// Player's hand and penalty info for Phase 2
@freezed
sealed class Phase2PlayerInfo with _$Phase2PlayerInfo {
  const factory Phase2PlayerInfo({
    required String playerId,
    required String playerName,
    required List<int> hand,
    required int penalties,
    required bool isMe,
    @Default(<PenaltyRecord>[]) List<PenaltyRecord> penaltyRecords,
  }) = _Phase2PlayerInfo;
}

@freezed
sealed class PenaltyRecord with _$PenaltyRecord {
  const factory PenaltyRecord({
    required String fromPlayerId,
    required String fromPlayerName,
    required int amount,
    required int series,
  }) = _PenaltyRecord;
}

@freezed
sealed class Phase2ViewModel with _$Phase2ViewModel {
  const factory Phase2ViewModel({
    required String gameId,
    required Phase2Series currentSeries,
    required List<int> commonTable, // cards exposed in the middle
    required List<Phase2PlayerInfo> allPlayers,
    required List<PlayableCard> playableCards, // cards I can play
    required bool waitingForAction,
    required bool seriesInProgress, // true if series is active, false if transitioning
    required List<String> advanceVotes, // players who voted to advance
    required bool hasVotedToAdvance, // whether I have voted to advance
    required bool votingComplete, // true when all voted but still in delay
  }) = _Phase2ViewModel;
}

@freezed
sealed class Phase2State with _$Phase2State {
  const factory Phase2State.initial() = _Initial;
  const factory Phase2State.loading() = _Loading;
  const factory Phase2State.viewModel(Phase2ViewModel vm) = _ViewModel;
  const factory Phase2State.waitingForNextPlayer() = _WaitingForNextPlayer;
  const factory Phase2State.seriesComplete() = _SeriesComplete;
  const factory Phase2State.phase2Complete() = _Phase2Complete;
  const factory Phase2State.error(String message) = _Error;
}
