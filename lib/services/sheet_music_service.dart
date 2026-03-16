import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/song.dart';
import '../models/genre.dart';
import '../models/author.dart';

class SheetMusicService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Song>> fetchSongs({
    String? searchQuery,
    String? genreId,
    String? authorId,
  }) async {
    try {
      var query = _supabase
          .from('songs')
          .select('*, genres(*), authors_compilers(*)');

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
      
      return (response as List).map((json) => Song.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Erro en fetchSongs: $e');
      rethrow;
    }
  }

  Future<List<Genre>> fetchGenres() async {
    try {
      final response = await _supabase
          .from('genres')
          .select()
          .order('name');
      return (response as List).map((json) => Genre.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Erro en fetchGenres: $e');
      rethrow;
    }
  }

  Future<List<Author>> fetchAuthors() async {
    try {
      final response = await _supabase
          .from('authors_compilers')
          .select()
          .order('name');
      return (response as List).map((json) => Author.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Erro en fetchAuthors: $e');
      rethrow;
    }
  }

  Future<String> fetchMusicXML(String path) async {
    try {
      final response = await _supabase.storage
          .from('sheet_music_files')
          .download(path);
      
      // Convertir bytes a String (UTF-8)
      return utf8.decode(response);
    } catch (e) {
      debugPrint('Erro descargando MusicXML: $e');
      rethrow;
    }
  }

  // Caché de memoria para evitar recargar o SoundFont (aprox 4MB) en cada vista
  static String? _cachedSf2;

  Future<String?> fetchSoundFont() async {
    if (_cachedSf2 != null) return _cachedSf2;
    
    try {
      final ByteData data = await rootBundle.load('assets/audio/bagpipes-kcb.sf2');
      final Uint8List bytes = data.buffer.asUint8List();
      _cachedSf2 = base64Encode(bytes);
      return _cachedSf2;
    } catch (e) {
      debugPrint('Erro cargando SoundFont: $e');
      return null;
    }
  }

  String getPublicUrl(String path) {
    return _supabase.storage // Corrected from 'supabase.storage' to '_supabase.storage'
        .from('sheet_music_files')
        .getPublicUrl(path);
  }
}
