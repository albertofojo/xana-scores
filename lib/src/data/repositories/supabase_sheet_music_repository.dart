import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/setlist.dart';
import '../../domain/entities/sheet_music.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/i_sheet_music_repository.dart';
import '../models/setlist_dto.dart';
import '../models/sheet_music_dto.dart';

class SupabaseSheetMusicRepository implements ISheetMusicRepository {
  final SupabaseClient _supabase;
  final FirebaseAuth _firebaseAuth;

  SupabaseSheetMusicRepository({
    required SupabaseClient supabase,
    required FirebaseAuth firebaseAuth,
  })  : _supabase = supabase,
        _firebaseAuth = firebaseAuth;

  @override
  Future<Either<Failure, List<SheetMusic>>> getCatalog() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return left(const Failure.serverError(message: 'User not authenticated'));
      }

      final response = await _supabase
          .from('songs')
          .select()
          .order('title');

      final list = (response as List)
          .map((json) => SheetMusicDto.fromJson(json).toDomain())
          .toList();

      return right(list);
    } catch (e) {
      return left(Failure.databaseError(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Setlist>>> getUserSetlists(String userId) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null || user.uid != userId) {
        return left(const Failure.serverError(message: 'Unauthorized access'));
      }

      final response = await _supabase
          .from('setlists')
          .select()
          .eq('user_id', userId)
          .order('name');

      final list = (response as List)
          .map((json) => SetlistDto.fromJson(json).toDomain())
          .toList();

      return right(list);
    } catch (e) {
      return left(Failure.databaseError(message: e.toString()));
    }
  }
}
