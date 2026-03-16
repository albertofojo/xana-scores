// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_music_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SheetMusicDto {

 String get id; String get title;@JsonKey(name: 'genre_id') String get genreId;@JsonKey(name: 'author_id') String get authorId;@JsonKey(name: 'musicxml_path') String get musicxmlPath;@JsonKey(name: 'pdf_path') String get pdfPath;
/// Create a copy of SheetMusicDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SheetMusicDtoCopyWith<SheetMusicDto> get copyWith => _$SheetMusicDtoCopyWithImpl<SheetMusicDto>(this as SheetMusicDto, _$identity);

  /// Serializes this SheetMusicDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusicDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.musicxmlPath, musicxmlPath) || other.musicxmlPath == musicxmlPath)&&(identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,genreId,authorId,musicxmlPath,pdfPath);

@override
String toString() {
  return 'SheetMusicDto(id: $id, title: $title, genreId: $genreId, authorId: $authorId, musicxmlPath: $musicxmlPath, pdfPath: $pdfPath)';
}


}

/// @nodoc
abstract mixin class $SheetMusicDtoCopyWith<$Res>  {
  factory $SheetMusicDtoCopyWith(SheetMusicDto value, $Res Function(SheetMusicDto) _then) = _$SheetMusicDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title,@JsonKey(name: 'genre_id') String genreId,@JsonKey(name: 'author_id') String authorId,@JsonKey(name: 'musicxml_path') String musicxmlPath,@JsonKey(name: 'pdf_path') String pdfPath
});




}
/// @nodoc
class _$SheetMusicDtoCopyWithImpl<$Res>
    implements $SheetMusicDtoCopyWith<$Res> {
  _$SheetMusicDtoCopyWithImpl(this._self, this._then);

  final SheetMusicDto _self;
  final $Res Function(SheetMusicDto) _then;

/// Create a copy of SheetMusicDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? genreId = null,Object? authorId = null,Object? musicxmlPath = null,Object? pdfPath = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,genreId: null == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,musicxmlPath: null == musicxmlPath ? _self.musicxmlPath : musicxmlPath // ignore: cast_nullable_to_non_nullable
as String,pdfPath: null == pdfPath ? _self.pdfPath : pdfPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SheetMusicDto].
extension SheetMusicDtoPatterns on SheetMusicDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SheetMusicDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SheetMusicDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SheetMusicDto value)  $default,){
final _that = this;
switch (_that) {
case _SheetMusicDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SheetMusicDto value)?  $default,){
final _that = this;
switch (_that) {
case _SheetMusicDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'genre_id')  String genreId, @JsonKey(name: 'author_id')  String authorId, @JsonKey(name: 'musicxml_path')  String musicxmlPath, @JsonKey(name: 'pdf_path')  String pdfPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SheetMusicDto() when $default != null:
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'genre_id')  String genreId, @JsonKey(name: 'author_id')  String authorId, @JsonKey(name: 'musicxml_path')  String musicxmlPath, @JsonKey(name: 'pdf_path')  String pdfPath)  $default,) {final _that = this;
switch (_that) {
case _SheetMusicDto():
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title, @JsonKey(name: 'genre_id')  String genreId, @JsonKey(name: 'author_id')  String authorId, @JsonKey(name: 'musicxml_path')  String musicxmlPath, @JsonKey(name: 'pdf_path')  String pdfPath)?  $default,) {final _that = this;
switch (_that) {
case _SheetMusicDto() when $default != null:
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SheetMusicDto extends SheetMusicDto {
  const _SheetMusicDto({required this.id, required this.title, @JsonKey(name: 'genre_id') required this.genreId, @JsonKey(name: 'author_id') required this.authorId, @JsonKey(name: 'musicxml_path') required this.musicxmlPath, @JsonKey(name: 'pdf_path') required this.pdfPath}): super._();
  factory _SheetMusicDto.fromJson(Map<String, dynamic> json) => _$SheetMusicDtoFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey(name: 'genre_id') final  String genreId;
@override@JsonKey(name: 'author_id') final  String authorId;
@override@JsonKey(name: 'musicxml_path') final  String musicxmlPath;
@override@JsonKey(name: 'pdf_path') final  String pdfPath;

/// Create a copy of SheetMusicDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SheetMusicDtoCopyWith<_SheetMusicDto> get copyWith => __$SheetMusicDtoCopyWithImpl<_SheetMusicDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SheetMusicDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SheetMusicDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.musicxmlPath, musicxmlPath) || other.musicxmlPath == musicxmlPath)&&(identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,genreId,authorId,musicxmlPath,pdfPath);

@override
String toString() {
  return 'SheetMusicDto(id: $id, title: $title, genreId: $genreId, authorId: $authorId, musicxmlPath: $musicxmlPath, pdfPath: $pdfPath)';
}


}

/// @nodoc
abstract mixin class _$SheetMusicDtoCopyWith<$Res> implements $SheetMusicDtoCopyWith<$Res> {
  factory _$SheetMusicDtoCopyWith(_SheetMusicDto value, $Res Function(_SheetMusicDto) _then) = __$SheetMusicDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title,@JsonKey(name: 'genre_id') String genreId,@JsonKey(name: 'author_id') String authorId,@JsonKey(name: 'musicxml_path') String musicxmlPath,@JsonKey(name: 'pdf_path') String pdfPath
});




}
/// @nodoc
class __$SheetMusicDtoCopyWithImpl<$Res>
    implements _$SheetMusicDtoCopyWith<$Res> {
  __$SheetMusicDtoCopyWithImpl(this._self, this._then);

  final _SheetMusicDto _self;
  final $Res Function(_SheetMusicDto) _then;

/// Create a copy of SheetMusicDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? genreId = null,Object? authorId = null,Object? musicxmlPath = null,Object? pdfPath = null,}) {
  return _then(_SheetMusicDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,genreId: null == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,musicxmlPath: null == musicxmlPath ? _self.musicxmlPath : musicxmlPath // ignore: cast_nullable_to_non_nullable
as String,pdfPath: null == pdfPath ? _self.pdfPath : pdfPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
