import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';
import 'sheet_music_state.dart';

final sheetMusicNotifierProvider =
    NotifierProvider<SheetMusicNotifier, SheetMusicState>(() {
  return SheetMusicNotifier();
});

class SheetMusicNotifier extends Notifier<SheetMusicState> {
  @override
  SheetMusicState build() {
    return const SheetMusicState();
  }

  Future<void> loadCatalog({
    String? searchQuery,
    String? genreId,
    String? authorId,
  }) async {
    state = state.copyWith(isLoading: true, failure: null);

    final repository = ref.read(sheetMusicRepositoryProvider);
    final result = await repository.getCatalog(
      searchQuery: searchQuery,
      genreId: genreId,
      authorId: authorId,
    );

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, failure: failure),
      (catalog) => state = state.copyWith(isLoading: false, catalog: catalog),
    );
  }
}
