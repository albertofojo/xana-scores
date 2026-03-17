# task018-presentation-layer

**Epic:** EPIC-005 - SystemIntegration
**Status:** Completed
**Created:** 2026-03-16
**Completed:** 2026-03-17
**Branch:** ft/task018-presentation-layer

## 📊 Management Panel
- **Status:** [x] Completed
- **Priority:** High
- **Estimated Effort:** 3 SP

## 🎯 Objective
Implement the presentation layer for the sheet music manager strictly inside the independent `picado_e_fusa` package. This includes the Riverpod state management and the isolated UI components (like the OSMD WebView).

## 🛠️ Implementation Steps
1. **State Management:** Create the Providers and Notifiers using `flutter_riverpod` inside `lib/src/presentation/providers`. The UI must listen to state changes (Loading, Error, Success) from the Domain/Data layers.
2. **UI Screens:** Create the isolated screens, primarily a `SheetMusicCatalogScreen` (to list the items) and a `SheetMusicViewerScreen` (the WebView running OpenSheetMusicDisplay).
3. **Performance Optimization:** Ensure all UI components use `const` constructors where possible to prevent unnecessary rebuilds. This is critical for the 60 FPS requirement.
4. **Package Export:** Update the main package export file (`lib/picado_e_fusa.dart`) to make the main screens (e.g., `SheetMusicCatalogScreen`) publicly accessible so the host app (Pensa) can import them later.

## ✅ Acceptance Criteria
- [x] State management is fully implemented using Riverpod (`SheetMusicNotifier`, `genresProvider`, `authorsProvider`).
- [x] The UI reacts fluidly to Loading and Error states without crashing.
- [x] The `SheetMusicCatalogScreen` is successfully exported in the package's public API (`lib/picado_e_fusa.dart`).
- [x] NO references to `go_router` or Pensa-specific UI elements are included in this package.

## 📝 Implementation Notes
- `SheetMusicDto` was rewritten as a plain Dart class (removing `freezed`/`json_serializable`) to support a custom `fromJson` that handles Supabase joined table data (`authors_compilers`, `genres`).
- `SheetMusicViewerScreen` integrates WebView + OpenSheetMusicDisplay with a playback speed selector popup.
- `SheetMusicCatalogScreen` provides search and genre/author filter UI using Riverpod `FutureProvider`s.
- `authorName` and `genreName` fields were added to the `SheetMusic` domain entity as optional fields populated from the joined Supabase query.
- All lint warnings and deprecated member usages were resolved across the codebase (0 warnings after final analysis).