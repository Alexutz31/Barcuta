import 'package:freezed_annotation/freezed_annotation.dart';

part 'game.freezed.dart';

/// Segmented state-friendly enum for game phase.
/// Keep extensible by using string values in Firestore.
enum GamePhase {
  created,
  phase1, // Warm up - 4 questions per player
  phase2, // Common Table - series & multipliers
  phase3, // The Boat - waves & steps
  finished,
}

@freezed
sealed class Game with _$Game {
  const Game._();

  const factory Game({
    required String id,
    required String code, // 4-digit room code
    required GamePhase phase,
    @Default(<int>[]) List<int> deck, // remaining deck as card ids top-first
    @Default(0) int drawIndex, // index to next card to draw, avoids rewriting deck
    @Default(<int>[]) List<int> gameHand, // central pile/hand if game draws
    required DateTime createdAt,
    required int maxPlayers,
    // Phase 1 specific fields
    @Default(<String>[]) List<String> playerOrder, // clockwise turn order
    @Default(0) int currentPlayerIndex, // index in playerOrder for current turn
    @Default(0) int currentQuestionIndex, // 0-3 for the 4 questions in Phase 1
    // Phase 2 specific fields
    @Default(0) int currentSeries, // 0-4 for the 5 series in Phase 2
    @Default(<int>[]) List<int> commonTable, // cards exposed in the middle
    @Default(<int>[]) List<int> discardPile, // cards that have been played and discarded
    @Default(<String>[]) List<String> advanceVotes, // players who voted to advance to next series
  }) = _Game;
}

