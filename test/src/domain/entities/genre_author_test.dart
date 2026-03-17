import 'package:flutter_test/flutter_test.dart';
import 'package:picado_fusa/src/domain/entities/genre.dart';
import 'package:picado_fusa/src/domain/entities/author.dart';

void main() {
  // ---------------------------------------------------------------------------
  // Genre
  // ---------------------------------------------------------------------------
  group('Genre entity', () {
    const id = 'genre-01';
    const name = 'Muiñeira';

    const genre = Genre(id: id, name: name);

    test('creates entity with required fields', () {
      expect(genre.id, id);
      expect(genre.name, name);
    });

    test('two genres with same values are equal', () {
      const other = Genre(id: id, name: name);
      expect(genre, equals(other));
    });

    test('genres with different ids are not equal', () {
      const other = Genre(id: 'genre-99', name: name);
      expect(genre, isNot(equals(other)));
    });

    test('fromJson deserialises correctly', () {
      // Arrange
      final json = {'id': id, 'name': name};

      // Act
      final fromJson = Genre.fromJson(json);

      // Assert
      expect(fromJson.id, id);
      expect(fromJson.name, name);
    });

    test('toJson serialises correctly', () {
      // Act
      final json = genre.toJson();

      // Assert
      expect(json['id'], id);
      expect(json['name'], name);
    });

    test('copyWith updates name', () {
      // Act
      final updated = genre.copyWith(name: 'Foliada');

      // Assert
      expect(updated.id, id);
      expect(updated.name, 'Foliada');
    });
  });

  // ---------------------------------------------------------------------------
  // Author
  // ---------------------------------------------------------------------------
  group('Author entity', () {
    const id = 'author-01';
    const name = 'Xan Cariño';

    const author = Author(id: id, name: name);

    test('creates entity with required fields', () {
      expect(author.id, id);
      expect(author.name, name);
    });

    test('two authors with same values are equal', () {
      const other = Author(id: id, name: name);
      expect(author, equals(other));
    });

    test('authors with different ids are not equal', () {
      const other = Author(id: 'author-99', name: name);
      expect(author, isNot(equals(other)));
    });

    test('fromJson deserialises correctly', () {
      // Arrange
      final json = {'id': id, 'name': name};

      // Act
      final fromJson = Author.fromJson(json);

      // Assert
      expect(fromJson.id, id);
      expect(fromJson.name, name);
    });

    test('toJson serialises correctly', () {
      // Act
      final json = author.toJson();

      // Assert
      expect(json['id'], id);
      expect(json['name'], name);
    });

    test('copyWith updates name', () {
      // Act
      final updated = author.copyWith(name: 'Novo Nome');

      // Assert
      expect(updated.id, id);
      expect(updated.name, 'Novo Nome');
    });
  });
}
