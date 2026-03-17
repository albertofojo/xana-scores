import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/setlist.dart';
import '../../domain/entities/sheet_music.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/i_sheet_music_repository.dart';
import '../../domain/entities/genre.dart';
import '../../domain/entities/author.dart';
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
  Future<Either<Failure, List<SheetMusic>>> getCatalog({
    String? searchQuery,
    String? genreId,
    String? authorId,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return left(const Failure.serverError(message: 'User not authenticated'));
      }

      var query = _supabase.from('songs').select('*, genres(*), authors_compilers(*)');

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.ilike('title', '%$searchQuery%');
      }

      if (genreId != null) {
        query = query.eq('genre_id', genreId);
      }

      if (authorId != null) {
        query = query.eq('author_id', authorId);
      }

      final response = await query.order('title');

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

  @override
  Future<Either<Failure, List<Genre>>> getGenres() async {
    try {
      final response = await _supabase.from('genres').select().order('name');
      final list = (response as List).map((json) => Genre.fromJson(json)).toList();
      return right(list);
    } catch (e) {
      return left(Failure.databaseError(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Author>>> getAuthors() async {
    try {
      final response = await _supabase.from('authors_compilers').select().order('name');
      final list = (response as List).map((json) => Author.fromJson(json)).toList();
      return right(list);
    } catch (e) {
      return left(Failure.databaseError(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> getContent(String path) async {
    try {
      final response = await _supabase.storage.from('sheet_music_files').download(path);
      return right(utf8.decode(response));
    } catch (e) {
      return left(Failure.serverError(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> getSoundFont() async {
    try {
      final ByteData data = await rootBundle.load('packages/picado_fusa/assets/audio/bagpipes-kcb.sf2');
      final Uint8List bytes = data.buffer.asUint8List();
      return right(base64Encode(bytes));
    } catch (e) {
      return left(Failure.serverError(message: e.toString()));
    }
  }

  @override
  String getDownloadUrl(String path) {
    return _supabase.storage.from('sheet_music_files').getPublicUrl(path);
  }
}
