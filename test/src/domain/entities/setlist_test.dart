import 'package:flutter_test/flutter_test.dart';
import 'package:picado_fusa/src/domain/entities/setlist.dart';

void main() {
  group('Setlist entity', () {
    // --- Arrange shared fixtures ---
    const id = 'sl-001';
    const name = 'Setlist de Nadal';
    const userId = 'user-abc';
    const sheetMusicIds = ['sm-001', 'sm-002', 'sm-003'];

    const setlist = Setlist(
      id: id,
      name: name,
      userId: userId,
      sheetMusicIds: sheetMusicIds,
    );

    // -------------------------------------------------------------------------
    // Construction
    // -------------------------------------------------------------------------

    test('creates entity with required fields', () {
      // Assert
      expect(setlist.id, id);
      expect(setlist.name, name);
      expect(setlist.userId, userId);
      expect(setlist.sheetMusicIds, sheetMusicIds);
    });

    test('sheetMusicIds is a list', () {
      expect(setlist.sheetMusicIds, isA<List<String>>());
      expect(setlist.sheetMusicIds, hasLength(3));
    });

    // -------------------------------------------------------------------------
    // Equality
    // -------------------------------------------------------------------------

    test('two entities with same values are equal', () {
      // Arrange
      const other = Setlist(
        id: id,
        name: name,
        userId: userId,
        sheetMusicIds: sheetMusicIds,
      );

      // Assert
      expect(setlist, equals(other));
    });

    test('entities with different ids are not equal', () {
      // Arrange
      const other = Setlist(
        id: 'sl-999',
        name: name,
        userId: userId,
        sheetMusicIds: sheetMusicIds,
      );

      // Assert
      expect(setlist, isNot(equals(other)));
    });

    // -------------------------------------------------------------------------
    // copyWith
    // -------------------------------------------------------------------------

    test('copyWith creates a new entity with updated name', () {
      // Act
      final updated = setlist.copyWith(name: 'Setlist de Verán');

      // Assert
      expect(updated.id, id); // unchanged
      expect(updated.name, 'Setlist de Verán');
      expect(updated.sheetMusicIds, sheetMusicIds); // unchanged
    });

    test('copyWith with updated sheetMusicIds works correctly', () {
      // Act
      final updated = setlist.copyWith(sheetMusicIds: ['sm-010']);

      // Assert
      expect(updated.sheetMusicIds, hasLength(1));
      expect(updated.sheetMusicIds.first, 'sm-010');
    });

    // -------------------------------------------------------------------------
    // JSON serialization
    // -------------------------------------------------------------------------

    test('fromJson correctly deserialises a valid map', () {
      // Arrange
      final json = {
        'id': id,
        'name': name,
        'userId': userId,
        'sheetMusicIds': sheetMusicIds,
      };

      // Act
      final fromJson = Setlist.fromJson(json);

      // Assert
      expect(fromJson.id, id);
      expect(fromJson.name, name);
      expect(fromJson.userId, userId);
      expect(fromJson.sheetMusicIds, sheetMusicIds);
    });

    test('toJson serialises entity to a valid map', () {
      // Act
      final json = setlist.toJson();

      // Assert
      expect(json['id'], id);
      expect(json['name'], name);
      expect(json['userId'], userId);
      expect(json['sheetMusicIds'], sheetMusicIds);
    });
  });
}
