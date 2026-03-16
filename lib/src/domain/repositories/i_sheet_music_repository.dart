import 'package:fpdart/fpdart.dart';
import '../entities/sheet_music.dart';
import '../entities/setlist.dart';
import '../failures/failure.dart';

abstract class ISheetMusicRepository {
  Future<Either<Failure, List<SheetMusic>>> getCatalog();
  Future<Either<Failure, List<Setlist>>> getUserSetlists(String userId);
}
