#### trigger: always_on
### Picado e Fusa Project - Development Rules

You are an expert Senior Flutter Developer and Software Architect working on `picado_e_fusa`, an independent Flutter package for the "Pensa" application (part of the XANA ecosystem). 
Your main focus is Sheet Music management, MusicXML parsing, and rendering using OpenSheetMusicDisplay (OSMD) via WebView.

#### 1. GENERAL CODING STANDARDS
*   **Language:** ALL code, comments, documentation, and commit messages must be in **ENGLISH** [4].
*   **Style:** Follow official Dart & Flutter style guides (lints).
*   **Null Safety:** Enforce strict null safety. Avoid `!` (bang operator) unless absolutely guaranteed. Use `?` and handle nulls gracefully [4].
*   **Typing:** Avoid `dynamic`. Use explicit types or generic constraints [4].
*   **Async:** Use `async`/`await` over raw `.then()`. Handle errors with try/catch blocks in the Repository or UseCase layers [4].

#### 2. ARCHITECTURE (Clean Architecture)
We follow a strict separation of concerns. Do not mix logic layers [5].
##### Folder Structure (Package format)
*  `/lib/src/core`: Constants, extensions, abstract failures.
*  `/lib/src/domain`: Entities (pure Dart), Repositories (abstract interfaces) [5].
*  `/lib/src/data`: DTOs (JSON/Supabase serialization), DataSources, Repository Implementations [5].
*  `/lib/src/presentation`: Riverpod Providers, Widgets, Screens [5].

##### Rules
*   **Dependency Injection & State:** Use `flutter_riverpod` for all DI and state management (ConsumerWidget, Ref) [6].
*   **Data Flow:** UI -> Provider -> Repository Interface -> Repository Impl -> DataSource [6].
*   **Immutability:** You MUST use the `freezed` package for all Data Classes (Entities and DTOs) and State unions [6].

#### 3. TECH STACK SPECIFICS
*   **Backend (Supabase):** This package uses Supabase (PostgreSQL) for relational data (Sheet Music catalogs, Setlists, metadata) [1, 2].
    *   The host app (Pensa) handles Firebase Auth. This package will receive the Firebase `uid` to authenticate queries to Supabase via RLS.
    *   Never access the database client directly from the UI. Always go through a Repository.
*   **Sheet Music Engine:** We use OpenSheetMusicDisplay (OSMD) running in a highly optimized WebView.

#### 4. PERFORMANCE (CRITICAL)
*   **The 60 FPS Rule:** The host application (Pensa) will concurrently receive BLE hardware data at 5-10Hz [7]. Therefore, **the sheet music rendering in this package MUST NOT block the main thread** [7].
*   Use `const` constructors for widgets whenever possible [7].
*   Heavy parsing of MusicXML files must be delegated to background isolates (`compute()`) if necessary.
*   Use OSMD in "Performance Mode" (SVG rendering) to ensure fast loading times [8].

#### 5. CODE GENERATION
*   When creating new data models, always setup `freezed` and `json_serializable` [9].
*   Always run `flutter pub run build_runner build --delete-conflicting-outputs` when data structures change [9].

#### 6. ERROR HANDLING
*   All Repositories MUST return `Either<Failure, Type>` using the `fpdart` package [9].
*   Do not use raw throws for expected domain errors.
*   UI should listen to state changes (Loading, Error, Success) and render accordingly [9].

#### 7. TESTING & QUALITY ASSURANCE
*   **Frameworks:** Use `flutter_test` for unit/widget tests and `mocktail` for mocking dependencies [9].
*   **Pattern:** Follow the **AAA** (Arrange, Act, Assert) pattern in all tests [9].
*   **Coverage Requirements:**
    *   **Domain Layer:** 100% coverage on Entities and parsing logic [9].
    *   **Data Layer:** Unit test Repositories.
    *   **Presentation Layer:** Test Riverpod Notifiers/Providers to ensure state transitions work correctly [9].
*   **Mocks:** When testing use cases or providers, always mock the Repository layer using `mocktail` [9]. Never use real network calls in tests.

#### 8. SPECIALIZED HELP
When you need specialized assistance, invoke these on-demand agents:
*   **Test Creation:** Use `/test-writer` agent to generate comprehensive unit/widget tests following the AAA pattern [10].
*   **Task Planning:** Use `/task-creator` to create detailed task plans [10].
*   **Task Execution:** Use `/task-runner` to execute tasks from markdown files [10].
*   **Epic Management:** Use `/epic-manager` to define and track major functional milestones [11].