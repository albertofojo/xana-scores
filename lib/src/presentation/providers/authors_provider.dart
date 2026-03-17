import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/providers.dart';
import '../../domain/entities/author.dart';

final authorsProvider = FutureProvider<List<Author>>((ref) async {
  final repository = ref.watch(sheetMusicRepositoryProvider);
  final result = await repository.getAuthors();
  return result.fold(
    (failure) => throw failure,
    (authors) => authors,
  );
});
