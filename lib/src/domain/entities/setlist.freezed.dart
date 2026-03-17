// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Setlist {

 String get id; String get name; String get userId; List<String> get sheetMusicIds;
/// Create a copy of Setlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetlistCopyWith<Setlist> get copyWith => _$SetlistCopyWithImpl<Setlist>(this as Setlist, _$identity);

  /// Serializes this Setlist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Setlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.sheetMusicIds, sheetMusicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,const DeepCollectionEquality().hash(sheetMusicIds));

@override
String toString() {
  return 'Setlist(id: $id, name: $name, userId: $userId, sheetMusicIds: $sheetMusicIds)';
}


}

/// @nodoc
abstract mixin class $SetlistCopyWith<$Res>  {
  factory $SetlistCopyWith(Setlist value, $Res Function(Setlist) _then) = _$SetlistCopyWithImpl;
@useResult
$Res call({
 String id, String name, String userId, List<String> sheetMusicIds
});




}
/// @nodoc
class _$SetlistCopyWithImpl<$Res>
    implements $SetlistCopyWith<$Res> {
  _$SetlistCopyWithImpl(this._self, this._then);

  final Setlist _self;
  final $Res Function(Setlist) _then;

/// Create a copy of Setlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? userId = null,Object? sheetMusicIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,sheetMusicIds: null == sheetMusicIds ? _self.sheetMusicIds : sheetMusicIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Setlist].
extension SetlistPatterns on Setlist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Setlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Setlist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Setlist value)  $default,){
final _that = this;
switch (_that) {
case _Setlist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Setlist value)?  $default,){
final _that = this;
switch (_that) {
case _Setlist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String userId,  List<String> sheetMusicIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Setlist() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.sheetMusicIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String userId,  List<String> sheetMusicIds)  $default,) {final _that = this;
switch (_that) {
case _Setlist():
return $default(_that.id,_that.name,_that.userId,_that.sheetMusicIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String userId,  List<String> sheetMusicIds)?  $default,) {final _that = this;
switch (_that) {
case _Setlist() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.sheetMusicIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Setlist implements Setlist {
  const _Setlist({required this.id, required this.name, required this.userId, required final  List<String> sheetMusicIds}): _sheetMusicIds = sheetMusicIds;
  factory _Setlist.fromJson(Map<String, dynamic> json) => _$SetlistFromJson(json);

@override final  String id;
@override final  String name;
@override final  String userId;
 final  List<String> _sheetMusicIds;
@override List<String> get sheetMusicIds {
  if (_sheetMusicIds is EqualUnmodifiableListView) return _sheetMusicIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sheetMusicIds);
}


/// Create a copy of Setlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetlistCopyWith<_Setlist> get copyWith => __$SetlistCopyWithImpl<_Setlist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SetlistToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Setlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other._sheetMusicIds, _sheetMusicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,const DeepCollectionEquality().hash(_sheetMusicIds));

@override
String toString() {
  return 'Setlist(id: $id, name: $name, userId: $userId, sheetMusicIds: $sheetMusicIds)';
}


}

/// @nodoc
abstract mixin class _$SetlistCopyWith<$Res> implements $SetlistCopyWith<$Res> {
  factory _$SetlistCopyWith(_Setlist value, $Res Function(_Setlist) _then) = __$SetlistCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String userId, List<String> sheetMusicIds
});




}
/// @nodoc
class __$SetlistCopyWithImpl<$Res>
    implements _$SetlistCopyWith<$Res> {
  __$SetlistCopyWithImpl(this._self, this._then);

  final _Setlist _self;
  final $Res Function(_Setlist) _then;

/// Create a copy of Setlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? userId = null,Object? sheetMusicIds = null,}) {
  return _then(_Setlist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,sheetMusicIds: null == sheetMusicIds ? _self._sheetMusicIds : sheetMusicIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
