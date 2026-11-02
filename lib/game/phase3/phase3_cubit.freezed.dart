// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phase3_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Phase3PlayerInfo {

 String get playerId; String get playerName; List<int> get hand; int get penalties; bool get isMe; int get boatStep;
/// Create a copy of Phase3PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Phase3PlayerInfoCopyWith<Phase3PlayerInfo> get copyWith => _$Phase3PlayerInfoCopyWithImpl<Phase3PlayerInfo>(this as Phase3PlayerInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase3PlayerInfo&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other.hand, hand)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&(identical(other.boatStep, boatStep) || other.boatStep == boatStep));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(hand),penalties,isMe,boatStep);

@override
String toString() {
  return 'Phase3PlayerInfo(playerId: $playerId, playerName: $playerName, hand: $hand, penalties: $penalties, isMe: $isMe, boatStep: $boatStep)';
}


}

/// @nodoc
abstract mixin class $Phase3PlayerInfoCopyWith<$Res>  {
  factory $Phase3PlayerInfoCopyWith(Phase3PlayerInfo value, $Res Function(Phase3PlayerInfo) _then) = _$Phase3PlayerInfoCopyWithImpl;
@useResult
$Res call({
 String playerId, String playerName, List<int> hand, int penalties, bool isMe, int boatStep
});




}
/// @nodoc
class _$Phase3PlayerInfoCopyWithImpl<$Res>
    implements $Phase3PlayerInfoCopyWith<$Res> {
  _$Phase3PlayerInfoCopyWithImpl(this._self, this._then);

  final Phase3PlayerInfo _self;
  final $Res Function(Phase3PlayerInfo) _then;

/// Create a copy of Phase3PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playerId = null,Object? playerName = null,Object? hand = null,Object? penalties = null,Object? isMe = null,Object? boatStep = null,}) {
  return _then(_self.copyWith(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self.hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,boatStep: null == boatStep ? _self.boatStep : boatStep // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Phase3PlayerInfo].
extension Phase3PlayerInfoPatterns on Phase3PlayerInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Phase3PlayerInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Phase3PlayerInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Phase3PlayerInfo value)  $default,){
final _that = this;
switch (_that) {
case _Phase3PlayerInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Phase3PlayerInfo value)?  $default,){
final _that = this;
switch (_that) {
case _Phase3PlayerInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  int boatStep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Phase3PlayerInfo() when $default != null:
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.boatStep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  int boatStep)  $default,) {final _that = this;
switch (_that) {
case _Phase3PlayerInfo():
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.boatStep);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String playerId,  String playerName,  List<int> hand,  int penalties,  bool isMe,  int boatStep)?  $default,) {final _that = this;
switch (_that) {
case _Phase3PlayerInfo() when $default != null:
return $default(_that.playerId,_that.playerName,_that.hand,_that.penalties,_that.isMe,_that.boatStep);case _:
  return null;

}
}

}

/// @nodoc


class _Phase3PlayerInfo implements Phase3PlayerInfo {
  const _Phase3PlayerInfo({required this.playerId, required this.playerName, required final  List<int> hand, required this.penalties, required this.isMe, required this.boatStep}): _hand = hand;
  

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
@override final  int boatStep;

/// Create a copy of Phase3PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Phase3PlayerInfoCopyWith<_Phase3PlayerInfo> get copyWith => __$Phase3PlayerInfoCopyWithImpl<_Phase3PlayerInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase3PlayerInfo&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other._hand, _hand)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&(identical(other.boatStep, boatStep) || other.boatStep == boatStep));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(_hand),penalties,isMe,boatStep);

@override
String toString() {
  return 'Phase3PlayerInfo(playerId: $playerId, playerName: $playerName, hand: $hand, penalties: $penalties, isMe: $isMe, boatStep: $boatStep)';
}


}

/// @nodoc
abstract mixin class _$Phase3PlayerInfoCopyWith<$Res> implements $Phase3PlayerInfoCopyWith<$Res> {
  factory _$Phase3PlayerInfoCopyWith(_Phase3PlayerInfo value, $Res Function(_Phase3PlayerInfo) _then) = __$Phase3PlayerInfoCopyWithImpl;
@override @useResult
$Res call({
 String playerId, String playerName, List<int> hand, int penalties, bool isMe, int boatStep
});




}
/// @nodoc
class __$Phase3PlayerInfoCopyWithImpl<$Res>
    implements _$Phase3PlayerInfoCopyWith<$Res> {
  __$Phase3PlayerInfoCopyWithImpl(this._self, this._then);

  final _Phase3PlayerInfo _self;
  final $Res Function(_Phase3PlayerInfo) _then;

/// Create a copy of Phase3PlayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playerId = null,Object? playerName = null,Object? hand = null,Object? penalties = null,Object? isMe = null,Object? boatStep = null,}) {
  return _then(_Phase3PlayerInfo(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,hand: null == hand ? _self._hand : hand // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,boatStep: null == boatStep ? _self.boatStep : boatStep // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BoatState {

 List<int> get stepCards;// 5 cards: steps 1-4 face up, step 5 face down
 List<String> get boatPlayers;// Player IDs currently in boat
 bool get waveActive;// True if wave is in progress
 int? get currentFlipCard;// Current revealed card (null if no flip active)
 int? get currentFlipStep;// Which step (1-5) the current flip is for
 bool get step5Dedicated;// True if next flip is Step 5 only
 Map<String, int> get revealedCards;// stepNumber -> most recent revealed card ID
 Map<String, bool> get phase3Votes;// Player votes: playerId -> isHigher
 bool get phase3VotingComplete;
/// Create a copy of BoatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoatStateCopyWith<BoatState> get copyWith => _$BoatStateCopyWithImpl<BoatState>(this as BoatState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoatState&&const DeepCollectionEquality().equals(other.stepCards, stepCards)&&const DeepCollectionEquality().equals(other.boatPlayers, boatPlayers)&&(identical(other.waveActive, waveActive) || other.waveActive == waveActive)&&(identical(other.currentFlipCard, currentFlipCard) || other.currentFlipCard == currentFlipCard)&&(identical(other.currentFlipStep, currentFlipStep) || other.currentFlipStep == currentFlipStep)&&(identical(other.step5Dedicated, step5Dedicated) || other.step5Dedicated == step5Dedicated)&&const DeepCollectionEquality().equals(other.revealedCards, revealedCards)&&const DeepCollectionEquality().equals(other.phase3Votes, phase3Votes)&&(identical(other.phase3VotingComplete, phase3VotingComplete) || other.phase3VotingComplete == phase3VotingComplete));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(stepCards),const DeepCollectionEquality().hash(boatPlayers),waveActive,currentFlipCard,currentFlipStep,step5Dedicated,const DeepCollectionEquality().hash(revealedCards),const DeepCollectionEquality().hash(phase3Votes),phase3VotingComplete);

@override
String toString() {
  return 'BoatState(stepCards: $stepCards, boatPlayers: $boatPlayers, waveActive: $waveActive, currentFlipCard: $currentFlipCard, currentFlipStep: $currentFlipStep, step5Dedicated: $step5Dedicated, revealedCards: $revealedCards, phase3Votes: $phase3Votes, phase3VotingComplete: $phase3VotingComplete)';
}


}

/// @nodoc
abstract mixin class $BoatStateCopyWith<$Res>  {
  factory $BoatStateCopyWith(BoatState value, $Res Function(BoatState) _then) = _$BoatStateCopyWithImpl;
@useResult
$Res call({
 List<int> stepCards, List<String> boatPlayers, bool waveActive, int? currentFlipCard, int? currentFlipStep, bool step5Dedicated, Map<String, int> revealedCards, Map<String, bool> phase3Votes, bool phase3VotingComplete
});




}
/// @nodoc
class _$BoatStateCopyWithImpl<$Res>
    implements $BoatStateCopyWith<$Res> {
  _$BoatStateCopyWithImpl(this._self, this._then);

  final BoatState _self;
  final $Res Function(BoatState) _then;

/// Create a copy of BoatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepCards = null,Object? boatPlayers = null,Object? waveActive = null,Object? currentFlipCard = freezed,Object? currentFlipStep = freezed,Object? step5Dedicated = null,Object? revealedCards = null,Object? phase3Votes = null,Object? phase3VotingComplete = null,}) {
  return _then(_self.copyWith(
stepCards: null == stepCards ? _self.stepCards : stepCards // ignore: cast_nullable_to_non_nullable
as List<int>,boatPlayers: null == boatPlayers ? _self.boatPlayers : boatPlayers // ignore: cast_nullable_to_non_nullable
as List<String>,waveActive: null == waveActive ? _self.waveActive : waveActive // ignore: cast_nullable_to_non_nullable
as bool,currentFlipCard: freezed == currentFlipCard ? _self.currentFlipCard : currentFlipCard // ignore: cast_nullable_to_non_nullable
as int?,currentFlipStep: freezed == currentFlipStep ? _self.currentFlipStep : currentFlipStep // ignore: cast_nullable_to_non_nullable
as int?,step5Dedicated: null == step5Dedicated ? _self.step5Dedicated : step5Dedicated // ignore: cast_nullable_to_non_nullable
as bool,revealedCards: null == revealedCards ? _self.revealedCards : revealedCards // ignore: cast_nullable_to_non_nullable
as Map<String, int>,phase3Votes: null == phase3Votes ? _self.phase3Votes : phase3Votes // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,phase3VotingComplete: null == phase3VotingComplete ? _self.phase3VotingComplete : phase3VotingComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BoatState].
extension BoatStatePatterns on BoatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BoatState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BoatState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BoatState value)  $default,){
final _that = this;
switch (_that) {
case _BoatState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BoatState value)?  $default,){
final _that = this;
switch (_that) {
case _BoatState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> stepCards,  List<String> boatPlayers,  bool waveActive,  int? currentFlipCard,  int? currentFlipStep,  bool step5Dedicated,  Map<String, int> revealedCards,  Map<String, bool> phase3Votes,  bool phase3VotingComplete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BoatState() when $default != null:
return $default(_that.stepCards,_that.boatPlayers,_that.waveActive,_that.currentFlipCard,_that.currentFlipStep,_that.step5Dedicated,_that.revealedCards,_that.phase3Votes,_that.phase3VotingComplete);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> stepCards,  List<String> boatPlayers,  bool waveActive,  int? currentFlipCard,  int? currentFlipStep,  bool step5Dedicated,  Map<String, int> revealedCards,  Map<String, bool> phase3Votes,  bool phase3VotingComplete)  $default,) {final _that = this;
switch (_that) {
case _BoatState():
return $default(_that.stepCards,_that.boatPlayers,_that.waveActive,_that.currentFlipCard,_that.currentFlipStep,_that.step5Dedicated,_that.revealedCards,_that.phase3Votes,_that.phase3VotingComplete);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> stepCards,  List<String> boatPlayers,  bool waveActive,  int? currentFlipCard,  int? currentFlipStep,  bool step5Dedicated,  Map<String, int> revealedCards,  Map<String, bool> phase3Votes,  bool phase3VotingComplete)?  $default,) {final _that = this;
switch (_that) {
case _BoatState() when $default != null:
return $default(_that.stepCards,_that.boatPlayers,_that.waveActive,_that.currentFlipCard,_that.currentFlipStep,_that.step5Dedicated,_that.revealedCards,_that.phase3Votes,_that.phase3VotingComplete);case _:
  return null;

}
}

}

/// @nodoc


class _BoatState implements BoatState {
  const _BoatState({required final  List<int> stepCards, required final  List<String> boatPlayers, required this.waveActive, required this.currentFlipCard, required this.currentFlipStep, required this.step5Dedicated, required final  Map<String, int> revealedCards, required final  Map<String, bool> phase3Votes, required this.phase3VotingComplete}): _stepCards = stepCards,_boatPlayers = boatPlayers,_revealedCards = revealedCards,_phase3Votes = phase3Votes;
  

 final  List<int> _stepCards;
@override List<int> get stepCards {
  if (_stepCards is EqualUnmodifiableListView) return _stepCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stepCards);
}

// 5 cards: steps 1-4 face up, step 5 face down
 final  List<String> _boatPlayers;
// 5 cards: steps 1-4 face up, step 5 face down
@override List<String> get boatPlayers {
  if (_boatPlayers is EqualUnmodifiableListView) return _boatPlayers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_boatPlayers);
}

// Player IDs currently in boat
@override final  bool waveActive;
// True if wave is in progress
@override final  int? currentFlipCard;
// Current revealed card (null if no flip active)
@override final  int? currentFlipStep;
// Which step (1-5) the current flip is for
@override final  bool step5Dedicated;
// True if next flip is Step 5 only
 final  Map<String, int> _revealedCards;
// True if next flip is Step 5 only
@override Map<String, int> get revealedCards {
  if (_revealedCards is EqualUnmodifiableMapView) return _revealedCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_revealedCards);
}

// stepNumber -> most recent revealed card ID
 final  Map<String, bool> _phase3Votes;
// stepNumber -> most recent revealed card ID
@override Map<String, bool> get phase3Votes {
  if (_phase3Votes is EqualUnmodifiableMapView) return _phase3Votes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_phase3Votes);
}

// Player votes: playerId -> isHigher
@override final  bool phase3VotingComplete;

/// Create a copy of BoatState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoatStateCopyWith<_BoatState> get copyWith => __$BoatStateCopyWithImpl<_BoatState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BoatState&&const DeepCollectionEquality().equals(other._stepCards, _stepCards)&&const DeepCollectionEquality().equals(other._boatPlayers, _boatPlayers)&&(identical(other.waveActive, waveActive) || other.waveActive == waveActive)&&(identical(other.currentFlipCard, currentFlipCard) || other.currentFlipCard == currentFlipCard)&&(identical(other.currentFlipStep, currentFlipStep) || other.currentFlipStep == currentFlipStep)&&(identical(other.step5Dedicated, step5Dedicated) || other.step5Dedicated == step5Dedicated)&&const DeepCollectionEquality().equals(other._revealedCards, _revealedCards)&&const DeepCollectionEquality().equals(other._phase3Votes, _phase3Votes)&&(identical(other.phase3VotingComplete, phase3VotingComplete) || other.phase3VotingComplete == phase3VotingComplete));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_stepCards),const DeepCollectionEquality().hash(_boatPlayers),waveActive,currentFlipCard,currentFlipStep,step5Dedicated,const DeepCollectionEquality().hash(_revealedCards),const DeepCollectionEquality().hash(_phase3Votes),phase3VotingComplete);

@override
String toString() {
  return 'BoatState(stepCards: $stepCards, boatPlayers: $boatPlayers, waveActive: $waveActive, currentFlipCard: $currentFlipCard, currentFlipStep: $currentFlipStep, step5Dedicated: $step5Dedicated, revealedCards: $revealedCards, phase3Votes: $phase3Votes, phase3VotingComplete: $phase3VotingComplete)';
}


}

/// @nodoc
abstract mixin class _$BoatStateCopyWith<$Res> implements $BoatStateCopyWith<$Res> {
  factory _$BoatStateCopyWith(_BoatState value, $Res Function(_BoatState) _then) = __$BoatStateCopyWithImpl;
@override @useResult
$Res call({
 List<int> stepCards, List<String> boatPlayers, bool waveActive, int? currentFlipCard, int? currentFlipStep, bool step5Dedicated, Map<String, int> revealedCards, Map<String, bool> phase3Votes, bool phase3VotingComplete
});




}
/// @nodoc
class __$BoatStateCopyWithImpl<$Res>
    implements _$BoatStateCopyWith<$Res> {
  __$BoatStateCopyWithImpl(this._self, this._then);

  final _BoatState _self;
  final $Res Function(_BoatState) _then;

/// Create a copy of BoatState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepCards = null,Object? boatPlayers = null,Object? waveActive = null,Object? currentFlipCard = freezed,Object? currentFlipStep = freezed,Object? step5Dedicated = null,Object? revealedCards = null,Object? phase3Votes = null,Object? phase3VotingComplete = null,}) {
  return _then(_BoatState(
stepCards: null == stepCards ? _self._stepCards : stepCards // ignore: cast_nullable_to_non_nullable
as List<int>,boatPlayers: null == boatPlayers ? _self._boatPlayers : boatPlayers // ignore: cast_nullable_to_non_nullable
as List<String>,waveActive: null == waveActive ? _self.waveActive : waveActive // ignore: cast_nullable_to_non_nullable
as bool,currentFlipCard: freezed == currentFlipCard ? _self.currentFlipCard : currentFlipCard // ignore: cast_nullable_to_non_nullable
as int?,currentFlipStep: freezed == currentFlipStep ? _self.currentFlipStep : currentFlipStep // ignore: cast_nullable_to_non_nullable
as int?,step5Dedicated: null == step5Dedicated ? _self.step5Dedicated : step5Dedicated // ignore: cast_nullable_to_non_nullable
as bool,revealedCards: null == revealedCards ? _self._revealedCards : revealedCards // ignore: cast_nullable_to_non_nullable
as Map<String, int>,phase3Votes: null == phase3Votes ? _self._phase3Votes : phase3Votes // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,phase3VotingComplete: null == phase3VotingComplete ? _self.phase3VotingComplete : phase3VotingComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Phase3ViewModel {

 String get gameId; List<Phase3PlayerInfo> get allPlayers; BoatState get boatState; bool get waitingForAction; String? get statusMessage; bool get canMakeChoice;// True if player can make higher/lower choice
 int? get myCurrentStep;// My current step (null if not in boat)
 bool get hasVoted;
/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Phase3ViewModelCopyWith<Phase3ViewModel> get copyWith => _$Phase3ViewModelCopyWithImpl<Phase3ViewModel>(this as Phase3ViewModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase3ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&const DeepCollectionEquality().equals(other.allPlayers, allPlayers)&&(identical(other.boatState, boatState) || other.boatState == boatState)&&(identical(other.waitingForAction, waitingForAction) || other.waitingForAction == waitingForAction)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage)&&(identical(other.canMakeChoice, canMakeChoice) || other.canMakeChoice == canMakeChoice)&&(identical(other.myCurrentStep, myCurrentStep) || other.myCurrentStep == myCurrentStep)&&(identical(other.hasVoted, hasVoted) || other.hasVoted == hasVoted));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,const DeepCollectionEquality().hash(allPlayers),boatState,waitingForAction,statusMessage,canMakeChoice,myCurrentStep,hasVoted);

@override
String toString() {
  return 'Phase3ViewModel(gameId: $gameId, allPlayers: $allPlayers, boatState: $boatState, waitingForAction: $waitingForAction, statusMessage: $statusMessage, canMakeChoice: $canMakeChoice, myCurrentStep: $myCurrentStep, hasVoted: $hasVoted)';
}


}

/// @nodoc
abstract mixin class $Phase3ViewModelCopyWith<$Res>  {
  factory $Phase3ViewModelCopyWith(Phase3ViewModel value, $Res Function(Phase3ViewModel) _then) = _$Phase3ViewModelCopyWithImpl;
@useResult
$Res call({
 String gameId, List<Phase3PlayerInfo> allPlayers, BoatState boatState, bool waitingForAction, String? statusMessage, bool canMakeChoice, int? myCurrentStep, bool hasVoted
});


$BoatStateCopyWith<$Res> get boatState;

}
/// @nodoc
class _$Phase3ViewModelCopyWithImpl<$Res>
    implements $Phase3ViewModelCopyWith<$Res> {
  _$Phase3ViewModelCopyWithImpl(this._self, this._then);

  final Phase3ViewModel _self;
  final $Res Function(Phase3ViewModel) _then;

/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? allPlayers = null,Object? boatState = null,Object? waitingForAction = null,Object? statusMessage = freezed,Object? canMakeChoice = null,Object? myCurrentStep = freezed,Object? hasVoted = null,}) {
  return _then(_self.copyWith(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,allPlayers: null == allPlayers ? _self.allPlayers : allPlayers // ignore: cast_nullable_to_non_nullable
as List<Phase3PlayerInfo>,boatState: null == boatState ? _self.boatState : boatState // ignore: cast_nullable_to_non_nullable
as BoatState,waitingForAction: null == waitingForAction ? _self.waitingForAction : waitingForAction // ignore: cast_nullable_to_non_nullable
as bool,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,canMakeChoice: null == canMakeChoice ? _self.canMakeChoice : canMakeChoice // ignore: cast_nullable_to_non_nullable
as bool,myCurrentStep: freezed == myCurrentStep ? _self.myCurrentStep : myCurrentStep // ignore: cast_nullable_to_non_nullable
as int?,hasVoted: null == hasVoted ? _self.hasVoted : hasVoted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoatStateCopyWith<$Res> get boatState {
  
  return $BoatStateCopyWith<$Res>(_self.boatState, (value) {
    return _then(_self.copyWith(boatState: value));
  });
}
}


/// Adds pattern-matching-related methods to [Phase3ViewModel].
extension Phase3ViewModelPatterns on Phase3ViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Phase3ViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Phase3ViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Phase3ViewModel value)  $default,){
final _that = this;
switch (_that) {
case _Phase3ViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Phase3ViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _Phase3ViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String gameId,  List<Phase3PlayerInfo> allPlayers,  BoatState boatState,  bool waitingForAction,  String? statusMessage,  bool canMakeChoice,  int? myCurrentStep,  bool hasVoted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Phase3ViewModel() when $default != null:
return $default(_that.gameId,_that.allPlayers,_that.boatState,_that.waitingForAction,_that.statusMessage,_that.canMakeChoice,_that.myCurrentStep,_that.hasVoted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String gameId,  List<Phase3PlayerInfo> allPlayers,  BoatState boatState,  bool waitingForAction,  String? statusMessage,  bool canMakeChoice,  int? myCurrentStep,  bool hasVoted)  $default,) {final _that = this;
switch (_that) {
case _Phase3ViewModel():
return $default(_that.gameId,_that.allPlayers,_that.boatState,_that.waitingForAction,_that.statusMessage,_that.canMakeChoice,_that.myCurrentStep,_that.hasVoted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String gameId,  List<Phase3PlayerInfo> allPlayers,  BoatState boatState,  bool waitingForAction,  String? statusMessage,  bool canMakeChoice,  int? myCurrentStep,  bool hasVoted)?  $default,) {final _that = this;
switch (_that) {
case _Phase3ViewModel() when $default != null:
return $default(_that.gameId,_that.allPlayers,_that.boatState,_that.waitingForAction,_that.statusMessage,_that.canMakeChoice,_that.myCurrentStep,_that.hasVoted);case _:
  return null;

}
}

}

/// @nodoc


class _Phase3ViewModel implements Phase3ViewModel {
  const _Phase3ViewModel({required this.gameId, required final  List<Phase3PlayerInfo> allPlayers, required this.boatState, required this.waitingForAction, required this.statusMessage, required this.canMakeChoice, required this.myCurrentStep, required this.hasVoted}): _allPlayers = allPlayers;
  

@override final  String gameId;
 final  List<Phase3PlayerInfo> _allPlayers;
@override List<Phase3PlayerInfo> get allPlayers {
  if (_allPlayers is EqualUnmodifiableListView) return _allPlayers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allPlayers);
}

@override final  BoatState boatState;
@override final  bool waitingForAction;
@override final  String? statusMessage;
@override final  bool canMakeChoice;
// True if player can make higher/lower choice
@override final  int? myCurrentStep;
// My current step (null if not in boat)
@override final  bool hasVoted;

/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Phase3ViewModelCopyWith<_Phase3ViewModel> get copyWith => __$Phase3ViewModelCopyWithImpl<_Phase3ViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase3ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&const DeepCollectionEquality().equals(other._allPlayers, _allPlayers)&&(identical(other.boatState, boatState) || other.boatState == boatState)&&(identical(other.waitingForAction, waitingForAction) || other.waitingForAction == waitingForAction)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage)&&(identical(other.canMakeChoice, canMakeChoice) || other.canMakeChoice == canMakeChoice)&&(identical(other.myCurrentStep, myCurrentStep) || other.myCurrentStep == myCurrentStep)&&(identical(other.hasVoted, hasVoted) || other.hasVoted == hasVoted));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,const DeepCollectionEquality().hash(_allPlayers),boatState,waitingForAction,statusMessage,canMakeChoice,myCurrentStep,hasVoted);

@override
String toString() {
  return 'Phase3ViewModel(gameId: $gameId, allPlayers: $allPlayers, boatState: $boatState, waitingForAction: $waitingForAction, statusMessage: $statusMessage, canMakeChoice: $canMakeChoice, myCurrentStep: $myCurrentStep, hasVoted: $hasVoted)';
}


}

/// @nodoc
abstract mixin class _$Phase3ViewModelCopyWith<$Res> implements $Phase3ViewModelCopyWith<$Res> {
  factory _$Phase3ViewModelCopyWith(_Phase3ViewModel value, $Res Function(_Phase3ViewModel) _then) = __$Phase3ViewModelCopyWithImpl;
@override @useResult
$Res call({
 String gameId, List<Phase3PlayerInfo> allPlayers, BoatState boatState, bool waitingForAction, String? statusMessage, bool canMakeChoice, int? myCurrentStep, bool hasVoted
});


@override $BoatStateCopyWith<$Res> get boatState;

}
/// @nodoc
class __$Phase3ViewModelCopyWithImpl<$Res>
    implements _$Phase3ViewModelCopyWith<$Res> {
  __$Phase3ViewModelCopyWithImpl(this._self, this._then);

  final _Phase3ViewModel _self;
  final $Res Function(_Phase3ViewModel) _then;

/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? allPlayers = null,Object? boatState = null,Object? waitingForAction = null,Object? statusMessage = freezed,Object? canMakeChoice = null,Object? myCurrentStep = freezed,Object? hasVoted = null,}) {
  return _then(_Phase3ViewModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,allPlayers: null == allPlayers ? _self._allPlayers : allPlayers // ignore: cast_nullable_to_non_nullable
as List<Phase3PlayerInfo>,boatState: null == boatState ? _self.boatState : boatState // ignore: cast_nullable_to_non_nullable
as BoatState,waitingForAction: null == waitingForAction ? _self.waitingForAction : waitingForAction // ignore: cast_nullable_to_non_nullable
as bool,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,canMakeChoice: null == canMakeChoice ? _self.canMakeChoice : canMakeChoice // ignore: cast_nullable_to_non_nullable
as bool,myCurrentStep: freezed == myCurrentStep ? _self.myCurrentStep : myCurrentStep // ignore: cast_nullable_to_non_nullable
as int?,hasVoted: null == hasVoted ? _self.hasVoted : hasVoted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Phase3ViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoatStateCopyWith<$Res> get boatState {
  
  return $BoatStateCopyWith<$Res>(_self.boatState, (value) {
    return _then(_self.copyWith(boatState: value));
  });
}
}

/// @nodoc
mixin _$Phase3State {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase3State);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State()';
}


}

/// @nodoc
class $Phase3StateCopyWith<$Res>  {
$Phase3StateCopyWith(Phase3State _, $Res Function(Phase3State) __);
}


/// Adds pattern-matching-related methods to [Phase3State].
extension Phase3StatePatterns on Phase3State {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _ViewModel value)?  viewModel,TResult Function( _EnteringBoat value)?  enteringBoat,TResult Function( _WaitingForWave value)?  waitingForWave,TResult Function( _Phase3Complete value)?  phase3Complete,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _EnteringBoat() when enteringBoat != null:
return enteringBoat(_that);case _WaitingForWave() when waitingForWave != null:
return waitingForWave(_that);case _Phase3Complete() when phase3Complete != null:
return phase3Complete(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _ViewModel value)  viewModel,required TResult Function( _EnteringBoat value)  enteringBoat,required TResult Function( _WaitingForWave value)  waitingForWave,required TResult Function( _Phase3Complete value)  phase3Complete,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _ViewModel():
return viewModel(_that);case _EnteringBoat():
return enteringBoat(_that);case _WaitingForWave():
return waitingForWave(_that);case _Phase3Complete():
return phase3Complete(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _ViewModel value)?  viewModel,TResult? Function( _EnteringBoat value)?  enteringBoat,TResult? Function( _WaitingForWave value)?  waitingForWave,TResult? Function( _Phase3Complete value)?  phase3Complete,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _EnteringBoat() when enteringBoat != null:
return enteringBoat(_that);case _WaitingForWave() when waitingForWave != null:
return waitingForWave(_that);case _Phase3Complete() when phase3Complete != null:
return phase3Complete(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Phase3ViewModel vm)?  viewModel,TResult Function()?  enteringBoat,TResult Function()?  waitingForWave,TResult Function()?  phase3Complete,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _EnteringBoat() when enteringBoat != null:
return enteringBoat();case _WaitingForWave() when waitingForWave != null:
return waitingForWave();case _Phase3Complete() when phase3Complete != null:
return phase3Complete();case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Phase3ViewModel vm)  viewModel,required TResult Function()  enteringBoat,required TResult Function()  waitingForWave,required TResult Function()  phase3Complete,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _ViewModel():
return viewModel(_that.vm);case _EnteringBoat():
return enteringBoat();case _WaitingForWave():
return waitingForWave();case _Phase3Complete():
return phase3Complete();case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Phase3ViewModel vm)?  viewModel,TResult? Function()?  enteringBoat,TResult? Function()?  waitingForWave,TResult? Function()?  phase3Complete,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _EnteringBoat() when enteringBoat != null:
return enteringBoat();case _WaitingForWave() when waitingForWave != null:
return waitingForWave();case _Phase3Complete() when phase3Complete != null:
return phase3Complete();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements Phase3State {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State.initial()';
}


}




/// @nodoc


class _Loading implements Phase3State {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State.loading()';
}


}




/// @nodoc


class _ViewModel implements Phase3State {
  const _ViewModel(this.vm);
  

 final  Phase3ViewModel vm;

/// Create a copy of Phase3State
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
  return 'Phase3State.viewModel(vm: $vm)';
}


}

/// @nodoc
abstract mixin class _$ViewModelCopyWith<$Res> implements $Phase3StateCopyWith<$Res> {
  factory _$ViewModelCopyWith(_ViewModel value, $Res Function(_ViewModel) _then) = __$ViewModelCopyWithImpl;
@useResult
$Res call({
 Phase3ViewModel vm
});


$Phase3ViewModelCopyWith<$Res> get vm;

}
/// @nodoc
class __$ViewModelCopyWithImpl<$Res>
    implements _$ViewModelCopyWith<$Res> {
  __$ViewModelCopyWithImpl(this._self, this._then);

  final _ViewModel _self;
  final $Res Function(_ViewModel) _then;

/// Create a copy of Phase3State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? vm = null,}) {
  return _then(_ViewModel(
null == vm ? _self.vm : vm // ignore: cast_nullable_to_non_nullable
as Phase3ViewModel,
  ));
}

/// Create a copy of Phase3State
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$Phase3ViewModelCopyWith<$Res> get vm {
  
  return $Phase3ViewModelCopyWith<$Res>(_self.vm, (value) {
    return _then(_self.copyWith(vm: value));
  });
}
}

/// @nodoc


class _EnteringBoat implements Phase3State {
  const _EnteringBoat();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnteringBoat);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State.enteringBoat()';
}


}




/// @nodoc


class _WaitingForWave implements Phase3State {
  const _WaitingForWave();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaitingForWave);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State.waitingForWave()';
}


}




/// @nodoc


class _Phase3Complete implements Phase3State {
  const _Phase3Complete();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase3Complete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase3State.phase3Complete()';
}


}




/// @nodoc


class _Error implements Phase3State {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of Phase3State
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
  return 'Phase3State.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $Phase3StateCopyWith<$Res> {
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

/// Create a copy of Phase3State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
