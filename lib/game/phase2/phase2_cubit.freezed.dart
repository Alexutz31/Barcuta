// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phase2_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlayableCard {

 List<int> get cardIds;// all cards of this rank the player has
 int get rank; int get count;
/// Create a copy of PlayableCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayableCardCopyWith<PlayableCard> get copyWith => _$PlayableCardCopyWithImpl<PlayableCard>(this as PlayableCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayableCard&&const DeepCollectionEquality().equals(other.cardIds, cardIds)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cardIds),rank,count);

@override
String toString() {
  return 'PlayableCard(cardIds: $cardIds, rank: $rank, count: $count)';
}


}

/// @nodoc
abstract mixin class $PlayableCardCopyWith<$Res>  {
  factory $PlayableCardCopyWith(PlayableCard value, $Res Function(PlayableCard) _then) = _$PlayableCardCopyWithImpl;
@useResult
$Res call({
 List<int> cardIds, int rank, int count
});




}
/// @nodoc
class _$PlayableCardCopyWithImpl<$Res>
    implements $PlayableCardCopyWith<$Res> {
  _$PlayableCardCopyWithImpl(this._self, this._then);

  final PlayableCard _self;
  final $Res Function(PlayableCard) _then;

/// Create a copy of PlayableCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardIds = null,Object? rank = null,Object? count = null,}) {
  return _then(_self.copyWith(
cardIds: null == cardIds ? _self.cardIds : cardIds // ignore: cast_nullable_to_non_nullable
as List<int>,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayableCard].
extension PlayableCardPatterns on PlayableCard {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayableCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayableCard() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayableCard value)  $default,){
final _that = this;
switch (_that) {
case _PlayableCard():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayableCard value)?  $default,){
final _that = this;
switch (_that) {
case _PlayableCard() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> cardIds,  int rank,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayableCard() when $default != null:
return $default(_that.cardIds,_that.rank,_that.count);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> cardIds,  int rank,  int count)  $default,) {final _that = this;
switch (_that) {
case _PlayableCard():
return $default(_that.cardIds,_that.rank,_that.count);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> cardIds,  int rank,  int count)?  $default,) {final _that = this;
switch (_that) {
case _PlayableCard() when $default != null:
return $default(_that.cardIds,_that.rank,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _PlayableCard implements PlayableCard {
  const _PlayableCard({required final  List<int> cardIds, required this.rank, required this.count}): _cardIds = cardIds;
  

 final  List<int> _cardIds;
@override List<int> get cardIds {
  if (_cardIds is EqualUnmodifiableListView) return _cardIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cardIds);
}

// all cards of this rank the player has
@override final  int rank;
@override final  int count;

/// Create a copy of PlayableCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayableCardCopyWith<_PlayableCard> get copyWith => __$PlayableCardCopyWithImpl<_PlayableCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayableCard&&const DeepCollectionEquality().equals(other._cardIds, _cardIds)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cardIds),rank,count);

@override
String toString() {
  return 'PlayableCard(cardIds: $cardIds, rank: $rank, count: $count)';
}


}

/// @nodoc
abstract mixin class _$PlayableCardCopyWith<$Res> implements $PlayableCardCopyWith<$Res> {
  factory _$PlayableCardCopyWith(_PlayableCard value, $Res Function(_PlayableCard) _then) = __$PlayableCardCopyWithImpl;
@override @useResult
$Res call({
 List<int> cardIds, int rank, int count
});




}
/// @nodoc
class __$PlayableCardCopyWithImpl<$Res>
    implements _$PlayableCardCopyWith<$Res> {
  __$PlayableCardCopyWithImpl(this._self, this._then);

  final _PlayableCard _self;
  final $Res Function(_PlayableCard) _then;

/// Create a copy of PlayableCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardIds = null,Object? rank = null,Object? count = null,}) {
  return _then(_PlayableCard(
cardIds: null == cardIds ? _self._cardIds : cardIds // ignore: cast_nullable_to_non_nullable
as List<int>,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Phase2PlayerInfo {

 String get playerId; String get playerName; List<int> get hand; int get penalties; bool get isMe; List<PenaltyRecord> get penaltyRecords;
/// Create a copy of Phase2PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Phase2PlayerInfoCopyWith<Phase2PlayerInfo> get copyWith => _$Phase2PlayerInfoCopyWithImpl<Phase2PlayerInfo>(this as Phase2PlayerInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase2PlayerInfo&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other.hand, hand)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&const DeepCollectionEquality().equals(other.penaltyRecords, penaltyRecords));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(hand),penalties,isMe,const DeepCollectionEquality().hash(penaltyRecords));

@override
String toString() {
  return 'Phase2PlayerInfo(playerId: $playerId, playerName: $playerName, hand: $hand, penalties: $penalties, isMe: $isMe, penaltyRecords: $penaltyRecords)';
}


}

/// @nodoc
abstract mixin class $Phase2PlayerInfoCopyWith<$Res>  {
  factory $Phase2PlayerInfoCopyWith(Phase2PlayerInfo value, $Res Function(Phase2PlayerInfo) _then) = _$Phase2PlayerInfoCopyWithImpl;
@useResult
$Res call({
 String playerId, String playerName, List<int> hand, int penalties, bool isMe, List<PenaltyRecord> penaltyRecords
});




}
/// @nodoc
class _$Phase2PlayerInfoCopyWithImpl<$Res>
    implements $Phase2PlayerInfoCopyWith<$Res> {
  _$Phase2PlayerInfoCopyWithImpl(this._self, this._then);

  final Phase2PlayerInfo _self;
  final $Res Function(Phase2PlayerInfo) _then;

/// Create a copy of Phase2PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playerId = null,Object? playerName = null,Object? hand = null,Object? penalties = null,Object? isMe = null,Object? penaltyRecords = null,}) {
  return _then(_self.copyWith(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,penaltyRecords: null == penaltyRecords ? _self.penaltyRecords : penaltyRecords // ignore: cast_nullable_to_non_nullable
as List<PenaltyRecord>,
  ));
}

}


/// Adds pattern-matching-related methods to [Phase2PlayerInfo].
extension Phase2PlayerInfoPatterns on Phase2PlayerInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Phase2PlayerInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Phase2PlayerInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Phase2PlayerInfo value)  $default,){
final _that = this;
switch (_that) {
case _Phase2PlayerInfo():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Phase2PlayerInfo value)?  $default,){
final _that = this;
switch (_that) {
case _Phase2PlayerInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  List<PenaltyRecord> penaltyRecords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Phase2PlayerInfo() when $default != null:
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.penaltyRecords);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  List<PenaltyRecord> penaltyRecords)  $default,) {final _that = this;
switch (_that) {
case _Phase2PlayerInfo():
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.penaltyRecords);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  List<PenaltyRecord> penaltyRecords)?  $default,) {final _that = this;
switch (_that) {
case _Phase2PlayerInfo() when $default != null:
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.penaltyRecords);case _:
  return null;

}
}

}

/// @nodoc


class _Phase2PlayerInfo implements Phase2PlayerInfo {
  const _Phase2PlayerInfo({required this.playerId, required this.playerName, required final  List<int> hand, required this.penalties, required this.isMe, final  List<PenaltyRecord> penaltyRecords = const <PenaltyRecord>[]}): _hand = hand,_penaltyRecords = penaltyRecords;
  

@override final  String playerId;
@override final  String playerName;
 final  List<int> _hand;
@override List<int> get hand {
  if (_hand is EqualUnmodifiableListView) return _hand;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hand);
}

@override final  int penalties;
@override final  bool isMe;
 final  List<PenaltyRecord> _penaltyRecords;
@override@JsonKey() List<PenaltyRecord> get penaltyRecords {
  if (_penaltyRecords is EqualUnmodifiableListView) return _penaltyRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_penaltyRecords);
}


/// Create a copy of Phase2PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Phase2PlayerInfoCopyWith<_Phase2PlayerInfo> get copyWith => __$Phase2PlayerInfoCopyWithImpl<_Phase2PlayerInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase2PlayerInfo&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other._hand, _hand)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&const DeepCollectionEquality().equals(other._penaltyRecords, _penaltyRecords));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(_hand),penalties,isMe,const DeepCollectionEquality().hash(_penaltyRecords));

@override
String toString() {
  return 'Phase2PlayerInfo(playerId: $playerId, playerName: $playerName, hand: $hand, penalties: $penalties, isMe: $isMe, penaltyRecords: $penaltyRecords)';
}


}

/// @nodoc
abstract mixin class _$Phase2PlayerInfoCopyWith<$Res> implements $Phase2PlayerInfoCopyWith<$Res> {
  factory _$Phase2PlayerInfoCopyWith(_Phase2PlayerInfo value, $Res Function(_Phase2PlayerInfo) _then) = __$Phase2PlayerInfoCopyWithImpl;
@override @useResult
$Res call({
 String playerId, String playerName, List<int> hand, int penalties, bool isMe, List<PenaltyRecord> penaltyRecords
});




}
/// @nodoc
class __$Phase2PlayerInfoCopyWithImpl<$Res>
    implements _$Phase2PlayerInfoCopyWith<$Res> {
  __$Phase2PlayerInfoCopyWithImpl(this._self, this._then);

  final _Phase2PlayerInfo _self;
  final $Res Function(_Phase2PlayerInfo) _then;

/// Create a copy of Phase2PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playerId = null,Object? playerName = null,Object? hand = null,Object? penalties = null,Object? isMe = null,Object? penaltyRecords = null,}) {
  return _then(_Phase2PlayerInfo(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self._hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,penaltyRecords: null == penaltyRecords ? _self._penaltyRecords : penaltyRecords // ignore: cast_nullable_to_non_nullable
as List<PenaltyRecord>,
  ));
}


}

/// @nodoc
mixin _$PenaltyRecord {

 String get fromPlayerId; String get fromPlayerName; int get amount; int get series;
/// Create a copy of PenaltyRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PenaltyRecordCopyWith<PenaltyRecord> get copyWith => _$PenaltyRecordCopyWithImpl<PenaltyRecord>(this as PenaltyRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PenaltyRecord&&(identical(other.fromPlayerId, fromPlayerId) || other.fromPlayerId == fromPlayerId)&&(identical(other.fromPlayerName, fromPlayerName) || other.fromPlayerName == fromPlayerName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.series, series) || other.series == series));
}


@override
int get hashCode => Object.hash(runtimeType,fromPlayerId,fromPlayerName,amount,series);

@override
String toString() {
  return 'PenaltyRecord(fromPlayerId: $fromPlayerId, fromPlayerName: $fromPlayerName, amount: $amount, series: $series)';
}


}

/// @nodoc
abstract mixin class $PenaltyRecordCopyWith<$Res>  {
  factory $PenaltyRecordCopyWith(PenaltyRecord value, $Res Function(PenaltyRecord) _then) = _$PenaltyRecordCopyWithImpl;
@useResult
$Res call({
 String fromPlayerId, String fromPlayerName, int amount, int series
});




}
/// @nodoc
class _$PenaltyRecordCopyWithImpl<$Res>
    implements $PenaltyRecordCopyWith<$Res> {
  _$PenaltyRecordCopyWithImpl(this._self, this._then);

  final PenaltyRecord _self;
  final $Res Function(PenaltyRecord) _then;

/// Create a copy of PenaltyRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromPlayerId = null,Object? fromPlayerName = null,Object? amount = null,Object? series = null,}) {
  return _then(_self.copyWith(
fromPlayerId: null == fromPlayerId ? _self.fromPlayerId : fromPlayerId // ignore: cast_nullable_to_non_nullable
as String,fromPlayerName: null == fromPlayerName ? _self.fromPlayerName : fromPlayerName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PenaltyRecord].
extension PenaltyRecordPatterns on PenaltyRecord {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PenaltyRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PenaltyRecord() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PenaltyRecord value)  $default,){
final _that = this;
switch (_that) {
case _PenaltyRecord():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PenaltyRecord value)?  $default,){
final _that = this;
switch (_that) {
case _PenaltyRecord() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fromPlayerId,  String fromPlayerName,  int amount,  int series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PenaltyRecord() when $default != null:
return $default(_that.fromPlayerId,_that.fromPlayerName,_that.amount,_that.series);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fromPlayerId,  String fromPlayerName,  int amount,  int series)  $default,) {final _that = this;
switch (_that) {
case _PenaltyRecord():
return $default(_that.fromPlayerId,_that.fromPlayerName,_that.amount,_that.series);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fromPlayerId,  String fromPlayerName,  int amount,  int series)?  $default,) {final _that = this;
switch (_that) {
case _PenaltyRecord() when $default != null:
return $default(_that.fromPlayerId,_that.fromPlayerName,_that.amount,_that.series);case _:
  return null;

}
}

}

/// @nodoc


class _PenaltyRecord implements PenaltyRecord {
  const _PenaltyRecord({required this.fromPlayerId, required this.fromPlayerName, required this.amount, required this.series});
  

@override final  String fromPlayerId;
@override final  String fromPlayerName;
@override final  int amount;
@override final  int series;

/// Create a copy of PenaltyRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PenaltyRecordCopyWith<_PenaltyRecord> get copyWith => __$PenaltyRecordCopyWithImpl<_PenaltyRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PenaltyRecord&&(identical(other.fromPlayerId, fromPlayerId) || other.fromPlayerId == fromPlayerId)&&(identical(other.fromPlayerName, fromPlayerName) || other.fromPlayerName == fromPlayerName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.series, series) || other.series == series));
}


@override
int get hashCode => Object.hash(runtimeType,fromPlayerId,fromPlayerName,amount,series);

@override
String toString() {
  return 'PenaltyRecord(fromPlayerId: $fromPlayerId, fromPlayerName: $fromPlayerName, amount: $amount, series: $series)';
}


}

/// @nodoc
abstract mixin class _$PenaltyRecordCopyWith<$Res> implements $PenaltyRecordCopyWith<$Res> {
  factory _$PenaltyRecordCopyWith(_PenaltyRecord value, $Res Function(_PenaltyRecord) _then) = __$PenaltyRecordCopyWithImpl;
@override @useResult
$Res call({
 String fromPlayerId, String fromPlayerName, int amount, int series
});




}
/// @nodoc
class __$PenaltyRecordCopyWithImpl<$Res>
    implements _$PenaltyRecordCopyWith<$Res> {
  __$PenaltyRecordCopyWithImpl(this._self, this._then);

  final _PenaltyRecord _self;
  final $Res Function(_PenaltyRecord) _then;

/// Create a copy of PenaltyRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromPlayerId = null,Object? fromPlayerName = null,Object? amount = null,Object? series = null,}) {
  return _then(_PenaltyRecord(
fromPlayerId: null == fromPlayerId ? _self.fromPlayerId : fromPlayerId // ignore: cast_nullable_to_non_nullable
as String,fromPlayerName: null == fromPlayerName ? _self.fromPlayerName : fromPlayerName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Phase2ViewModel {

 String get gameId; Phase2Series get currentSeries; List<int> get commonTable;// cards exposed in the middle
 List<Phase2PlayerInfo> get allPlayers; List<PlayableCard> get playableCards;// cards I can play
 bool get waitingForAction; bool get seriesInProgress;// true if series is active, false if transitioning
 List<String> get advanceVotes;// players who voted to advance
 bool get hasVotedToAdvance;// whether I have voted to advance
 bool get votingComplete;
/// Create a copy of Phase2ViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Phase2ViewModelCopyWith<Phase2ViewModel> get copyWith => _$Phase2ViewModelCopyWithImpl<Phase2ViewModel>(this as Phase2ViewModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase2ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.currentSeries, currentSeries) || other.currentSeries == currentSeries)&&const DeepCollectionEquality().equals(other.commonTable, commonTable)&&const DeepCollectionEquality().equals(other.allPlayers, allPlayers)&&const DeepCollectionEquality().equals(other.playableCards, playableCards)&&(identical(other.waitingForAction, waitingForAction) || other.waitingForAction == waitingForAction)&&(identical(other.seriesInProgress, seriesInProgress) || other.seriesInProgress == seriesInProgress)&&const DeepCollectionEquality().equals(other.advanceVotes, advanceVotes)&&(identical(other.hasVotedToAdvance, hasVotedToAdvance) || other.hasVotedToAdvance == hasVotedToAdvance)&&(identical(other.votingComplete, votingComplete) || other.votingComplete == votingComplete));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,currentSeries,const DeepCollectionEquality().hash(commonTable),const DeepCollectionEquality().hash(allPlayers),const DeepCollectionEquality().hash(playableCards),waitingForAction,seriesInProgress,const DeepCollectionEquality().hash(advanceVotes),hasVotedToAdvance,votingComplete);

@override
String toString() {
  return 'Phase2ViewModel(gameId: $gameId, currentSeries: $currentSeries, commonTable: $commonTable, allPlayers: $allPlayers, playableCards: $playableCards, waitingForAction: $waitingForAction, seriesInProgress: $seriesInProgress, advanceVotes: $advanceVotes, hasVotedToAdvance: $hasVotedToAdvance, votingComplete: $votingComplete)';
}


}

/// @nodoc
abstract mixin class $Phase2ViewModelCopyWith<$Res>  {
  factory $Phase2ViewModelCopyWith(Phase2ViewModel value, $Res Function(Phase2ViewModel) _then) = _$Phase2ViewModelCopyWithImpl;
@useResult
$Res call({
 String gameId, Phase2Series currentSeries, List<int> commonTable, List<Phase2PlayerInfo> allPlayers, List<PlayableCard> playableCards, bool waitingForAction, bool seriesInProgress, List<String> advanceVotes, bool hasVotedToAdvance, bool votingComplete
});




}
/// @nodoc
class _$Phase2ViewModelCopyWithImpl<$Res>
    implements $Phase2ViewModelCopyWith<$Res> {
  _$Phase2ViewModelCopyWithImpl(this._self, this._then);

  final Phase2ViewModel _self;
  final $Res Function(Phase2ViewModel) _then;

/// Create a copy of Phase2ViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? currentSeries = null,Object? commonTable = null,Object? allPlayers = null,Object? playableCards = null,Object? waitingForAction = null,Object? seriesInProgress = null,Object? advanceVotes = null,Object? hasVotedToAdvance = null,Object? votingComplete = null,}) {
  return _then(_self.copyWith(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,currentSeries: null == currentSeries ? _self.currentSeries : currentSeries // ignore: cast_nullable_to_non_nullable
as Phase2Series,commonTable: null == commonTable ? _self.commonTable : commonTable // ignore: cast_nullable_to_non_nullable
as List<int>,allPlayers: null == allPlayers ? _self.allPlayers : allPlayers // ignore: cast_nullable_to_non_nullable
as List<Phase2PlayerInfo>,playableCards: null == playableCards ? _self.playableCards : playableCards // ignore: cast_nullable_to_non_nullable
as List<PlayableCard>,waitingForAction: null == waitingForAction ? _self.waitingForAction : waitingForAction // ignore: cast_nullable_to_non_nullable
as bool,seriesInProgress: null == seriesInProgress ? _self.seriesInProgress : seriesInProgress // ignore: cast_nullable_to_non_nullable
as bool,advanceVotes: null == advanceVotes ? _self.advanceVotes : advanceVotes // ignore: cast_nullable_to_non_nullable
as List<String>,hasVotedToAdvance: null == hasVotedToAdvance ? _self.hasVotedToAdvance : hasVotedToAdvance // ignore: cast_nullable_to_non_nullable
as bool,votingComplete: null == votingComplete ? _self.votingComplete : votingComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Phase2ViewModel].
extension Phase2ViewModelPatterns on Phase2ViewModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Phase2ViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Phase2ViewModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Phase2ViewModel value)  $default,){
final _that = this;
switch (_that) {
case _Phase2ViewModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Phase2ViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _Phase2ViewModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String gameId,  Phase2Series currentSeries,  List<int> commonTable,  List<Phase2PlayerInfo> allPlayers,  List<PlayableCard> playableCards,  bool waitingForAction,  bool seriesInProgress,  List<String> advanceVotes,  bool hasVotedToAdvance,  bool votingComplete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Phase2ViewModel() when $default != null:
return $default(_that.gameId,_that.currentSeries,_that.commonTable,_that.allPlayers,_that.playableCards,_that.waitingForAction,_that.seriesInProgress,_that.advanceVotes,_that.hasVotedToAdvance,_that.votingComplete);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String gameId,  Phase2Series currentSeries,  List<int> commonTable,  List<Phase2PlayerInfo> allPlayers,  List<PlayableCard> playableCards,  bool waitingForAction,  bool seriesInProgress,  List<String> advanceVotes,  bool hasVotedToAdvance,  bool votingComplete)  $default,) {final _that = this;
switch (_that) {
case _Phase2ViewModel():
return $default(_that.gameId,_that.currentSeries,_that.commonTable,_that.allPlayers,_that.playableCards,_that.waitingForAction,_that.seriesInProgress,_that.advanceVotes,_that.hasVotedToAdvance,_that.votingComplete);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String gameId,  Phase2Series currentSeries,  List<int> commonTable,  List<Phase2PlayerInfo> allPlayers,  List<PlayableCard> playableCards,  bool waitingForAction,  bool seriesInProgress,  List<String> advanceVotes,  bool hasVotedToAdvance,  bool votingComplete)?  $default,) {final _that = this;
switch (_that) {
case _Phase2ViewModel() when $default != null:
return $default(_that.gameId,_that.currentSeries,_that.commonTable,_that.allPlayers,_that.playableCards,_that.waitingForAction,_that.seriesInProgress,_that.advanceVotes,_that.hasVotedToAdvance,_that.votingComplete);case _:
  return null;

}
}

}

/// @nodoc


class _Phase2ViewModel implements Phase2ViewModel {
  const _Phase2ViewModel({required this.gameId, required this.currentSeries, required final  List<int> commonTable, required final  List<Phase2PlayerInfo> allPlayers, required final  List<PlayableCard> playableCards, required this.waitingForAction, required this.seriesInProgress, required final  List<String> advanceVotes, required this.hasVotedToAdvance, required this.votingComplete}): _commonTable = commonTable,_allPlayers = allPlayers,_playableCards = playableCards,_advanceVotes = advanceVotes;
  

@override final  String gameId;
@override final  Phase2Series currentSeries;
 final  List<int> _commonTable;
@override List<int> get commonTable {
  if (_commonTable is EqualUnmodifiableListView) return _commonTable;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonTable);
}

// cards exposed in the middle
 final  List<Phase2PlayerInfo> _allPlayers;
// cards exposed in the middle
@override List<Phase2PlayerInfo> get allPlayers {
  if (_allPlayers is EqualUnmodifiableListView) return _allPlayers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allPlayers);
}

 final  List<PlayableCard> _playableCards;
@override List<PlayableCard> get playableCards {
  if (_playableCards is EqualUnmodifiableListView) return _playableCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playableCards);
}

// cards I can play
@override final  bool waitingForAction;
@override final  bool seriesInProgress;
// true if series is active, false if transitioning
 final  List<String> _advanceVotes;
// true if series is active, false if transitioning
@override List<String> get advanceVotes {
  if (_advanceVotes is EqualUnmodifiableListView) return _advanceVotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advanceVotes);
}

// players who voted to advance
@override final  bool hasVotedToAdvance;
// whether I have voted to advance
@override final  bool votingComplete;

/// Create a copy of Phase2ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Phase2ViewModelCopyWith<_Phase2ViewModel> get copyWith => __$Phase2ViewModelCopyWithImpl<_Phase2ViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase2ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.currentSeries, currentSeries) || other.currentSeries == currentSeries)&&const DeepCollectionEquality().equals(other._commonTable, _commonTable)&&const DeepCollectionEquality().equals(other._allPlayers, _allPlayers)&&const DeepCollectionEquality().equals(other._playableCards, _playableCards)&&(identical(other.waitingForAction, waitingForAction) || other.waitingForAction == waitingForAction)&&(identical(other.seriesInProgress, seriesInProgress) || other.seriesInProgress == seriesInProgress)&&const DeepCollectionEquality().equals(other._advanceVotes, _advanceVotes)&&(identical(other.hasVotedToAdvance, hasVotedToAdvance) || other.hasVotedToAdvance == hasVotedToAdvance)&&(identical(other.votingComplete, votingComplete) || other.votingComplete == votingComplete));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,currentSeries,const DeepCollectionEquality().hash(_commonTable),const DeepCollectionEquality().hash(_allPlayers),const DeepCollectionEquality().hash(_playableCards),waitingForAction,seriesInProgress,const DeepCollectionEquality().hash(_advanceVotes),hasVotedToAdvance,votingComplete);

@override
String toString() {
  return 'Phase2ViewModel(gameId: $gameId, currentSeries: $currentSeries, commonTable: $commonTable, allPlayers: $allPlayers, playableCards: $playableCards, waitingForAction: $waitingForAction, seriesInProgress: $seriesInProgress, advanceVotes: $advanceVotes, hasVotedToAdvance: $hasVotedToAdvance, votingComplete: $votingComplete)';
}


}

/// @nodoc
abstract mixin class _$Phase2ViewModelCopyWith<$Res> implements $Phase2ViewModelCopyWith<$Res> {
  factory _$Phase2ViewModelCopyWith(_Phase2ViewModel value, $Res Function(_Phase2ViewModel) _then) = __$Phase2ViewModelCopyWithImpl;
@override @useResult
$Res call({
 String gameId, Phase2Series currentSeries, List<int> commonTable, List<Phase2PlayerInfo> allPlayers, List<PlayableCard> playableCards, bool waitingForAction, bool seriesInProgress, List<String> advanceVotes, bool hasVotedToAdvance, bool votingComplete
});




}
/// @nodoc
class __$Phase2ViewModelCopyWithImpl<$Res>
    implements _$Phase2ViewModelCopyWith<$Res> {
  __$Phase2ViewModelCopyWithImpl(this._self, this._then);

  final _Phase2ViewModel _self;
  final $Res Function(_Phase2ViewModel) _then;

/// Create a copy of Phase2ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? currentSeries = null,Object? commonTable = null,Object? allPlayers = null,Object? playableCards = null,Object? waitingForAction = null,Object? seriesInProgress = null,Object? advanceVotes = null,Object? hasVotedToAdvance = null,Object? votingComplete = null,}) {
  return _then(_Phase2ViewModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,currentSeries: null == currentSeries ? _self.currentSeries : currentSeries // ignore: cast_nullable_to_non_nullable
as Phase2Series,commonTable: null == commonTable ? _self._commonTable : commonTable // ignore: cast_nullable_to_non_nullable
as List<int>,allPlayers: null == allPlayers ? _self._allPlayers : allPlayers // ignore: cast_nullable_to_non_nullable
as List<Phase2PlayerInfo>,playableCards: null == playableCards ? _self._playableCards : playableCards // ignore: cast_nullable_to_non_nullable
as List<PlayableCard>,waitingForAction: null == waitingForAction ? _self.waitingForAction : waitingForAction // ignore: cast_nullable_to_non_nullable
as bool,seriesInProgress: null == seriesInProgress ? _self.seriesInProgress : seriesInProgress // ignore: cast_nullable_to_non_nullable
as bool,advanceVotes: null == advanceVotes ? _self._advanceVotes : advanceVotes // ignore: cast_nullable_to_non_nullable
as List<String>,hasVotedToAdvance: null == hasVotedToAdvance ? _self.hasVotedToAdvance : hasVotedToAdvance // ignore: cast_nullable_to_non_nullable
as bool,votingComplete: null == votingComplete ? _self.votingComplete : votingComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Phase2State {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase2State);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State()';
}


}

/// @nodoc
class $Phase2StateCopyWith<$Res>  {
$Phase2StateCopyWith(Phase2State _, $Res Function(Phase2State) __);
}


/// Adds pattern-matching-related methods to [Phase2State].
extension Phase2StatePatterns on Phase2State {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _ViewModel value)?  viewModel,TResult Function( _WaitingForNextPlayer value)?  waitingForNextPlayer,TResult Function( _SeriesComplete value)?  seriesComplete,TResult Function( _Phase2Complete value)?  phase2Complete,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer(_that);case _SeriesComplete() when seriesComplete != null:
return seriesComplete(_that);case _Phase2Complete() when phase2Complete != null:
return phase2Complete(_that);case _Error() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _ViewModel value)  viewModel,required TResult Function( _WaitingForNextPlayer value)  waitingForNextPlayer,required TResult Function( _SeriesComplete value)  seriesComplete,required TResult Function( _Phase2Complete value)  phase2Complete,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _ViewModel():
return viewModel(_that);case _WaitingForNextPlayer():
return waitingForNextPlayer(_that);case _SeriesComplete():
return seriesComplete(_that);case _Phase2Complete():
return phase2Complete(_that);case _Error():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _ViewModel value)?  viewModel,TResult? Function( _WaitingForNextPlayer value)?  waitingForNextPlayer,TResult? Function( _SeriesComplete value)?  seriesComplete,TResult? Function( _Phase2Complete value)?  phase2Complete,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer(_that);case _SeriesComplete() when seriesComplete != null:
return seriesComplete(_that);case _Phase2Complete() when phase2Complete != null:
return phase2Complete(_that);case _Error() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Phase2ViewModel vm)?  viewModel,TResult Function()?  waitingForNextPlayer,TResult Function()?  seriesComplete,TResult Function()?  phase2Complete,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer();case _SeriesComplete() when seriesComplete != null:
return seriesComplete();case _Phase2Complete() when phase2Complete != null:
return phase2Complete();case _Error() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Phase2ViewModel vm)  viewModel,required TResult Function()  waitingForNextPlayer,required TResult Function()  seriesComplete,required TResult Function()  phase2Complete,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _ViewModel():
return viewModel(_that.vm);case _WaitingForNextPlayer():
return waitingForNextPlayer();case _SeriesComplete():
return seriesComplete();case _Phase2Complete():
return phase2Complete();case _Error():
return error(_that.message);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Phase2ViewModel vm)?  viewModel,TResult? Function()?  waitingForNextPlayer,TResult? Function()?  seriesComplete,TResult? Function()?  phase2Complete,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer();case _SeriesComplete() when seriesComplete != null:
return seriesComplete();case _Phase2Complete() when phase2Complete != null:
return phase2Complete();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements Phase2State {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State.initial()';
}


}




/// @nodoc


class _Loading implements Phase2State {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State.loading()';
}


}




/// @nodoc


class _ViewModel implements Phase2State {
  const _ViewModel(this.vm);
  

 final  Phase2ViewModel vm;

/// Create a copy of Phase2State
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewModelCopyWith<_ViewModel> get copyWith => __$ViewModelCopyWithImpl<_ViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ViewModel&&(identical(other.vm, vm) || other.vm == vm));
}


@override
int get hashCode => Object.hash(runtimeType,vm);

@override
String toString() {
  return 'Phase2State.viewModel(vm: $vm)';
}


}

/// @nodoc
abstract mixin class _$ViewModelCopyWith<$Res> implements $Phase2StateCopyWith<$Res> {
  factory _$ViewModelCopyWith(_ViewModel value, $Res Function(_ViewModel) _then) = __$ViewModelCopyWithImpl;
@useResult
$Res call({
 Phase2ViewModel vm
});


$Phase2ViewModelCopyWith<$Res> get vm;

}
/// @nodoc
class __$ViewModelCopyWithImpl<$Res>
    implements _$ViewModelCopyWith<$Res> {
  __$ViewModelCopyWithImpl(this._self, this._then);

  final _ViewModel _self;
  final $Res Function(_ViewModel) _then;

/// Create a copy of Phase2State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? vm = null,}) {
  return _then(_ViewModel(
null == vm ? _self.vm : vm // ignore: cast_nullable_to_non_nullable
as Phase2ViewModel,
  ));
}

/// Create a copy of Phase2State
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$Phase2ViewModelCopyWith<$Res> get vm {
  
  return $Phase2ViewModelCopyWith<$Res>(_self.vm, (value) {
    return _then(_self.copyWith(vm: value));
  });
}
}

/// @nodoc


class _WaitingForNextPlayer implements Phase2State {
  const _WaitingForNextPlayer();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaitingForNextPlayer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State.waitingForNextPlayer()';
}


}




/// @nodoc


class _SeriesComplete implements Phase2State {
  const _SeriesComplete();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeriesComplete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State.seriesComplete()';
}


}




/// @nodoc


class _Phase2Complete implements Phase2State {
  const _Phase2Complete();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase2Complete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase2State.phase2Complete()';
}


}




/// @nodoc


class _Error implements Phase2State {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of Phase2State
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'Phase2State.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $Phase2StateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of Phase2State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
