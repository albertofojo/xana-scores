import 'genre.dart';
import 'author.dart';

class Song {
  final String id;
  final String title;
  final String? genreId;
  final String? authorId;
  final String? timeSignature;
  final String? keySignature;
  final String? musicxmlPath;
  final String? pdfPath;
  final int difficultyLevel;
  final Genre? genre;
  final Author? author;

  Song({
    required this.id,
    required this.title,
    this.genreId,
    this.authorId,
    this.timeSignature,
    this.keySignature,
    this.musicxmlPath,
    this.pdfPath,
    this.difficultyLevel = 1,
    this.genre,
    this.author,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      id: json['id'],
      title: json['title'],
      genreId: json['genre_id'],
      authorId: json['author_id'],
      timeSignature: json['time_signature'],
      keySignature: json['key_signature'],
      musicxmlPath: json['musicxml_path'],
      pdfPath: json['pdf_path'],
      difficultyLevel: json['difficulty_level'] ?? 1,
      genre: json['genres'] != null ? Genre.fromJson(json['genres']) : null,
      author: json['authors_compilers'] != null 
          ? Author.fromJson(json['authors_compilers']) 
          : null,
    );
  }
}
