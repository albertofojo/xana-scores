import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:picado_fusa/src/core/providers/providers.dart';
import 'package:picado_fusa/src/domain/entities/sheet_music.dart';
import 'package:picado_fusa/src/domain/failures/failure.dart';
import 'package:picado_fusa/src/domain/repositories/i_sheet_music_repository.dart';
import 'package:picado_fusa/src/presentation/providers/sheet_music_notifier.dart';
import 'package:picado_fusa/src/presentation/providers/sheet_music_state.dart';

// ---------------------------------------------------------------------------
// Mock
// ---------------------------------------------------------------------------

class MockSheetMusicRepository extends Mock implements ISheetMusicRepository {}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

const _testSong = SheetMusic(
  id: 'sm-001',
  title: 'Alborada',
  genreId: 'genre-01',
  authorId: 'author-01',
  musicxmlPath: 'songs/alborada.xml',
  pdfPath: 'songs/alborada.pdf',
);

ProviderContainer _makeContainer(ISheetMusicRepository repo) {
  return ProviderContainer(
    overrides: [
      sheetMusicRepositoryProvider.overrideWithValue(repo),
    ],
  );
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late MockSheetMusicRepository mockRepo;

  setUp(() {
    mockRepo = MockSheetMusicRepository();
  });

  // -------------------------------------------------------------------------
  // Initial state
  // -------------------------------------------------------------------------

  group('SheetMusicNotifier – initial state', () {
    test('starts with empty catalog, not loading, no failure', () {
      // Arrange
      final container = _makeContainer(mockRepo);
      addTearDown(container.dispose);

      // Act
      final state = container.read(sheetMusicNotifierProvider);

      // Assert
      expect(state.catalog, isEmpty);
      expect(state.isLoading, isFalse);
      expect(state.failure, isNull);
    });
  });

  // -------------------------------------------------------------------------
  // loadCatalog – success path
  // -------------------------------------------------------------------------

  group('SheetMusicNotifier – loadCatalog success', () {
    test('emits loading then catalog on success', () async {
      // Arrange
      when(
        () => mockRepo.getCatalog(
          searchQuery: any(named: 'searchQuery'),
          genreId: any(named: 'genreId'),
          authorId: any(named: 'authorId'),
        ),
      ).thenAnswer((_) async => Right([_testSong]));

      final container = _makeContainer(mockRepo);
      addTearDown(container.dispose);

      final states = <SheetMusicState>[];
      container.listen(
        sheetMusicNotifierProvider,
        (_, next) => states.add(next),
        fireImmediately: true,
      );

      // Act
      await container
          .read(sheetMusicNotifierProvider.notifier)
          .loadCatalog();

      // Assert – states: initial, loading, success
      expect(states.length, 3);
      expect(states[0].isLoading, isFalse); // initial
      expect(states[1].isLoading, isTrue);  // loading
      expect(states[2].isLoading, isFalse); // done
      expect(states[2].catalog, hasLength(1));
      expect(states[2].catalog.first.title, 'Alborada');
      expect(states[2].failure, isNull);
    });

    test('filters by genreId when provided', () async {
      // Arrange
      when(
        () => mockRepo.getCatalog(
          searchQuery: any(named: 'searchQuery'),
          genreId: 'genre-01',
          authorId: any(named: 'authorId'),
        ),
      ).thenAnswer((_) async => Right([_testSong]));

      final container = _makeContainer(mockRepo);
      addTearDown(container.dispose);

      // Act
      await container
          .read(sheetMusicNotifierProvider.notifier)
          .loadCatalog(genreId: 'genre-01');

      // Assert
      final state = container.read(sheetMusicNotifierProvider);
      expect(state.catalog, hasLength(1));

      verify(
        () => mockRepo.getCatalog(
          searchQuery: any(named: 'searchQuery'),
          genreId: 'genre-01',
          authorId: any(named: 'authorId'),
        ),
      ).called(1);
    });
  });

  // -------------------------------------------------------------------------
  // loadCatalog – failure path
  // -------------------------------------------------------------------------

  group('SheetMusicNotifier – loadCatalog failure', () {
    test('emits failure and clears catalog on server error', () async {
      // Arrange
      const failure = Failure.serverError(message: 'Timeout');
      when(
        () => mockRepo.getCatalog(
          searchQuery: any(named: 'searchQuery'),
          genreId: any(named: 'genreId'),
          authorId: any(named: 'authorId'),
        ),
      ).thenAnswer((_) async => const Left(failure));

      final container = _makeContainer(mockRepo);
      addTearDown(container.dispose);

      // Act
      await container
          .read(sheetMusicNotifierProvider.notifier)
          .loadCatalog();

      // Assert
      final state = container.read(sheetMusicNotifierProvider);
      expect(state.isLoading, isFalse);
      expect(state.catalog, isEmpty);
      expect(state.failure, isNotNull);
      expect(state.failure, isA<ServerFailure>());
    });
  });
}
