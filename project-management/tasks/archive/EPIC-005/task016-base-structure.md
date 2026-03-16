# task016-base-structure

**Epic:** EPIC-005 - SystemIntegration
**Status:** Completed
**Completed:** 2026-03-17
**Branch:** ft/task016-base-structure

## 🎯 Objective
Establish the foundational Clean Architecture folder structure inside the independent `picado_e_fusa` package. Define the pure business logic entities and repository interfaces ensuring 100% compatibility with Pensa's strict coding standards (English only, `fpdart` for error handling, and `freezed` for immutability) [1-3].

## 🛠️ Implementation Steps (To be executed in the PF repository)

**1. Base Folder Structure**
Create the following directories inside the `picado_e_fusa` project:
*   `lib/src/domain/entities`
*   `lib/src/domain/repositories`
*   `lib/src/domain/failures` (Create a basic `Failure` abstract class here, as we don't have access to Pensa's core yet) [4].

**2. Domain Entities (`freezed`)**
Create the following Data Classes using the `freezed` package [2]:
*   **`SheetMusic`**: Fields should include `id` (String), `title` (String), `genreId` (String), `authorId` (String), `musicxmlPath` (String), and `pdfPath` (String).
*   **`Setlist`**: Fields should include `id` (String), `name` (String), `userId` (String), and `sheetMusicIds` (List<String>).

**3. Repository Interface**
Inside `lib/src/domain/repositories`, create an abstract class `ISheetMusicRepository` [4]. 
*   It must contain methods like `getCatalog()` and `getUserSetlists(String userId)`.
*   **Crucial:** All methods must return an `Either<Failure, Type>` using the `fpdart` package or a similar functional approach. Do not use raw throws for expected domain errors [3].

**4. Code Generation**
Once the entities are written, run the following command in the terminal of the PF project to generate the immutable classes:
`flutter pub run build_runner build --delete-conflicting-outputs` [3].

## ✅ Acceptance Criteria
- [x] ALL code, variables, and comments are in English [1].
- [x] Folder structure `src/domain` is created [4].
- [x] Entities are generated successfully without conflicts using `freezed` [3].
- [x] `ISheetMusicRepository` interface correctly uses `Either` for return types [3].