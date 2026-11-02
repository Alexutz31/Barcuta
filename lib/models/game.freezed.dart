// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Game {

 String get id; String get code;// 4-digit room code
 GamePhase get phase; List<int> get deck;// remaining deck as card ids top-first
 int get drawIndex;// index to next card to draw, avoids rewriting deck
 List<int> get gameHand;// central pile/hand if game draws
 DateTime get createdAt; int get maxPlayers;// Phase 1 specific fields
 List<String> get playerOrder;// clockwise turn order
 int get currentPlayerIndex;// index in playerOrder for current turn
 int get currentQuestionIndex;// 0-3 for the 4 questions in Phase 1
// Phase 2 specific fields
 int get currentSeries;// 0-4 for the 5 series in Phase 2
 List<int> get commonTable;// cards exposed in the middle
 List<int> get discardPile;// cards that have been played and discarded
 List<String> get advanceVotes;
/// Create a copy of Game
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameCopyWith<Game> get copyWith => _$GameCopyWithImpl<Game>(this as Game, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Game&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.deck, deck)&&(identical(other.drawIndex, drawIndex) || other.drawIndex == drawIndex)&&const DeepCollectionEquality().equals(other.gameHand, gameHand)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.maxPlayers, maxPlayers) || other.maxPlayers == maxPlayers)&&const DeepCollectionEquality().equals(other.playerOrder, playerOrder)&&(identical(other.currentPlayerIndex, currentPlayerIndex) || other.currentPlayerIndex == currentPlayerIndex)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.currentSeries, currentSeries) || other.currentSeries == currentSeries)&&const DeepCollectionEquality().equals(other.commonTable, commonTable)&&const DeepCollectionEquality().equals(other.discardPile, discardPile)&&const DeepCollectionEquality().equals(other.advanceVotes, advanceVotes));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,phase,const DeepCollectionEquality().hash(deck),drawIndex,const DeepCollectionEquality().hash(gameHand),createdAt,maxPlayers,const DeepCollectionEquality().hash(playerOrder),currentPlayerIndex,currentQuestionIndex,currentSeries,const DeepCollectionEquality().hash(commonTable),const DeepCollectionEquality().hash(discardPile),const DeepCollectionEquality().hash(advanceVotes));

@override
String toString() {
  return 'Game(id: $id, code: $code, phase: $phase, deck: $deck, drawIndex: $drawIndex, gameHand: $gameHand, createdAt: $createdAt, maxPlayers: $maxPlayers, playerOrder: $playerOrder, currentPlayerIndex: $currentPlayerIndex, currentQuestionIndex: $currentQuestionIndex, currentSeries: $currentSeries, commonTable: $commonTable, discardPile: $discardPile, advanceVotes: $advanceVotes)';
}


}

/// @nodoc
abstract mixin class $GameCopyWith<$Res>  {
  factory $GameCopyWith(Game value, $Res Function(Game) _then) = _$GameCopyWithImpl;
@useResult
$Res call({
 String id, String code, GamePhase phase, List<int> deck, int drawIndex, List<int> gameHand, DateTime createdAt, int maxPlayers, List<String> playerOrder, int currentPlayerIndex, int currentQuestionIndex, int currentSeries, List<int> commonTable, List<int> discardPile, List<String> advanceVotes
});




}
/// @nodoc
class _$GameCopyWithImpl<$Res>
    implements $GameCopyWith<$Res> {
  _$GameCopyWithImpl(this._self, this._then);

  final Game _self;
  final $Res Function(Game) _then;

/// Create a copy of Game
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? phase = null,Object? deck = null,Object? drawIndex = null,Object? gameHand = null,Object? createdAt = null,Object? maxPlayers = null,Object? playerOrder = null,Object? currentPlayerIndex = null,Object? currentQuestionIndex = null,Object? currentSeries = null,Object? commonTable = null,Object? discardPile = null,Object? advanceVotes = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as GamePhase,deck: null == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as List<int>,drawIndex: null == drawIndex ? _self.drawIndex : drawIndex // ignore: cast_nullable_to_non_nullable
as int,gameHand: null == gameHand ? _self.gameHand : gameHand // ignore: cast_nullable_to_non_nullable
as List<int>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxPlayers: null == maxPlayers ? _self.maxPlayers : maxPlayers // ignore: cast_nullable_to_non_nullable
as int,playerOrder: null == playerOrder ? _self.playerOrder : playerOrder // ignore: cast_nullable_to_non_nullable
as List<String>,currentPlayerIndex: null == currentPlayerIndex ? _self.currentPlayerIndex : currentPlayerIndex // ignore: cast_nullable_to_non_nullable
as int,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,currentSeries: null == currentSeries ? _self.currentSeries : currentSeries // ignore: cast_nullable_to_non_nullable
as int,commonTable: null == commonTable ? _self.commonTable : commonTable // ignore: cast_nullable_to_non_nullable
as List<int>,discardPile: null == discardPile ? _self.discardPile : discardPile // ignore: cast_nullable_to_non_nullable
as List<int>,advanceVotes: null == advanceVotes ? _self.advanceVotes : advanceVotes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Game].
extension GamePatterns on Game {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Game value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Game() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Game value)  $default,){
final _that = this;
switch (_that) {
case _Game():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Game value)?  $default,){
final _that = this;
switch (_that) {
case _Game() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  GamePhase phase,  List<int> deck,  int drawIndex,  List<int> gameHand,  DateTime createdAt,  int maxPlayers,  List<String> playerOrder,  int currentPlayerIndex,  int currentQuestionIndex,  int currentSeries,  List<int> commonTable,  List<int> discardPile,  List<String> advanceVotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Game() when $default != null:
return $default(_that.id,_that.code,_that.phase,_that.deck,_that.drawIndex,_that.gameHand,_that.createdAt,_that.maxPlayers,_that.playerOrder,_that.currentPlayerIndex,_that.currentQuestionIndex,_that.currentSeries,_that.commonTable,_that.discardPile,_that.advanceVotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  GamePhase phase,  List<int> deck,  int drawIndex,  List<int> gameHand,  DateTime createdAt,  int maxPlayers,  List<String> playerOrder,  int currentPlayerIndex,  int currentQuestionIndex,  int currentSeries,  List<int> commonTable,  List<int> discardPile,  List<String> advanceVotes)  $default,) {final _that = this;
switch (_that) {
case _Game():
return $default(_that.id,_that.code,_that.phase,_that.deck,_that.drawIndex,_that.gameHand,_that.createdAt,_that.maxPlayers,_that.playerOrder,_that.currentPlayerIndex,_that.currentQuestionIndex,_that.currentSeries,_that.commonTable,_that.discardPile,_that.advanceVotes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  GamePhase phase,  List<int> deck,  int drawIndex,  List<int> gameHand,  DateTime createdAt,  int maxPlayers,  List<String> playerOrder,  int currentPlayerIndex,  int currentQuestionIndex,  int currentSeries,  List<int> commonTable,  List<int> discardPile,  List<String> advanceVotes)?  $default,) {final _that = this;
switch (_that) {
case _Game() when $default != null:
return $default(_that.id,_that.code,_that.phase,_that.deck,_that.drawIndex,_that.gameHand,_that.createdAt,_that.maxPlayers,_that.playerOrder,_that.currentPlayerIndex,_that.currentQuestionIndex,_that.currentSeries,_that.commonTable,_that.discardPile,_that.advanceVotes);case _:
  return null;

}
}

}

/// @nodoc


class _Game extends Game {
  const _Game({required this.id, required this.code, required this.phase, final  List<int> deck = const <int>[], this.drawIndex = 0, final  List<int> gameHand = const <int>[], required this.createdAt, required this.maxPlayers, final  List<String> playerOrder = const <String>[], this.currentPlayerIndex = 0, this.currentQuestionIndex = 0, this.currentSeries = 0, final  List<int> commonTable = const <int>[], final  List<int> discardPile = const <int>[], final  List<String> advanceVotes = const <String>[]}): _deck = deck,_gameHand = gameHand,_playerOrder = playerOrder,_commonTable = commonTable,_discardPile = discardPile,_advanceVotes = advanceVotes,super._();
  

@override final  String id;
@override final  String code;
// 4-digit room code
@override final  GamePhase phase;
 final  List<int> _deck;
@override@JsonKey() List<int> get deck {
  if (_deck is EqualUnmodifiableListView) return _deck;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deck);
}

// remaining deck as card ids top-first
@override@JsonKey() final  int drawIndex;
// index to next card to draw, avoids rewriting deck
 final  List<int> _gameHand;
// index to next card to draw, avoids rewriting deck
@override@JsonKey() List<int> get gameHand {
  if (_gameHand is EqualUnmodifiableListView) return _gameHand;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gameHand);
}

// central pile/hand if game draws
@override final  DateTime createdAt;
@override final  int maxPlayers;
// Phase 1 specific fields
 final  List<String> _playerOrder;
// Phase 1 specific fields
@override@JsonKey() List<String> get playerOrder {
  if (_playerOrder is EqualUnmodifiableListView) return _playerOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playerOrder);
}

// clockwise turn order
@override@JsonKey() final  int currentPlayerIndex;
// index in playerOrder for current turn
@override@JsonKey() final  int currentQuestionIndex;
// 0-3 for the 4 questions in Phase 1
// Phase 2 specific fields
@override@JsonKey() final  int currentSeries;
// 0-4 for the 5 series in Phase 2
 final  List<int> _commonTable;
// 0-4 for the 5 series in Phase 2
@override@JsonKey() List<int> get commonTable {
  if (_commonTable is EqualUnmodifiableListView) return _commonTable;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonTable);
}

// cards exposed in the middle
 final  List<int> _discardPile;
// cards exposed in the middle
@override@JsonKey() List<int> get discardPile {
  if (_discardPile is EqualUnmodifiableListView) return _discardPile;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_discardPile);
}

// cards that have been played and discarded
 final  List<String> _advanceVotes;
// cards that have been played and discarded
@override@JsonKey() List<String> get advanceVotes {
  if (_advanceVotes is EqualUnmodifiableListView) return _advanceVotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advanceVotes);
}


/// Create a copy of Game
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameCopyWith<_Game> get copyWith => __$GameCopyWithImpl<_Game>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Game&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._deck, _deck)&&(identical(other.drawIndex, drawIndex) || other.drawIndex == drawIndex)&&const DeepCollectionEquality().equals(other._gameHand, _gameHand)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.maxPlayers, maxPlayers) || other.maxPlayers == maxPlayers)&&const DeepCollectionEquality().equals(other._playerOrder, _playerOrder)&&(identical(other.currentPlayerIndex, currentPlayerIndex) || other.currentPlayerIndex == currentPlayerIndex)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.currentSeries, currentSeries) || other.currentSeries == currentSeries)&&const DeepCollectionEquality().equals(other._commonTable, _commonTable)&&const DeepCollectionEquality().equals(other._discardPile, _discardPile)&&const DeepCollectionEquality().equals(other._advanceVotes, _advanceVotes));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,phase,const DeepCollectionEquality().hash(_deck),drawIndex,const DeepCollectionEquality().hash(_gameHand),createdAt,maxPlayers,const DeepCollectionEquality().hash(_playerOrder),currentPlayerIndex,currentQuestionIndex,currentSeries,const DeepCollectionEquality().hash(_commonTable),const DeepCollectionEquality().hash(_discardPile),const DeepCollectionEquality().hash(_advanceVotes));

@override
String toString() {
  return 'Game(id: $id, code: $code, phase: $phase, deck: $deck, drawIndex: $drawIndex, gameHand: $gameHand, createdAt: $createdAt, maxPlayers: $maxPlayers, playerOrder: $playerOrder, currentPlayerIndex: $currentPlayerIndex, currentQuestionIndex: $currentQuestionIndex, currentSeries: $currentSeries, commonTable: $commonTable, discardPile: $discardPile, advanceVotes: $advanceVotes)';
}


}

/// @nodoc
abstract mixin class _$GameCopyWith<$Res> implements $GameCopyWith<$Res> {
  factory _$GameCopyWith(_Game value, $Res Function(_Game) _then) = __$GameCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, GamePhase phase, List<int> deck, int drawIndex, List<int> gameHand, DateTime createdAt, int maxPlayers, List<String> playerOrder, int currentPlayerIndex, int currentQuestionIndex, int currentSeries, List<int> commonTable, List<int> discardPile, List<String> advanceVotes
});




}
/// @nodoc
class __$GameCopyWithImpl<$Res>
    implements _$GameCopyWith<$Res> {
  __$GameCopyWithImpl(this._self, this._then);

  final _Game _self;
  final $Res Function(_Game) _then;

/// Create a copy of Game
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? phase = null,Object? deck = null,Object? drawIndex = null,Object? gameHand = null,Object? createdAt = null,Object? maxPlayers = null,Object? playerOrder = null,Object? currentPlayerIndex = null,Object? currentQuestionIndex = null,Object? currentSeries = null,Object? commonTable = null,Object? discardPile = null,Object? advanceVotes = null,}) {
  return _then(_Game(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as GamePhase,deck: null == deck ? _self._deck : deck // ignore: cast_nullable_to_non_nullable
as List<int>,drawIndex: null == drawIndex ? _self.drawIndex : drawIndex // ignore: cast_nullable_to_non_nullable
as int,gameHand: null == gameHand ? _self._gameHand : gameHand // ignore: cast_nullable_to_non_nullable
as List<int>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxPlayers: null == maxPlayers ? _self.maxPlayers : maxPlayers // ignore: cast_nullable_to_non_nullable
as int,playerOrder: null == playerOrder ? _self._playerOrder : playerOrder // ignore: cast_nullable_to_non_nullable
as List<String>,currentPlayerIndex: null == currentPlayerIndex ? _self.currentPlayerIndex : currentPlayerIndex // ignore: cast_nullable_to_non_nullable
as int,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,currentSeries: null == currentSeries ? _self.currentSeries : currentSeries // ignore: cast_nullable_to_non_nullable
as int,commonTable: null == commonTable ? _self._commonTable : commonTable // ignore: cast_nullable_to_non_nullable
as List<int>,discardPile: null == discardPile ? _self._discardPile : discardPile // ignore: cast_nullable_to_non_nullable
as List<int>,advanceVotes: null == advanceVotes ? _self._advanceVotes : advanceVotes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
