import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/setlist.dart';

part 'setlist_dto.freezed.dart';
part 'setlist_dto.g.dart';

@freezed
abstract class SetlistDto with _$SetlistDto {
  const factory SetlistDto({
    required String id,
    required String name,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'sheet_music_ids') required List<String> sheetMusicIds,
  }) = _SetlistDto;

  const SetlistDto._();

  factory SetlistDto.fromJson(Map<String, dynamic> json) =>
      _$SetlistDtoFromJson(json);

  factory SetlistDto.fromDomain(Setlist domain) => SetlistDto(
        id: domain.id,
        name: domain.name,
        userId: domain.userId,
        sheetMusicIds: domain.sheetMusicIds,
      );
}

extension SetlistDtoX on SetlistDto {
  Setlist toDomain() => Setlist(
        id: id,
        name: name,
        userId: userId,
        sheetMusicIds: sheetMusicIds,
      );
}
