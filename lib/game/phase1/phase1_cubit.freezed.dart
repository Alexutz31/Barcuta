// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phase1_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlayerCards {

 String get playerId; String get playerName; List<int> get cards;// cards revealed so far for this player
 int get penalties; bool get isActive;// false if player left the game; used to gray out
 Phase1PickResult? get lastPickResult;
/// Create a copy of PlayerCards
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerCardsCopyWith<PlayerCards> get copyWith => _$PlayerCardsCopyWithImpl<PlayerCards>(this as PlayerCards, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerCards&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.lastPickResult, lastPickResult) || other.lastPickResult == lastPickResult));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(cards),penalties,isActive,lastPickResult);

@override
String toString() {
  return 'PlayerCards(playerId: $playerId, playerName: $playerName, cards: $cards, penalties: $penalties, isActive: $isActive, lastPickResult: $lastPickResult)';
}


}

/// @nodoc
abstract mixin class $PlayerCardsCopyWith<$Res>  {
  factory $PlayerCardsCopyWith(PlayerCards value, $Res Function(PlayerCards) _then) = _$PlayerCardsCopyWithImpl;
@useResult
$Res call({
 String playerId, String playerName, List<int> cards, int penalties, bool isActive, Phase1PickResult? lastPickResult
});




}
/// @nodoc
class _$PlayerCardsCopyWithImpl<$Res>
    implements $PlayerCardsCopyWith<$Res> {
  _$PlayerCardsCopyWithImpl(this._self, this._then);

  final PlayerCards _self;
  final $Res Function(PlayerCards) _then;

/// Create a copy of PlayerCards
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playerId = null,Object? playerName = null,Object? cards = null,Object? penalties = null,Object? isActive = null,Object? lastPickResult = freezed,}) {
  return _then(_self.copyWith(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,lastPickResult: freezed == lastPickResult ? _self.lastPickResult : lastPickResult // ignore: cast_nullable_to_non_nullable
as Phase1PickResult?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerCards].
extension PlayerCardsPatterns on PlayerCards {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerCards value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerCards() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerCards value)  $default,){
final _that = this;
switch (_that) {
case _PlayerCards():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerCards value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerCards() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> cards,  int penalties,  bool isActive,  Phase1PickResult? lastPickResult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerCards() when $default != null:
return $default(_that.playerId,_that.playerName,_that.cards,_that.penalties,_that.isActive,_that.lastPickResult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String playerId,  String playerName,  List<int> cards,  int penalties,  bool isActive,  Phase1PickResult? lastPickResult)  $default,) {final _that = this;
switch (_that) {
case _PlayerCards():
return $default(_that.playerId,_that.playerName,_that.cards,_that.penalties,_that.isActive,_that.lastPickResult);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String playerId,  String playerName,  List<int> cards,  int penalties,  bool isActive,  Phase1PickResult? lastPickResult)?  $default,) {final _that = this;
switch (_that) {
case _PlayerCards() when $default != null:
return $default(_that.playerId,_that.playerName,_that.cards,_that.penalties,_that.isActive,_that.lastPickResult);case _:
  return null;

}
}

}

/// @nodoc


class _PlayerCards implements PlayerCards {
  const _PlayerCards({required this.playerId, required this.playerName, required final  List<int> cards, required this.penalties, this.isActive = true, this.lastPickResult}): _cards = cards;
  

@override final  String playerId;
@override final  String playerName;
 final  List<int> _cards;
@override List<int> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

// cards revealed so far for this player
@override final  int penalties;
@override@JsonKey() final  bool isActive;
// false if player left the game; used to gray out
@override final  Phase1PickResult? lastPickResult;

/// Create a copy of PlayerCards
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerCardsCopyWith<_PlayerCards> get copyWith => __$PlayerCardsCopyWithImpl<_PlayerCards>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerCards&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.penalties, penalties) || other.penalties == penalties)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.lastPickResult, lastPickResult) || other.lastPickResult == lastPickResult));
}


@override
int get hashCode => Object.hash(runtimeType,playerId,playerName,const DeepCollectionEquality().hash(_cards),penalties,isActive,lastPickResult);

@override
String toString() {
  return 'PlayerCards(playerId: $playerId, playerName: $playerName, cards: $cards, penalties: $penalties, isActive: $isActive, lastPickResult: $lastPickResult)';
}


}

/// @nodoc
abstract mixin class _$PlayerCardsCopyWith<$Res> implements $PlayerCardsCopyWith<$Res> {
  factory _$PlayerCardsCopyWith(_PlayerCards value, $Res Function(_PlayerCards) _then) = __$PlayerCardsCopyWithImpl;
@override @useResult
$Res call({
 String playerId, String playerName, List<int> cards, int penalties, bool isActive, Phase1PickResult? lastPickResult
});




}
/// @nodoc
class __$PlayerCardsCopyWithImpl<$Res>
    implements _$PlayerCardsCopyWith<$Res> {
  __$PlayerCardsCopyWithImpl(this._self, this._then);

  final _PlayerCards _self;
  final $Res Function(_PlayerCards) _then;

/// Create a copy of PlayerCards
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playerId = null,Object? playerName = null,Object? cards = null,Object? penalties = null,Object? isActive = null,Object? lastPickResult = freezed,}) {
  return _then(_PlayerCards(
playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<int>,penalties: null == penalties ? _self.penalties : penalties // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,lastPickResult: freezed == lastPickResult ? _self.lastPickResult : lastPickResult // ignore: cast_nullable_to_non_nullable
as Phase1PickResult?,
  ));
}


}

/// @nodoc
mixin _$Phase1ViewModel {

 String get gameId; String get currentPlayerId; String get currentPlayerName; Phase1Question get currentQuestion; List<PlayerCards> get allPlayersCards;// all players' cards and info
 bool get isMyTurn; bool get waitingForAnswer; int get questionNumber;
/// Create a copy of Phase1ViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Phase1ViewModelCopyWith<Phase1ViewModel> get copyWith => _$Phase1ViewModelCopyWithImpl<Phase1ViewModel>(this as Phase1ViewModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase1ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.currentPlayerId, currentPlayerId) || other.currentPlayerId == currentPlayerId)&&(identical(other.currentPlayerName, currentPlayerName) || other.currentPlayerName == currentPlayerName)&&(identical(other.currentQuestion, currentQuestion) || other.currentQuestion == currentQuestion)&&const DeepCollectionEquality().equals(other.allPlayersCards, allPlayersCards)&&(identical(other.isMyTurn, isMyTurn) || other.isMyTurn == isMyTurn)&&(identical(other.waitingForAnswer, waitingForAnswer) || other.waitingForAnswer == waitingForAnswer)&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,currentPlayerId,currentPlayerName,currentQuestion,const DeepCollectionEquality().hash(allPlayersCards),isMyTurn,waitingForAnswer,questionNumber);

@override
String toString() {
  return 'Phase1ViewModel(gameId: $gameId, currentPlayerId: $currentPlayerId, currentPlayerName: $currentPlayerName, currentQuestion: $currentQuestion, allPlayersCards: $allPlayersCards, isMyTurn: $isMyTurn, waitingForAnswer: $waitingForAnswer, questionNumber: $questionNumber)';
}


}

/// @nodoc
abstract mixin class $Phase1ViewModelCopyWith<$Res>  {
  factory $Phase1ViewModelCopyWith(Phase1ViewModel value, $Res Function(Phase1ViewModel) _then) = _$Phase1ViewModelCopyWithImpl;
@useResult
$Res call({
 String gameId, String currentPlayerId, String currentPlayerName, Phase1Question currentQuestion, List<PlayerCards> allPlayersCards, bool isMyTurn, bool waitingForAnswer, int questionNumber
});




}
/// @nodoc
class _$Phase1ViewModelCopyWithImpl<$Res>
    implements $Phase1ViewModelCopyWith<$Res> {
  _$Phase1ViewModelCopyWithImpl(this._self, this._then);

  final Phase1ViewModel _self;
  final $Res Function(Phase1ViewModel) _then;

/// Create a copy of Phase1ViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? currentPlayerId = null,Object? currentPlayerName = null,Object? currentQuestion = null,Object? allPlayersCards = null,Object? isMyTurn = null,Object? waitingForAnswer = null,Object? questionNumber = null,}) {
  return _then(_self.copyWith(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,currentPlayerId: null == currentPlayerId ? _self.currentPlayerId : currentPlayerId // ignore: cast_nullable_to_non_nullable
as String,currentPlayerName: null == currentPlayerName ? _self.currentPlayerName : currentPlayerName // ignore: cast_nullable_to_non_nullable
as String,currentQuestion: null == currentQuestion ? _self.currentQuestion : currentQuestion // ignore: cast_nullable_to_non_nullable
as Phase1Question,allPlayersCards: null == allPlayersCards ? _self.allPlayersCards : allPlayersCards // ignore: cast_nullable_to_non_nullable
as List<PlayerCards>,isMyTurn: null == isMyTurn ? _self.isMyTurn : isMyTurn // ignore: cast_nullable_to_non_nullable
as bool,waitingForAnswer: null == waitingForAnswer ? _self.waitingForAnswer : waitingForAnswer // ignore: cast_nullable_to_non_nullable
as bool,questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Phase1ViewModel].
extension Phase1ViewModelPatterns on Phase1ViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Phase1ViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Phase1ViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Phase1ViewModel value)  $default,){
final _that = this;
switch (_that) {
case _Phase1ViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Phase1ViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _Phase1ViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String gameId,  String currentPlayerId,  String currentPlayerName,  Phase1Question currentQuestion,  List<PlayerCards> allPlayersCards,  bool isMyTurn,  bool waitingForAnswer,  int questionNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Phase1ViewModel() when $default != null:
return $default(_that.gameId,_that.currentPlayerId,_that.currentPlayerName,_that.currentQuestion,_that.allPlayersCards,_that.isMyTurn,_that.waitingForAnswer,_that.questionNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String gameId,  String currentPlayerId,  String currentPlayerName,  Phase1Question currentQuestion,  List<PlayerCards> allPlayersCards,  bool isMyTurn,  bool waitingForAnswer,  int questionNumber)  $default,) {final _that = this;
switch (_that) {
case _Phase1ViewModel():
return $default(_that.gameId,_that.currentPlayerId,_that.currentPlayerName,_that.currentQuestion,_that.allPlayersCards,_that.isMyTurn,_that.waitingForAnswer,_that.questionNumber);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String gameId,  String currentPlayerId,  String currentPlayerName,  Phase1Question currentQuestion,  List<PlayerCards> allPlayersCards,  bool isMyTurn,  bool waitingForAnswer,  int questionNumber)?  $default,) {final _that = this;
switch (_that) {
case _Phase1ViewModel() when $default != null:
return $default(_that.gameId,_that.currentPlayerId,_that.currentPlayerName,_that.currentQuestion,_that.allPlayersCards,_that.isMyTurn,_that.waitingForAnswer,_that.questionNumber);case _:
  return null;

}
}

}

/// @nodoc


class _Phase1ViewModel implements Phase1ViewModel {
  const _Phase1ViewModel({required this.gameId, required this.currentPlayerId, required this.currentPlayerName, required this.currentQuestion, required final  List<PlayerCards> allPlayersCards, required this.isMyTurn, required this.waitingForAnswer, required this.questionNumber}): _allPlayersCards = allPlayersCards;
  

@override final  String gameId;
@override final  String currentPlayerId;
@override final  String currentPlayerName;
@override final  Phase1Question currentQuestion;
 final  List<PlayerCards> _allPlayersCards;
@override List<PlayerCards> get allPlayersCards {
  if (_allPlayersCards is EqualUnmodifiableListView) return _allPlayersCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allPlayersCards);
}

// all players' cards and info
@override final  bool isMyTurn;
@override final  bool waitingForAnswer;
@override final  int questionNumber;

/// Create a copy of Phase1ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Phase1ViewModelCopyWith<_Phase1ViewModel> get copyWith => __$Phase1ViewModelCopyWithImpl<_Phase1ViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase1ViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.currentPlayerId, currentPlayerId) || other.currentPlayerId == currentPlayerId)&&(identical(other.currentPlayerName, currentPlayerName) || other.currentPlayerName == currentPlayerName)&&(identical(other.currentQuestion, currentQuestion) || other.currentQuestion == currentQuestion)&&const DeepCollectionEquality().equals(other._allPlayersCards, _allPlayersCards)&&(identical(other.isMyTurn, isMyTurn) || other.isMyTurn == isMyTurn)&&(identical(other.waitingForAnswer, waitingForAnswer) || other.waitingForAnswer == waitingForAnswer)&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,currentPlayerId,currentPlayerName,currentQuestion,const DeepCollectionEquality().hash(_allPlayersCards),isMyTurn,waitingForAnswer,questionNumber);

@override
String toString() {
  return 'Phase1ViewModel(gameId: $gameId, currentPlayerId: $currentPlayerId, currentPlayerName: $currentPlayerName, currentQuestion: $currentQuestion, allPlayersCards: $allPlayersCards, isMyTurn: $isMyTurn, waitingForAnswer: $waitingForAnswer, questionNumber: $questionNumber)';
}


}

/// @nodoc
abstract mixin class _$Phase1ViewModelCopyWith<$Res> implements $Phase1ViewModelCopyWith<$Res> {
  factory _$Phase1ViewModelCopyWith(_Phase1ViewModel value, $Res Function(_Phase1ViewModel) _then) = __$Phase1ViewModelCopyWithImpl;
@override @useResult
$Res call({
 String gameId, String currentPlayerId, String currentPlayerName, Phase1Question currentQuestion, List<PlayerCards> allPlayersCards, bool isMyTurn, bool waitingForAnswer, int questionNumber
});




}
/// @nodoc
class __$Phase1ViewModelCopyWithImpl<$Res>
    implements _$Phase1ViewModelCopyWith<$Res> {
  __$Phase1ViewModelCopyWithImpl(this._self, this._then);

  final _Phase1ViewModel _self;
  final $Res Function(_Phase1ViewModel) _then;

/// Create a copy of Phase1ViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? currentPlayerId = null,Object? currentPlayerName = null,Object? currentQuestion = null,Object? allPlayersCards = null,Object? isMyTurn = null,Object? waitingForAnswer = null,Object? questionNumber = null,}) {
  return _then(_Phase1ViewModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,currentPlayerId: null == currentPlayerId ? _self.currentPlayerId : currentPlayerId // ignore: cast_nullable_to_non_nullable
as String,currentPlayerName: null == currentPlayerName ? _self.currentPlayerName : currentPlayerName // ignore: cast_nullable_to_non_nullable
as String,currentQuestion: null == currentQuestion ? _self.currentQuestion : currentQuestion // ignore: cast_nullable_to_non_nullable
as Phase1Question,allPlayersCards: null == allPlayersCards ? _self._allPlayersCards : allPlayersCards // ignore: cast_nullable_to_non_nullable
as List<PlayerCards>,isMyTurn: null == isMyTurn ? _self.isMyTurn : isMyTurn // ignore: cast_nullable_to_non_nullable
as bool,waitingForAnswer: null == waitingForAnswer ? _self.waitingForAnswer : waitingForAnswer // ignore: cast_nullable_to_non_nullable
as bool,questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Phase1State {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Phase1State);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase1State()';
}


}

/// @nodoc
class $Phase1StateCopyWith<$Res>  {
$Phase1StateCopyWith(Phase1State _, $Res Function(Phase1State) __);
}


/// Adds pattern-matching-related methods to [Phase1State].
extension Phase1StatePatterns on Phase1State {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _ViewModel value)?  viewModel,TResult Function( _WaitingForNextPlayer value)?  waitingForNextPlayer,TResult Function( _Phase1Complete value)?  phase1Complete,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer(_that);case _Phase1Complete() when phase1Complete != null:
return phase1Complete(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _ViewModel value)  viewModel,required TResult Function( _WaitingForNextPlayer value)  waitingForNextPlayer,required TResult Function( _Phase1Complete value)  phase1Complete,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _ViewModel():
return viewModel(_that);case _WaitingForNextPlayer():
return waitingForNextPlayer(_that);case _Phase1Complete():
return phase1Complete(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _ViewModel value)?  viewModel,TResult? Function( _WaitingForNextPlayer value)?  waitingForNextPlayer,TResult? Function( _Phase1Complete value)?  phase1Complete,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer(_that);case _Phase1Complete() when phase1Complete != null:
return phase1Complete(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Phase1ViewModel vm)?  viewModel,TResult Function()?  waitingForNextPlayer,TResult Function()?  phase1Complete,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer();case _Phase1Complete() when phase1Complete != null:
return phase1Complete();case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Phase1ViewModel vm)  viewModel,required TResult Function()  waitingForNextPlayer,required TResult Function()  phase1Complete,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _ViewModel():
return viewModel(_that.vm);case _WaitingForNextPlayer():
return waitingForNextPlayer();case _Phase1Complete():
return phase1Complete();case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Phase1ViewModel vm)?  viewModel,TResult? Function()?  waitingForNextPlayer,TResult? Function()?  phase1Complete,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _WaitingForNextPlayer() when waitingForNextPlayer != null:
return waitingForNextPlayer();case _Phase1Complete() when phase1Complete != null:
return phase1Complete();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements Phase1State {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase1State.initial()';
}


}




/// @nodoc


class _Loading implements Phase1State {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase1State.loading()';
}


}




/// @nodoc


class _ViewModel implements Phase1State {
  const _ViewModel(this.vm);
  

 final  Phase1ViewModel vm;

/// Create a copy of Phase1State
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
  return 'Phase1State.viewModel(vm: $vm)';
}


}

/// @nodoc
abstract mixin class _$ViewModelCopyWith<$Res> implements $Phase1StateCopyWith<$Res> {
  factory _$ViewModelCopyWith(_ViewModel value, $Res Function(_ViewModel) _then) = __$ViewModelCopyWithImpl;
@useResult
$Res call({
 Phase1ViewModel vm
});


$Phase1ViewModelCopyWith<$Res> get vm;

}
/// @nodoc
class __$ViewModelCopyWithImpl<$Res>
    implements _$ViewModelCopyWith<$Res> {
  __$ViewModelCopyWithImpl(this._self, this._then);

  final _ViewModel _self;
  final $Res Function(_ViewModel) _then;

/// Create a copy of Phase1State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? vm = null,}) {
  return _then(_ViewModel(
null == vm ? _self.vm : vm // ignore: cast_nullable_to_non_nullable
as Phase1ViewModel,
  ));
}

/// Create a copy of Phase1State
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$Phase1ViewModelCopyWith<$Res> get vm {
  
  return $Phase1ViewModelCopyWith<$Res>(_self.vm, (value) {
    return _then(_self.copyWith(vm: value));
  });
}
}

/// @nodoc


class _WaitingForNextPlayer implements Phase1State {
  const _WaitingForNextPlayer();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaitingForNextPlayer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase1State.waitingForNextPlayer()';
}


}




/// @nodoc


class _Phase1Complete implements Phase1State {
  const _Phase1Complete();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Phase1Complete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Phase1State.phase1Complete()';
}


}




/// @nodoc


class _Error implements Phase1State {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of Phase1State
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
  return 'Phase1State.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $Phase1StateCopyWith<$Res> {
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

/// Create a copy of Phase1State
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
