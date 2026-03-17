import 'package:fpdart/fpdart.dart';
import '../entities/sheet_music.dart';
import '../entities/setlist.dart';
import '../entities/genre.dart';
import '../entities/author.dart';
import '../failures/failure.dart';

abstract class ISheetMusicRepository {
  Future<Either<Failure, List<SheetMusic>>> getCatalog({
    String? searchQuery,
    String? genreId,
    String? authorId,
  });
  Future<Either<Failure, List<Setlist>>> getUserSetlists(String userId);
  Future<Either<Failure, List<Genre>>> getGenres();
  Future<Either<Failure, List<Author>>> getAuthors();
  Future<Either<Failure, String>> getContent(String path);
  Future<Either<Failure, String>> getSoundFont();
  String getDownloadUrl(String path);
}
