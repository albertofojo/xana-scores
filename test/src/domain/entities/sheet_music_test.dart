import 'package:flutter_test/flutter_test.dart';
import 'package:picado_fusa/src/domain/entities/sheet_music.dart';

void main() {
  group('SheetMusic entity', () {
    // --- Arrange shared fixtures ---
    const id = 'sm-001';
    const title = 'Muiñeira de Chantada';
    const genreId = 'genre-01';
    const authorId = 'author-01';
    const musicxmlPath = 'songs/muineira.xml';
    const pdfPath = 'songs/muineira.pdf';

    const sheetMusic = SheetMusic(
      id: id,
      title: title,
      genreId: genreId,
      authorId: authorId,
      musicxmlPath: musicxmlPath,
      pdfPath: pdfPath,
    );

    // -------------------------------------------------------------------------
    // Construction
    // -------------------------------------------------------------------------

    test('creates entity with required fields', () {
      // Assert
      expect(sheetMusic.id, id);
      expect(sheetMusic.title, title);
      expect(sheetMusic.genreId, genreId);
      expect(sheetMusic.authorId, authorId);
      expect(sheetMusic.musicxmlPath, musicxmlPath);
      expect(sheetMusic.pdfPath, pdfPath);
    });

    test('optional authorName and genreName are null by default', () {
      // Assert
      expect(sheetMusic.authorName, isNull);
      expect(sheetMusic.genreName, isNull);
    });

    test('optional names are preserved when provided', () {
      // Arrange
      const withNames = SheetMusic(
        id: id,
        title: title,
        genreId: genreId,
        authorId: authorId,
        musicxmlPath: musicxmlPath,
        pdfPath: pdfPath,
        authorName: 'Xan Cariño',
        genreName: 'Muiñeira',
      );

      // Assert
      expect(withNames.authorName, 'Xan Cariño');
      expect(withNames.genreName, 'Muiñeira');
    });

    // -------------------------------------------------------------------------
    // Equality (freezed value equality)
    // -------------------------------------------------------------------------

    test('two entities with same values are equal', () {
      // Arrange
      const other = SheetMusic(
        id: id,
        title: title,
        genreId: genreId,
        authorId: authorId,
        musicxmlPath: musicxmlPath,
        pdfPath: pdfPath,
      );

      // Act & Assert
      expect(sheetMusic, equals(other));
    });

    test('entities with different ids are not equal', () {
      // Arrange
      const other = SheetMusic(
        id: 'sm-999',
        title: title,
        genreId: genreId,
        authorId: authorId,
        musicxmlPath: musicxmlPath,
        pdfPath: pdfPath,
      );

      // Assert
      expect(sheetMusic, isNot(equals(other)));
    });

    // -------------------------------------------------------------------------
    // copyWith
    // -------------------------------------------------------------------------

    test('copyWith creates a new entity with updated fields', () {
      // Act
      final updated = sheetMusic.copyWith(
        title: 'Foliada',
        authorName: 'Novo Autor',
      );

      // Assert
      expect(updated.id, id); // unchanged
      expect(updated.title, 'Foliada');
      expect(updated.authorName, 'Novo Autor');
    });

    // -------------------------------------------------------------------------
    // JSON serialization
    // -------------------------------------------------------------------------

    test('fromJson correctly deserialises a valid map', () {
      // Arrange
      final json = {
        'id': id,
        'title': title,
        'genreId': genreId,
        'authorId': authorId,
        'musicxmlPath': musicxmlPath,
        'pdfPath': pdfPath,
      };

      // Act
      final fromJson = SheetMusic.fromJson(json);

      // Assert
      expect(fromJson.id, id);
      expect(fromJson.title, title);
      expect(fromJson.genreId, genreId);
      expect(fromJson.authorId, authorId);
      expect(fromJson.musicxmlPath, musicxmlPath);
      expect(fromJson.pdfPath, pdfPath);
    });

    test('toJson serialises entity to a valid map', () {
      // Act
      final json = sheetMusic.toJson();

      // Assert
      expect(json['id'], id);
      expect(json['title'], title);
      expect(json['genreId'], genreId);
      expect(json['authorId'], authorId);
      expect(json['musicxmlPath'], musicxmlPath);
      expect(json['pdfPath'], pdfPath);
    });
  });
}
