// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Player {

 String get id; String get name; List<int> get hand;// card ids
 DateTime get joinedAt; int get penalties;// penalty count
 List<PenaltyRecord> get penaltyRecords;
/// Create a copy of Player
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerCopyWith<Player> get copyWith => _$PlayerCopyWithImpl<Player>(this as Player, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Player&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.hand, hand)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&const DeepCollectionEquality().equals(other.penaltyRecords, penaltyRecords));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(hand),joinedAt,penalties,const DeepCollectionEquality().hash(penaltyRecords));

@override
String toString() {
  return 'Player(id: $id, name: $name, hand: $hand, joinedAt: $joinedAt, penalties: $penalties, penaltyRecords: $penaltyRecords)';
}


}

/// @nodoc
abstract mixin class $PlayerCopyWith<$Res>  {
  factory $PlayerCopyWith(Player value, $Res Function(Player) _then) = _$PlayerCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<int> hand, DateTime joinedAt, int penalties, List<PenaltyRecord> penaltyRecords
});




}
/// @nodoc
class _$PlayerCopyWithImpl<$Res>
    implements $PlayerCopyWith<$Res> {
  _$PlayerCopyWithImpl(this._self, this._then);

  final Player _self;
  final $Res Function(Player) _then;

/// Create a copy of Player
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? hand = null,Object? joinedAt = null,Object? penalties = null,Object? penaltyRecords = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,penaltyRecords: null == penaltyRecords ? _self.penaltyRecords : penaltyRecords // ignore: cast_nullable_to_non_nullable
as List<PenaltyRecord>,
  ));
}

}


/// Adds pattern-matching-related methods to [Player].
extension PlayerPatterns on Player {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Player value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Player() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Player value)  $default,){
final _that = this;
switch (_that) {
case _Player():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Player value)?  $default,){
final _that = this;
switch (_that) {
case _Player() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<int> hand,  DateTime joinedAt,  int penalties,  List<PenaltyRecord> penaltyRecords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Player() when $default != null:
return $default(_that.id,_that.name,_that.hand,_that.joinedAt,_that.penalties,_that.penaltyRecords);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<int> hand,  DateTime joinedAt,  int penalties,  List<PenaltyRecord> penaltyRecords)  $default,) {final _that = this;
switch (_that) {
case _Player():
return $default(_that.id,_that.name,_that.hand,_that.joinedAt,_that.penalties,_that.penaltyRecords);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<int> hand,  DateTime joinedAt,  int penalties,  List<PenaltyRecord> penaltyRecords)?  $default,) {final _that = this;
switch (_that) {
case _Player() when $default != null:
return $default(_that.id,_that.name,_that.hand,_that.joinedAt,_that.penalties,_that.penaltyRecords);case _:
  return null;

}
}

}

/// @nodoc


class _Player extends Player {
  const _Player({required this.id, required this.name, final  List<int> hand = const <int>[], required this.joinedAt, this.penalties = 0, final  List<PenaltyRecord> penaltyRecords = const <PenaltyRecord>[]}): _hand = hand,_penaltyRecords = penaltyRecords,super._();
  

@override final  String id;
@override final  String name;
 final  List<int> _hand;
@override@JsonKey() List<int> get hand {
  if (_hand is EqualUnmodifiableListView) return _hand;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hand);
}

// card ids
@override final  DateTime joinedAt;
@override@JsonKey() final  int penalties;
// penalty count
 final  List<PenaltyRecord> _penaltyRecords;
// penalty count
@override@JsonKey() List<PenaltyRecord> get penaltyRecords {
  if (_penaltyRecords is EqualUnmodifiableListView) return _penaltyRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_penaltyRecords);
}


/// Create a copy of Player
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerCopyWith<_Player> get copyWith => __$PlayerCopyWithImpl<_Player>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Player&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._hand, _hand)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&const DeepCollectionEquality().equals(other._penaltyRecords, _penaltyRecords));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_hand),joinedAt,penalties,const DeepCollectionEquality().hash(_penaltyRecords));

@override
String toString() {
  return 'Player(id: $id, name: $name, hand: $hand, joinedAt: $joinedAt, penalties: $penalties, penaltyRecords: $penaltyRecords)';
}


}

/// @nodoc
abstract mixin class _$PlayerCopyWith<$Res> implements $PlayerCopyWith<$Res> {
  factory _$PlayerCopyWith(_Player value, $Res Function(_Player) _then) = __$PlayerCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<int> hand, DateTime joinedAt, int penalties, List<PenaltyRecord> penaltyRecords
});




}
/// @nodoc
class __$PlayerCopyWithImpl<$Res>
    implements _$PlayerCopyWith<$Res> {
  __$PlayerCopyWithImpl(this._self, this._then);

  final _Player _self;
  final $Res Function(_Player) _then;

/// Create a copy of Player
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? hand = null,Object? joinedAt = null,Object? penalties = null,Object? penaltyRecords = null,}) {
  return _then(_Player(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self._hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,penaltyRecords: null == penaltyRecords ? _self._penaltyRecords : penaltyRecords // ignore: cast_nullable_to_non_nullable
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

// dart format on
