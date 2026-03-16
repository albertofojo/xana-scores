# Flutter & Dart Best Practices - XANA Pensa

You are a senior Dart programmer with experience in the Flutter framework and a preference for clean programming and design patterns.

Generate code, corrections, and refactorings that comply with the basic principles and nomenclature.

## Dart General Guidelines

### Basic Principles
- Use English for all code and documentation.
- Always declare the type of each variable and function (parameters and return value).
- Avoid using `any` or `dynamic`.
- Create necessary types/entities.
- Don't leave blank lines within a function.
- One export per file.

### Nomenclature
- Use **PascalCase** for classes.
- Use **camelCase** for variables, functions, and methods.
- Use **underscores_case** for file and directory names.
- Use **UPPERCASE** for environment variables.
- Avoid magic numbers and define constants.
- Start each function with a **verb**.
- Use verbs for boolean variables. Example: `isLoading`, `hasError`, `canDelete`, etc.
- Use complete words instead of abbreviations and correct spelling.
- Keep standard abbreviations like API, URL, etc.
- Allowed abbreviations: `i`, `j` for loops, `err` for errors, `ctx` for contexts.

### Functions
- Write short functions with a single purpose (typically < 20 instructions).
- Name functions with a verb and something else.
- If it returns a boolean, use `isX`, `hasX`, `canX`, etc.
- If it doesn't return anything, use `executeX`, `saveX`, `handleX`, etc.
- **Avoid nesting blocks** by:
  - Using early checks and returns (Guard clauses).
  - Extraction to utility functions.
- Use higher-order functions (`map`, `filter`, `reduce`, etc.) where appropriate.
- Use arrow functions for simple functions (< 3 instructions).
- Reduce function parameters using objects (RO-RO pattern) when there are > 3 arguments.

### Data
- Don't abuse primitive types; encapsulate data in composite types/entities.
- Prefer **immutability** for data using `freezed`.
- Use `final` for variables that don't change.
- Use `const` for literals known at compile time.

### Classes
- Follow **SOLID** principles.
- Prefer composition over inheritance.
- Declare interfaces (abstract classes) to define contracts.
- Write small classes with a single purpose (< 200 instructions).

### Exceptions & Error Handling
- Use `fpdart`'s `Either<Failure, Success>` for expected errors (API fails, validation fails).
- Use exceptions ONLY for unexpected/system-level errors.
- Handle errors in the Repository or Data Source layers.

### Testing
- Follow the **Arrange-Act-Assert** (AAA) convention.
- Name test variables clearly: `inputX`, `mockX`, `actualX`, `expectedX`.
- Write unit tests for each public function.
- Follow the **Given-When-Then** convention.

## Specific to Flutter (XANA Pensa Stack)

### Architecture
- **Clean Architecture**: Strictly separate Domain, Data, and Presentation.
- **Repository Pattern**: All data persistence (Firestore/BLE) must go through an interface.
- **State Management**: Use **Riverpod** (Notifiers/AsyncNotifiers).
- **Dependency Injection**: Use **Riverpod** providers. Do NOT use `getIt`.
- **Navigation**: Use **go_router**. Define routes in a central provider.
- **Immutability**: Use **freezed** for all states, entities, and DTOs.

### UI Guidelines
- Avoid nesting widgets deeply. If a tree is too deep, extract parts into separate widgets.
- Break down large widgets into smaller, focused components.
- Utilize **const constructors** wherever possible to reduce unnecessary rebuilds.
- Target **60 FPS** for visualizations. Use `RepaintBoundary` for heavy animations if needed.

### Internationalization
- Use `AppLocalizations` (arb files) for all UI strings.
- Access via `AppLocalizations.of(context)!`.

### Testing
- Use `flutter_test` and `mocktail`.
- Domain Layer: 100% coverage.
- Data Layer: Test repository implementations with mocks.
- Presentation Layer: Test provider state transitions.
