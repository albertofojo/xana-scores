// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setlist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SetlistDto _$SetlistDtoFromJson(Map<String, dynamic> json) => _SetlistDto(
  id: json['id'] as String,
  name: json['name'] as String,
  userId: json['user_id'] as String,
  sheetMusicIds: (json['sheet_music_ids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$SetlistDtoToJson(_SetlistDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'user_id': instance.userId,
      'sheet_music_ids': instance.sheetMusicIds,
    };
