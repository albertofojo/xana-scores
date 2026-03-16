// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Setlist _$SetlistFromJson(Map<String, dynamic> json) => _Setlist(
  id: json['id'] as String,
  name: json['name'] as String,
  userId: json['userId'] as String,
  sheetMusicIds: (json['sheetMusicIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$SetlistToJson(_Setlist instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'userId': instance.userId,
  'sheetMusicIds': instance.sheetMusicIds,
};
