import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/sheet_music.dart';
import '../../domain/failures/failure.dart';

part 'sheet_music_state.freezed.dart';

@freezed
abstract class SheetMusicState with _$SheetMusicState {
  const factory SheetMusicState({
    @Default([]) List<SheetMusic> catalog,
    @Default(false) bool isLoading,
    Failure? failure,
  }) = _SheetMusicState;
}
