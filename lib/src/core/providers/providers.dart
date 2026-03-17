import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/supabase_sheet_music_repository.dart';
import '../../domain/repositories/i_sheet_music_repository.dart';

final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final sheetMusicRepositoryProvider = Provider<ISheetMusicRepository>((ref) {
  return SupabaseSheetMusicRepository(
    supabase: ref.watch(supabaseClientProvider),
    firebaseAuth: ref.watch(firebaseAuthProvider),
  );
});
