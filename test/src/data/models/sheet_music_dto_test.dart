import 'package:flutter_test/flutter_test.dart';
import 'package:picado_fusa/src/data/models/sheet_music_dto.dart';

void main() {
  group('SheetMusicDto', () {
    // --- Arrange shared test data ---
    final baseJson = {
      'id': 'sm-001',
      'title': 'Alborada',
      'genre_id': 'genre-01',
      'author_id': 'author-01',
      'musicxml_path': 'songs/alborada.xml',
      'pdf_path': 'songs/alborada.pdf',
    };

    // -------------------------------------------------------------------------
    // fromJson – flat (no joins)
    // -------------------------------------------------------------------------

    test('fromJson maps flat JSON correctly', () {
      // Act
      final dto = SheetMusicDto.fromJson(baseJson);

      // Assert
      expect(dto.id, 'sm-001');
      expect(dto.title, 'Alborada');
      expect(dto.genreId, 'genre-01');
      expect(dto.authorId, 'author-01');
      expect(dto.musicxmlPath, 'songs/alborada.xml');
      expect(dto.pdfPath, 'songs/alborada.pdf');
    });

    test('fromJson produces null authorName and genreName when joins absent', () {
      // Act
      final dto = SheetMusicDto.fromJson(baseJson);

      // Assert
      expect(dto.authorName, isNull);
      expect(dto.genreName, isNull);
    });

    // -------------------------------------------------------------------------
    // fromJson – with joined table data (Supabase select with join)
    // -------------------------------------------------------------------------

    test('fromJson resolves authorName from joined authors_compilers map', () {
      // Arrange
      final json = {
        ...baseJson,
        'authors_compilers': {'id': 'author-01', 'name': 'Xan Cariño'},
      };

      // Act
      final dto = SheetMusicDto.fromJson(json);

      // Assert
      expect(dto.authorName, 'Xan Cariño');
    });

    test('fromJson resolves genreName from joined genres map', () {
      // Arrange
      final json = {
        ...baseJson,
        'genres': {'id': 'genre-01', 'name': 'Muiñeira'},
      };

      // Act
      final dto = SheetMusicDto.fromJson(json);

      // Assert
      expect(dto.genreName, 'Muiñeira');
    });

    test('fromJson resolves both names when both joins present', () {
      // Arrange
      final json = {
        ...baseJson,
        'authors_compilers': {'id': 'author-01', 'name': 'Xan Cariño'},
        'genres': {'id': 'genre-01', 'name': 'Muiñeira'},
      };

      // Act
      final dto = SheetMusicDto.fromJson(json);

      // Assert
      expect(dto.authorName, 'Xan Cariño');
      expect(dto.genreName, 'Muiñeira');
    });

    test('fromJson handles null join values gracefully (non-Map)', () {
      // Arrange
      final json = {
        ...baseJson,
        'authors_compilers': null,
        'genres': null,
      };

      // Act
      final dto = SheetMusicDto.fromJson(json);

      // Assert – should not throw; names stay null
      expect(dto.authorName, isNull);
      expect(dto.genreName, isNull);
    });

    // -------------------------------------------------------------------------
    // toDomain
    // -------------------------------------------------------------------------

    test('toDomain maps all fields to SheetMusic entity', () {
      // Arrange
      final json = {
        ...baseJson,
        'authors_compilers': {'id': 'author-01', 'name': 'Compositor'},
        'genres': {'id': 'genre-01', 'name': 'Jota'},
      };
      final dto = SheetMusicDto.fromJson(json);

      // Act
      final domain = dto.toDomain();

      // Assert
      expect(domain.id, dto.id);
      expect(domain.title, dto.title);
      expect(domain.genreId, dto.genreId);
      expect(domain.authorId, dto.authorId);
      expect(domain.musicxmlPath, dto.musicxmlPath);
      expect(domain.pdfPath, dto.pdfPath);
      expect(domain.authorName, 'Compositor');
      expect(domain.genreName, 'Jota');
    });

    // -------------------------------------------------------------------------
    // toJson
    // -------------------------------------------------------------------------

    test('toJson excludes joined fields (only DB columns)', () {
      // Arrange
      final dto = SheetMusicDto.fromJson({
        ...baseJson,
        'authors_compilers': {'name': 'Compositor'},
      });

      // Act
      final json = dto.toJson();

      // Assert – join fields should NOT appear in output
      expect(json.containsKey('authors_compilers'), isFalse);
      expect(json.containsKey('genres'), isFalse);
      expect(json['id'], 'sm-001');
      expect(json['genre_id'], 'genre-01');
      expect(json['musicxml_path'], 'songs/alborada.xml');
    });
  });
}
