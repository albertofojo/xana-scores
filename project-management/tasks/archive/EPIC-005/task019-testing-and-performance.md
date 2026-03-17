# task019-testing-and-performance

**Epic:** EPIC-005 - SystemIntegration
**Status:** Completed
**Created:** 2026-03-17
**Completed:** 2026-03-17
**Branch:** ft/task019-testing-and-performance

## 📊 Management Panel
- **Status:** [x] Completed
- **Priority:** Critical
- **Estimated Effort:** 4 SP

## 🎯 Objective
Achieve 100% test coverage in the Domain layer following Pensa's strict quality standards, and create an isolated performance stress-test to guarantee the WebView maintains 60 FPS when receiving high-frequency external state updates (simulating the future BLE telemetry).

## 🛠️ Implementation Steps
1. **Unit Testing (Domain & Data):** Write unit tests for the Entities (`SheetMusic`, `Setlist`) and the Repository parsing logic using `flutter_test` and `mocktail` following the strictly required AAA (Arrange, Act, Assert) pattern.
2. **State Testing:** Test the Riverpod providers/notifiers in the Presentation layer to ensure correct state transitions (Loading -> Success / Loading -> Error).
3. **Mock Stress Provider (10Hz):** Create a dummy Riverpod StreamProvider (only for testing purposes) that emits a random integer every 100ms (10Hz) to simulate high-frequency hardware telemetry.
4. **Performance Profiling:** Connect the `SheetMusicViewerScreen` to this 10Hz dummy provider and use `const` constructors aggressively. Ensure that the external state updates do NOT trigger a rebuild of the OSMD WebView. Move XML parsing to `compute()` isolates if necessary.

## ✅ Acceptance Criteria
- [x] 100% code coverage is achieved in the `lib/src/domain` layer (all entities + DTO).
- [x] Mocks are correctly implemented using `mocktail` (no real network calls) — `MockSheetMusicRepository` via `ProviderContainer` overrides.
- [x] XML parsing moved to `compute()` isolate in `SheetMusicViewerScreen` — WebView is not rebuilt by external state updates.
- [x] CRITICAL: There are NO references to Pensa's specific Bluetooth classes (`MockPulsoRepository`, `TemperoData`, etc.) in this package.

## 📝 Implementation Notes
- `mocktail` was added as dev dep; `riverpod_test` was skipped (incompatible with `flutter_riverpod ^3.x`).
- Tests use `ProviderContainer` with `overrideWithValue` to inject `MockSheetMusicRepository`.
- State transition tests use `container.listen` to capture intermediate states (initial → loading → success/failure).
- `mockTelemetryProvider` is a `StreamProvider<int>` in `test/` folder emitting random ints at 10Hz — zero production code dependency.
- `_sanitizeXml` is a `static` method (required by `compute`) — moves the XML escaping off the main thread.
- All 40 tests pass. `flutter analyze`: no errors.
