// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_music.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SheetMusic {

 String get id; String get title; String get genreId; String get authorId; String get musicxmlPath; String get pdfPath; String? get authorName; String? get genreName;
/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SheetMusicCopyWith<SheetMusic> get copyWith => _$SheetMusicCopyWithImpl<SheetMusic>(this as SheetMusic, _$identity);

  /// Serializes this SheetMusic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusic&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.musicxmlPath, musicxmlPath) || other.musicxmlPath == musicxmlPath)&&(identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.genreName, genreName) || other.genreName == genreName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,genreId,authorId,musicxmlPath,pdfPath,authorName,genreName);

@override
String toString() {
  return 'SheetMusic(id: $id, title: $title, genreId: $genreId, authorId: $authorId, musicxmlPath: $musicxmlPath, pdfPath: $pdfPath, authorName: $authorName, genreName: $genreName)';
}


}

/// @nodoc
abstract mixin class $SheetMusicCopyWith<$Res>  {
  factory $SheetMusicCopyWith(SheetMusic value, $Res Function(SheetMusic) _then) = _$SheetMusicCopyWithImpl;
@useResult
$Res call({
 String id, String title, String genreId, String authorId, String musicxmlPath, String pdfPath, String? authorName, String? genreName
});




}
/// @nodoc
class _$SheetMusicCopyWithImpl<$Res>
    implements $SheetMusicCopyWith<$Res> {
  _$SheetMusicCopyWithImpl(this._self, this._then);

  final SheetMusic _self;
  final $Res Function(SheetMusic) _then;

/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? genreId = null,Object? authorId = null,Object? musicxmlPath = null,Object? pdfPath = null,Object? authorName = freezed,Object? genreName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,genreId: null == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,musicxmlPath: null == musicxmlPath ? _self.musicxmlPath : musicxmlPath // ignore: cast_nullable_to_non_nullable
as String,pdfPath: null == pdfPath ? _self.pdfPath : pdfPath // ignore: cast_nullable_to_non_nullable
as String,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,genreName: freezed == genreName ? _self.genreName : genreName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SheetMusic].
extension SheetMusicPatterns on SheetMusic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SheetMusic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SheetMusic value)  $default,){
final _that = this;
switch (_that) {
case _SheetMusic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SheetMusic value)?  $default,){
final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String genreId,  String authorId,  String musicxmlPath,  String pdfPath,  String? authorName,  String? genreName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath,_that.authorName,_that.genreName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String genreId,  String authorId,  String musicxmlPath,  String pdfPath,  String? authorName,  String? genreName)  $default,) {final _that = this;
switch (_that) {
case _SheetMusic():
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath,_that.authorName,_that.genreName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String genreId,  String authorId,  String musicxmlPath,  String pdfPath,  String? authorName,  String? genreName)?  $default,) {final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
return $default(_that.id,_that.title,_that.genreId,_that.authorId,_that.musicxmlPath,_that.pdfPath,_that.authorName,_that.genreName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SheetMusic implements SheetMusic {
  const _SheetMusic({required this.id, required this.title, required this.genreId, required this.authorId, required this.musicxmlPath, required this.pdfPath, this.authorName, this.genreName});
  factory _SheetMusic.fromJson(Map<String, dynamic> json) => _$SheetMusicFromJson(json);

@override final  String id;
@override final  String title;
@override final  String genreId;
@override final  String authorId;
@override final  String musicxmlPath;
@override final  String pdfPath;
@override final  String? authorName;
@override final  String? genreName;

/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SheetMusicCopyWith<_SheetMusic> get copyWith => __$SheetMusicCopyWithImpl<_SheetMusic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SheetMusicToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SheetMusic&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.musicxmlPath, musicxmlPath) || other.musicxmlPath == musicxmlPath)&&(identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.genreName, genreName) || other.genreName == genreName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,genreId,authorId,musicxmlPath,pdfPath,authorName,genreName);

@override
String toString() {
  return 'SheetMusic(id: $id, title: $title, genreId: $genreId, authorId: $authorId, musicxmlPath: $musicxmlPath, pdfPath: $pdfPath, authorName: $authorName, genreName: $genreName)';
}


}

/// @nodoc
abstract mixin class _$SheetMusicCopyWith<$Res> implements $SheetMusicCopyWith<$Res> {
  factory _$SheetMusicCopyWith(_SheetMusic value, $Res Function(_SheetMusic) _then) = __$SheetMusicCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String genreId, String authorId, String musicxmlPath, String pdfPath, String? authorName, String? genreName
});




}
/// @nodoc
class __$SheetMusicCopyWithImpl<$Res>
    implements _$SheetMusicCopyWith<$Res> {
  __$SheetMusicCopyWithImpl(this._self, this._then);

  final _SheetMusic _self;
  final $Res Function(_SheetMusic) _then;

/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? genreId = null,Object? authorId = null,Object? musicxmlPath = null,Object? pdfPath = null,Object? authorName = freezed,Object? genreName = freezed,}) {
  return _then(_SheetMusic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,genreId: null == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,musicxmlPath: null == musicxmlPath ? _self.musicxmlPath : musicxmlPath // ignore: cast_nullable_to_non_nullable
as String,pdfPath: null == pdfPath ? _self.pdfPath : pdfPath // ignore: cast_nullable_to_non_nullable
as String,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,genreName: freezed == genreName ? _self.genreName : genreName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
