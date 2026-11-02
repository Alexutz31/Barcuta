// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lounge_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoungeViewModel {

 String get gameId; String get code; bool get isHost; List<String> get players; bool get canStart;
/// Create a copy of LoungeViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoungeViewModelCopyWith<LoungeViewModel> get copyWith => _$LoungeViewModelCopyWithImpl<LoungeViewModel>(this as LoungeViewModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoungeViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.code, code) || other.code == code)&&(identical(other.isHost, isHost) || other.isHost == isHost)&&const DeepCollectionEquality().equals(other.players, players)&&(identical(other.canStart, canStart) || other.canStart == canStart));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,code,isHost,const DeepCollectionEquality().hash(players),canStart);

@override
String toString() {
  return 'LoungeViewModel(gameId: $gameId, code: $code, isHost: $isHost, players: $players, canStart: $canStart)';
}


}

/// @nodoc
abstract mixin class $LoungeViewModelCopyWith<$Res>  {
  factory $LoungeViewModelCopyWith(LoungeViewModel value, $Res Function(LoungeViewModel) _then) = _$LoungeViewModelCopyWithImpl;
@useResult
$Res call({
 String gameId, String code, bool isHost, List<String> players, bool canStart
});




}
/// @nodoc
class _$LoungeViewModelCopyWithImpl<$Res>
    implements $LoungeViewModelCopyWith<$Res> {
  _$LoungeViewModelCopyWithImpl(this._self, this._then);

  final LoungeViewModel _self;
  final $Res Function(LoungeViewModel) _then;

/// Create a copy of LoungeViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? code = null,Object? isHost = null,Object? players = null,Object? canStart = null,}) {
  return _then(_self.copyWith(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,isHost: null == isHost ? _self.isHost : isHost // ignore: cast_nullable_to_non_nullable
as bool,players: null == players ? _self.players : players // ignore: cast_nullable_to_non_nullable
as List<String>,canStart: null == canStart ? _self.canStart : canStart // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LoungeViewModel].
extension LoungeViewModelPatterns on LoungeViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoungeViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoungeViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoungeViewModel value)  $default,){
final _that = this;
switch (_that) {
case _LoungeViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoungeViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _LoungeViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String gameId,  String code,  bool isHost,  List<String> players,  bool canStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoungeViewModel() when $default != null:
return $default(_that.gameId,_that.code,_that.isHost,_that.players,_that.canStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String gameId,  String code,  bool isHost,  List<String> players,  bool canStart)  $default,) {final _that = this;
switch (_that) {
case _LoungeViewModel():
return $default(_that.gameId,_that.code,_that.isHost,_that.players,_that.canStart);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String gameId,  String code,  bool isHost,  List<String> players,  bool canStart)?  $default,) {final _that = this;
switch (_that) {
case _LoungeViewModel() when $default != null:
return $default(_that.gameId,_that.code,_that.isHost,_that.players,_that.canStart);case _:
  return null;

}
}

}

/// @nodoc


class _LoungeViewModel implements LoungeViewModel {
  const _LoungeViewModel({required this.gameId, required this.code, required this.isHost, required final  List<String> players, required this.canStart}): _players = players;
  

@override final  String gameId;
@override final  String code;
@override final  bool isHost;
 final  List<String> _players;
@override List<String> get players {
  if (_players is EqualUnmodifiableListView) return _players;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_players);
}

@override final  bool canStart;

/// Create a copy of LoungeViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoungeViewModelCopyWith<_LoungeViewModel> get copyWith => __$LoungeViewModelCopyWithImpl<_LoungeViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoungeViewModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.code, code) || other.code == code)&&(identical(other.isHost, isHost) || other.isHost == isHost)&&const DeepCollectionEquality().equals(other._players, _players)&&(identical(other.canStart, canStart) || other.canStart == canStart));
}


@override
int get hashCode => Object.hash(runtimeType,gameId,code,isHost,const DeepCollectionEquality().hash(_players),canStart);

@override
String toString() {
  return 'LoungeViewModel(gameId: $gameId, code: $code, isHost: $isHost, players: $players, canStart: $canStart)';
}


}

/// @nodoc
abstract mixin class _$LoungeViewModelCopyWith<$Res> implements $LoungeViewModelCopyWith<$Res> {
  factory _$LoungeViewModelCopyWith(_LoungeViewModel value, $Res Function(_LoungeViewModel) _then) = __$LoungeViewModelCopyWithImpl;
@override @useResult
$Res call({
 String gameId, String code, bool isHost, List<String> players, bool canStart
});




}
/// @nodoc
class __$LoungeViewModelCopyWithImpl<$Res>
    implements _$LoungeViewModelCopyWith<$Res> {
  __$LoungeViewModelCopyWithImpl(this._self, this._then);

  final _LoungeViewModel _self;
  final $Res Function(_LoungeViewModel) _then;

/// Create a copy of LoungeViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? code = null,Object? isHost = null,Object? players = null,Object? canStart = null,}) {
  return _then(_LoungeViewModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,isHost: null == isHost ? _self.isHost : isHost // ignore: cast_nullable_to_non_nullable
as bool,players: null == players ? _self._players : players // ignore: cast_nullable_to_non_nullable
as List<String>,canStart: null == canStart ? _self.canStart : canStart // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$LoungeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoungeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoungeState()';
}


}

/// @nodoc
class $LoungeStateCopyWith<$Res>  {
$LoungeStateCopyWith(LoungeState _, $Res Function(LoungeState) __);
}


/// Adds pattern-matching-related methods to [LoungeState].
extension LoungeStatePatterns on LoungeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _ViewModel value)?  viewModel,TResult Function( _Started value)?  started,TResult Function( _Closed value)?  closed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _Started() when started != null:
return started(_that);case _Closed() when closed != null:
return closed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _ViewModel value)  viewModel,required TResult Function( _Started value)  started,required TResult Function( _Closed value)  closed,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _ViewModel():
return viewModel(_that);case _Started():
return started(_that);case _Closed():
return closed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _ViewModel value)?  viewModel,TResult? Function( _Started value)?  started,TResult? Function( _Closed value)?  closed,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _ViewModel() when viewModel != null:
return viewModel(_that);case _Started() when started != null:
return started(_that);case _Closed() when closed != null:
return closed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( LoungeViewModel vm)?  viewModel,TResult Function()?  started,TResult Function()?  closed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _Started() when started != null:
return started();case _Closed() when closed != null:
return closed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( LoungeViewModel vm)  viewModel,required TResult Function()  started,required TResult Function()  closed,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _ViewModel():
return viewModel(_that.vm);case _Started():
return started();case _Closed():
return closed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( LoungeViewModel vm)?  viewModel,TResult? Function()?  started,TResult? Function()?  closed,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _ViewModel() when viewModel != null:
return viewModel(_that.vm);case _Started() when started != null:
return started();case _Closed() when closed != null:
return closed();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements LoungeState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoungeState.initial()';
}


}




/// @nodoc


class _Loading implements LoungeState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoungeState.loading()';
}


}




/// @nodoc


class _ViewModel implements LoungeState {
  const _ViewModel(this.vm);
  

 final  LoungeViewModel vm;

/// Create a copy of LoungeState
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
  return 'LoungeState.viewModel(vm: $vm)';
}


}

/// @nodoc
abstract mixin class _$ViewModelCopyWith<$Res> implements $LoungeStateCopyWith<$Res> {
  factory _$ViewModelCopyWith(_ViewModel value, $Res Function(_ViewModel) _then) = __$ViewModelCopyWithImpl;
@useResult
$Res call({
 LoungeViewModel vm
});


$LoungeViewModelCopyWith<$Res> get vm;

}
/// @nodoc
class __$ViewModelCopyWithImpl<$Res>
    implements _$ViewModelCopyWith<$Res> {
  __$ViewModelCopyWithImpl(this._self, this._then);

  final _ViewModel _self;
  final $Res Function(_ViewModel) _then;

/// Create a copy of LoungeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? vm = null,}) {
  return _then(_ViewModel(
null == vm ? _self.vm : vm // ignore: cast_nullable_to_non_nullable
as LoungeViewModel,
  ));
}

/// Create a copy of LoungeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoungeViewModelCopyWith<$Res> get vm {
  
  return $LoungeViewModelCopyWith<$Res>(_self.vm, (value) {
    return _then(_self.copyWith(vm: value));
  });
}
}

/// @nodoc


class _Started implements LoungeState {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoungeState.started()';
}


}




/// @nodoc


class _Closed implements LoungeState {
  const _Closed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Closed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoungeState.closed()';
}


}




// dart format on
