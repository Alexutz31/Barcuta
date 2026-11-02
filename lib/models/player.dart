import 'package:freezed_annotation/freezed_annotation.dart';

part 'player.freezed.dart';

@freezed
sealed class Player with _$Player {
  const Player._();

  const factory Player({
    required String id,
    required String name,
    @Default(<int>[]) List<int> hand, // card ids
    required DateTime joinedAt,
    @Default(0) int penalties, // penalty count
    @Default(<PenaltyRecord>[]) List<PenaltyRecord> penaltyRecords, // detailed penalty tracking
  }) = _Player;
}

@freezed
sealed class PenaltyRecord with _$PenaltyRecord {
  const factory PenaltyRecord({
    required String fromPlayerId,
    required String fromPlayerName,
    required int amount,
    required int series, // which series this penalty was received in
  }) = _PenaltyRecord;
}

