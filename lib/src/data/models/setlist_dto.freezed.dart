// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setlist_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SetlistDto {

 String get id; String get name;@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'sheet_music_ids') List<String> get sheetMusicIds;
/// Create a copy of SetlistDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetlistDtoCopyWith<SetlistDto> get copyWith => _$SetlistDtoCopyWithImpl<SetlistDto>(this as SetlistDto, _$identity);

  /// Serializes this SetlistDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetlistDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.sheetMusicIds, sheetMusicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,const DeepCollectionEquality().hash(sheetMusicIds));

@override
String toString() {
  return 'SetlistDto(id: $id, name: $name, userId: $userId, sheetMusicIds: $sheetMusicIds)';
}


}

/// @nodoc
abstract mixin class $SetlistDtoCopyWith<$Res>  {
  factory $SetlistDtoCopyWith(SetlistDto value, $Res Function(SetlistDto) _then) = _$SetlistDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'sheet_music_ids') List<String> sheetMusicIds
});




}
/// @nodoc
class _$SetlistDtoCopyWithImpl<$Res>
    implements $SetlistDtoCopyWith<$Res> {
  _$SetlistDtoCopyWithImpl(this._self, this._then);

  final SetlistDto _self;
  final $Res Function(SetlistDto) _then;

/// Create a copy of SetlistDto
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


/// Adds pattern-matching-related methods to [SetlistDto].
extension SetlistDtoPatterns on SetlistDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetlistDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetlistDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetlistDto value)  $default,){
final _that = this;
switch (_that) {
case _SetlistDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetlistDto value)?  $default,){
final _that = this;
switch (_that) {
case _SetlistDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'sheet_music_ids')  List<String> sheetMusicIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetlistDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'sheet_music_ids')  List<String> sheetMusicIds)  $default,) {final _that = this;
switch (_that) {
case _SetlistDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'sheet_music_ids')  List<String> sheetMusicIds)?  $default,) {final _that = this;
switch (_that) {
case _SetlistDto() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.sheetMusicIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SetlistDto extends SetlistDto {
  const _SetlistDto({required this.id, required this.name, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'sheet_music_ids') required final  List<String> sheetMusicIds}): _sheetMusicIds = sheetMusicIds,super._();
  factory _SetlistDto.fromJson(Map<String, dynamic> json) => _$SetlistDtoFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'user_id') final  String userId;
 final  List<String> _sheetMusicIds;
@override@JsonKey(name: 'sheet_music_ids') List<String> get sheetMusicIds {
  if (_sheetMusicIds is EqualUnmodifiableListView) return _sheetMusicIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sheetMusicIds);
}


/// Create a copy of SetlistDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetlistDtoCopyWith<_SetlistDto> get copyWith => __$SetlistDtoCopyWithImpl<_SetlistDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SetlistDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetlistDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other._sheetMusicIds, _sheetMusicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,const DeepCollectionEquality().hash(_sheetMusicIds));

@override
String toString() {
  return 'SetlistDto(id: $id, name: $name, userId: $userId, sheetMusicIds: $sheetMusicIds)';
}


}

/// @nodoc
abstract mixin class _$SetlistDtoCopyWith<$Res> implements $SetlistDtoCopyWith<$Res> {
  factory _$SetlistDtoCopyWith(_SetlistDto value, $Res Function(_SetlistDto) _then) = __$SetlistDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'sheet_music_ids') List<String> sheetMusicIds
});




}
/// @nodoc
class __$SetlistDtoCopyWithImpl<$Res>
    implements _$SetlistDtoCopyWith<$Res> {
  __$SetlistDtoCopyWithImpl(this._self, this._then);

  final _SetlistDto _self;
  final $Res Function(_SetlistDto) _then;

/// Create a copy of SetlistDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? userId = null,Object? sheetMusicIds = null,}) {
  return _then(_SetlistDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,sheetMusicIds: null == sheetMusicIds ? _self._sheetMusicIds : sheetMusicIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
