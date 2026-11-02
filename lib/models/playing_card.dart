import 'dart:math';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'playing_card.freezed.dart';

/// Suits in fixed order to ensure stable integer encoding.
enum Suit { clubs, diamonds, hearts, spades }

extension SuitX on Suit {
  bool get isRed => this == Suit.hearts || this == Suit.diamonds;
  bool get isBlack => !isRed;
}

/// Freezed model kept light. Only stores `id` (0..51) for Firestore efficiency.
@freezed
sealed class PlayingCard with _$PlayingCard {
  const PlayingCard._();
  const factory PlayingCard({required int id}) = _PlayingCard;

  /// Rank: 2..14 (J=11, Q=12, K=13, A=14)
  int get rank => 2 + (id % 13);
  Suit get suit => Suit.values[id ~/ 13];

  static int encode(int rank, Suit suit) {
    final rIndex = rank - 2; // 0..12
    final sIndex = suit.index; // 0..3
    return sIndex * 13 + rIndex; // 0..51
  }

  static PlayingCard from({required int rank, required Suit suit}) =>
      PlayingCard(id: encode(rank, suit));

  static List<int> fullDeckIds() =>
      List<int>.generate(52, (i) => i, growable: false);

  /// Returns a shuffled copy of the standard 52-card deck ids.
  static List<int> shuffledDeckIds({Random? random}) {
    final rng = random ?? Random.secure();
    final list = fullDeckIds();
    // Fisher-Yates
    for (int i = list.length - 1; i > 0; i--) {
      final j = rng.nextInt(i + 1);
      final tmp = list[i];
      list[i] = list[j];
      list[j] = tmp;
    }
    return list;
  }
}

