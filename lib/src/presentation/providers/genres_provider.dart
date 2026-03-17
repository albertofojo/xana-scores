import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';
import '../../domain/entities/genre.dart';

final genresProvider = FutureProvider<List<Genre>>((ref) async {
  final repository = ref.watch(sheetMusicRepositoryProvider);
  final result = await repository.getGenres();
  return result.fold(
    (failure) => throw failure,
    (genres) => genres,
  );
});
