import 'package:freezed_annotation/freezed_annotation.dart';

part 'sheet_music.freezed.dart';
part 'sheet_music.g.dart';

@freezed
abstract class SheetMusic with _$SheetMusic {
  const factory SheetMusic({
    required String id,
    required String title,
    required String genreId,
    required String authorId,
    required String musicxmlPath,
    required String pdfPath,
    String? authorName,
    String? genreName,
  }) = _SheetMusic;

  factory SheetMusic.fromJson(Map<String, dynamic> json) =>
      _$SheetMusicFromJson(json);
}
