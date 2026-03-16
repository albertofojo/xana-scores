import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/sheet_music.dart';

part 'sheet_music_dto.freezed.dart';
part 'sheet_music_dto.g.dart';

@freezed
abstract class SheetMusicDto with _$SheetMusicDto {
  const factory SheetMusicDto({
    required String id,
    required String title,
    @JsonKey(name: 'genre_id') required String genreId,
    @JsonKey(name: 'author_id') required String authorId,
    @JsonKey(name: 'musicxml_path') required String musicxmlPath,
    @JsonKey(name: 'pdf_path') required String pdfPath,
  }) = _SheetMusicDto;

  const SheetMusicDto._();

  factory SheetMusicDto.fromJson(Map<String, dynamic> json) =>
      _$SheetMusicDtoFromJson(json);

  factory SheetMusicDto.fromDomain(SheetMusic domain) => SheetMusicDto(
        id: domain.id,
        title: domain.title,
        genreId: domain.genreId,
        authorId: domain.authorId,
        musicxmlPath: domain.musicxmlPath,
        pdfPath: domain.pdfPath,
      );
}

extension SheetMusicDtoX on SheetMusicDto {
  SheetMusic toDomain() => SheetMusic(
        id: id,
        title: title,
        genreId: genreId,
        authorId: authorId,
        musicxmlPath: musicxmlPath,
        pdfPath: pdfPath,
      );
}
