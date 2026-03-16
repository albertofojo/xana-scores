// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sheet_music_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SheetMusicDto _$SheetMusicDtoFromJson(Map<String, dynamic> json) =>
    _SheetMusicDto(
      id: json['id'] as String,
      title: json['title'] as String,
      genreId: json['genre_id'] as String,
      authorId: json['author_id'] as String,
      musicxmlPath: json['musicxml_path'] as String,
      pdfPath: json['pdf_path'] as String,
    );

Map<String, dynamic> _$SheetMusicDtoToJson(_SheetMusicDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'genre_id': instance.genreId,
      'author_id': instance.authorId,
      'musicxml_path': instance.musicxmlPath,
      'pdf_path': instance.pdfPath,
    };
