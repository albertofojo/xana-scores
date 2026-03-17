// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_music_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SheetMusicState {

 List<SheetMusic> get catalog; bool get isLoading; Failure? get failure;
/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SheetMusicStateCopyWith<SheetMusicState> get copyWith => _$SheetMusicStateCopyWithImpl<SheetMusicState>(this as SheetMusicState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusicState&&const DeepCollectionEquality().equals(other.catalog, catalog)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(catalog),isLoading,failure);

@override
String toString() {
  return 'SheetMusicState(catalog: $catalog, isLoading: $isLoading, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SheetMusicStateCopyWith<$Res>  {
  factory $SheetMusicStateCopyWith(SheetMusicState value, $Res Function(SheetMusicState) _then) = _$SheetMusicStateCopyWithImpl;
@useResult
$Res call({
 List<SheetMusic> catalog, bool isLoading, Failure? failure
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$SheetMusicStateCopyWithImpl<$Res>
    implements $SheetMusicStateCopyWith<$Res> {
  _$SheetMusicStateCopyWithImpl(this._self, this._then);

  final SheetMusicState _self;
  final $Res Function(SheetMusicState) _then;

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? catalog = null,Object? isLoading = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<SheetMusic>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [SheetMusicState].
extension SheetMusicStatePatterns on SheetMusicState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SheetMusicState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SheetMusicState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SheetMusicState value)  $default,){
final _that = this;
switch (_that) {
case _SheetMusicState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SheetMusicState value)?  $default,){
final _that = this;
switch (_that) {
case _SheetMusicState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SheetMusic> catalog,  bool isLoading,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SheetMusicState() when $default != null:
return $default(_that.catalog,_that.isLoading,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SheetMusic> catalog,  bool isLoading,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _SheetMusicState():
return $default(_that.catalog,_that.isLoading,_that.failure);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SheetMusic> catalog,  bool isLoading,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _SheetMusicState() when $default != null:
return $default(_that.catalog,_that.isLoading,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _SheetMusicState implements SheetMusicState {
  const _SheetMusicState({final  List<SheetMusic> catalog = const [], this.isLoading = false, this.failure}): _catalog = catalog;
  

 final  List<SheetMusic> _catalog;
@override@JsonKey() List<SheetMusic> get catalog {
  if (_catalog is EqualUnmodifiableListView) return _catalog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_catalog);
}

@override@JsonKey() final  bool isLoading;
@override final  Failure? failure;

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SheetMusicStateCopyWith<_SheetMusicState> get copyWith => __$SheetMusicStateCopyWithImpl<_SheetMusicState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SheetMusicState&&const DeepCollectionEquality().equals(other._catalog, _catalog)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_catalog),isLoading,failure);

@override
String toString() {
  return 'SheetMusicState(catalog: $catalog, isLoading: $isLoading, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$SheetMusicStateCopyWith<$Res> implements $SheetMusicStateCopyWith<$Res> {
  factory _$SheetMusicStateCopyWith(_SheetMusicState value, $Res Function(_SheetMusicState) _then) = __$SheetMusicStateCopyWithImpl;
@override @useResult
$Res call({
 List<SheetMusic> catalog, bool isLoading, Failure? failure
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$SheetMusicStateCopyWithImpl<$Res>
    implements _$SheetMusicStateCopyWith<$Res> {
  __$SheetMusicStateCopyWithImpl(this._self, this._then);

  final _SheetMusicState _self;
  final $Res Function(_SheetMusicState) _then;

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? catalog = null,Object? isLoading = null,Object? failure = freezed,}) {
  return _then(_SheetMusicState(
catalog: null == catalog ? _self._catalog : catalog // ignore: cast_nullable_to_non_nullable
as List<SheetMusic>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
