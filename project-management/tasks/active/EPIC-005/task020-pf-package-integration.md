# task020-pf-package-integration

**Epic:** EPIC-005 - SystemIntegration
**Status:** Not Started
**Created:** 2026-03-17
**Branch:** ft/task020-pf-package-integration

## 🎯 Context
The independent `picado_e_fusa` package (Sheet Music Manager) has been fully developed, tested, and optimized in its own repository. This task integrates that local package into the main Pensa application. It requires configuring the routing to make it accessible to the user and establishing the critical authentication bridge between Firebase (Pensa's identity provider) and Supabase (the package's data provider).

## ⚙️ Technical Requirements
*   **Dependency:** Local path integration in `pubspec.yaml`.
*   **Routing:** `go_router` configuration adding a new tab to the existing `StatefulShellRoute` (BottomNavigationBar) [4].
*   **Auth Bridge:** Inject Firebase `uid` securely into the package's Supabase repository using `flutter_riverpod` [4].

## 🛠️ Implementation Steps
- [ ] Step 1: Add the local dependency `picado_e_fusa: path: ../picado_e_fusa` to Pensa's `pubspec.yaml` and run `flutter pub get`.
- [ ] Step 2: Update the central `go_router` provider (likely in `/lib/core/routes`) to include a new `StatefulShellBranch` pointing to the `SheetMusicCatalogScreen` exported by the new package [4].
- [ ] Step 3: Add a new navigation icon/label for "Sheet Music" in the existing `BottomNavigationBar` UI component in the shared presentation layer.
- [ ] Step 4: Implement the Auth Bridge. Intercept the Firebase Auth state changes and inject the current `user.uid` into the package's authentication provider using Riverpod (e.g., via `ProviderScope` overrides or state synchronization) so the package can fetch Supabase data [4].

## 🧪 Verification Plan
1. Run `flutter analyze` to ensure there are no import errors between the main app and the package [5].
2. Run `flutter test` to ensure existing Pensa tests are not broken [5].
3. Launch the app manually and verify the new "Sheet Music" tab appears in the bottom navigation bar.
4. Tap the new tab and verify the `SheetMusicCatalogScreen` loads correctly.
5. Log in via Firebase and verify the `uid` is successfully passed to the package, allowing it to fetch the user's setlists without permission errors.

## ✅ Acceptance Criteria
- [ ] The `picado_e_fusa` package is successfully linked as a local dependency.
- [ ] The user can navigate to the Sheet Music section via the BottomNavigationBar using `go_router`.
- [ ] The package correctly receives the Firebase `uid` for its Supabase queries.
- [ ] The Pensa app compiles and runs successfully without dropping frames, meeting the 60 FPS standard [6].
