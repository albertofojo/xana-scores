import '../../domain/entities/sheet_music.dart';

/// Data Transfer Object for SheetMusic, mapping Supabase JSON (including
/// optional joined tables) to the domain entity.
class SheetMusicDto {
  const SheetMusicDto({
    required this.id,
    required this.title,
    required this.genreId,
    required this.authorId,
    required this.musicxmlPath,
    required this.pdfPath,
    this.authorName,
    this.genreName,
  });

  final String id;
  final String title;
  final String? genreId;
  final String? authorId;
  final String musicxmlPath;
  final String pdfPath;
  final String? authorName;
  final String? genreName;

  factory SheetMusicDto.fromJson(Map<String, dynamic> json) {
    // Extract optional joined table data
    final authorData = json['authors_compilers'];
    final genreData = json['genres'];

    return SheetMusicDto(
      id: (json['id'] ?? '') as String,
      title: (json['title'] ?? '') as String,
      genreId: json['genre_id'] as String?,
      authorId: json['author_id'] as String?,
      musicxmlPath: (json['musicxml_path'] ?? '') as String,
      pdfPath: (json['pdf_path'] ?? '') as String,
      authorName: authorData is Map ? authorData['name'] as String? : null,
      genreName: genreData is Map ? genreData['name'] as String? : null,
    );
  }

  factory SheetMusicDto.fromDomain(SheetMusic domain) => SheetMusicDto(
        id: domain.id,
        title: domain.title,
        genreId: domain.genreId,
        authorId: domain.authorId,
        musicxmlPath: domain.musicxmlPath,
        pdfPath: domain.pdfPath,
        authorName: domain.authorName,
        genreName: domain.genreName,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'genre_id': genreId,
        'author_id': authorId,
        'musicxml_path': musicxmlPath,
        'pdf_path': pdfPath,
      };

  SheetMusic toDomain() => SheetMusic(
        id: id,
        title: title,
        genreId: genreId ?? '',
        authorId: authorId ?? '',
        musicxmlPath: musicxmlPath,
        pdfPath: pdfPath,
        authorName: authorName,
        genreName: genreName,
      );
}
