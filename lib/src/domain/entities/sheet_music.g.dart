// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sheet_music.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SheetMusic _$SheetMusicFromJson(Map<String, dynamic> json) => _SheetMusic(
  id: json['id'] as String,
  title: json['title'] as String,
  genreId: json['genreId'] as String,
  authorId: json['authorId'] as String,
  musicxmlPath: json['musicxmlPath'] as String,
  pdfPath: json['pdfPath'] as String,
  authorName: json['authorName'] as String?,
  genreName: json['genreName'] as String?,
);

Map<String, dynamic> _$SheetMusicToJson(_SheetMusic instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'genreId': instance.genreId,
      'authorId': instance.authorId,
      'musicxmlPath': instance.musicxmlPath,
      'pdfPath': instance.pdfPath,
      'authorName': instance.authorName,
      'genreName': instance.genreName,
    };
