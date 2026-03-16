# Test Plan Template

This template provides examples and patterns for writing comprehensive tests in the XANA-Pensa project.

## Testing Principles

### AAA Pattern (Arrange, Act, Assert)
All tests must follow this structure:
```dart
test('Should [expected behavior] when [condition]', () {
  // Arrange - Set up test data and mocks
  final input = "test data";
  final expected = "expected result";

  // Act - Execute the function/method being tested
  final result = functionUnderTest(input);

  // Assert - Verify the outcome
  expect(result, expected);
});
```

### Coverage Requirements
- **Domain Layer:** 100% coverage (especially parsers and business logic)
- **Data Layer:** Unit test all repositories
- **Presentation Layer:** Test state transitions (Loading → Data/Error)

## Test File Structure

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';

// Import file under test
import 'package:pensa/path/to/file_under_test.dart';

// Mock classes
class MockDependency extends Mock implements IDependency {}

void main() {
  group('ClassName or FeatureName', () {
    // Declare variables
    late ClassUnderTest sut; // System Under Test
    late MockDependency mockDependency;

    // Setup runs before each test
    setUp(() {
      mockDependency = MockDependency();
      sut = ClassUnderTest(mockDependency);
    });

    // Teardown runs after each test (if needed)
    tearDown(() {
      // Clean up resources
    });

    group('methodName', () {
      test('Should return success when operation succeeds', () {
        // Test implementation
      });

      test('Should return failure when operation fails', () {
        // Test implementation
      });

      test('Should handle edge case correctly', () {
        // Test implementation
      });
    });
  });
}
```

## Domain Layer Tests

### Testing Entities (Freezed Models)

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pensa/features/visualizer/domain/entities/sensor_data.dart';

void main() {
  group('SensorData', () {
    group('fromJson', () {
      test('Should deserialize from valid JSON', () {
        // Arrange
        final json = {
          'temperature': 25.5,
          'humidity': 60.2,
          'pressure': 1050.3,
          'battery': 85.0,
        };

        // Act
        final result = SensorData.fromJson(json);

        // Assert
        expect(result.temperature, 25.5);
        expect(result.humidity, 60.2);
        expect(result.pressure, 1050.3);
        expect(result.battery, 85.0);
      });
    });

    group('toJson', () {
      test('Should serialize to valid JSON', () {
        // Arrange
        const sensorData = SensorData(
          temperature: 25.5,
          humidity: 60.2,
          pressure: 1050.3,
          battery: 85.0,
        );

        // Act
        final json = sensorData.toJson();

        // Assert
        expect(json['temperature'], 25.5);
        expect(json['humidity'], 60.2);
        expect(json['pressure'], 1050.3);
        expect(json['battery'], 85.0);
      });
    });
  });
}
```

### Testing Parsers (Critical - 100% Coverage)

```dart
group('SensorData.fromString', () {
  test('Should parse valid string correctly', () {
    // Arrange
    const input = "25.5|60.2|1050.3|85";

    // Act
    final result = SensorData.fromString(input);

    // Assert
    expect(result.temperature, 25.5);
    expect(result.humidity, 60.2);
    expect(result.pressure, 1050.3);
    expect(result.battery, 85.0);
  });

  test('Should throw ParsingException on empty string', () {
    // Arrange
    const input = "";

    // Act & Assert
    expect(
      () => SensorData.fromString(input),
      throwsA(isA<ParsingException>()),
    );
  });

  test('Should throw ParsingException on missing fields', () {
    // Arrange
    const input = "25.5|60.2"; // Missing pressure and battery

    // Act & Assert
    expect(
      () => SensorData.fromString(input),
      throwsA(isA<ParsingException>()),
    );
  });

  test('Should throw ParsingException on non-numeric values', () {
    // Arrange
    const input = "abc|60.2|1050.3|85";

    // Act & Assert
    expect(
      () => SensorData.fromString(input),
      throwsA(isA<ParsingException>()),
    );
  });

  test('Should throw ValidationException on negative battery', () {
    // Arrange
    const input = "25.5|60.2|1050.3|-10";

    // Act & Assert
    expect(
      () => SensorData.fromString(input),
      throwsA(isA<ValidationException>()),
    );
  });

  test('Should handle maximum values', () {
    // Arrange
    const input = "999.9|100.0|9999.9|100.0";

    // Act
    final result = SensorData.fromString(input);

    // Assert
    expect(result.temperature, 999.9);
    expect(result.battery, 100.0);
  });
});
```

## Data Layer Tests

### Testing Repositories

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';

class MockBleClient extends Mock implements IBleClient {}

void main() {
  group('RealPulsoRepository', () {
    late RealPulsoRepository repository;
    late MockBleClient mockBleClient;

    setUp(() {
      mockBleClient = MockBleClient();
      repository = RealPulsoRepository(mockBleClient);
    });

    group('getSensorStream', () {
      test('Should emit Right with sensor data when BLE stream succeeds', () async {
        // Arrange
        final testStream = Stream.value("25.5|60.2|1050.3|85");
        when(() => mockBleClient.subscribe()).thenAnswer((_) => testStream);

        // Act
        final stream = repository.getSensorStream();

        // Assert
        await expectLater(
          stream,
          emits(isA<Right<Failure, SensorData>>()),
        );
        verify(() => mockBleClient.subscribe()).called(1);
      });

      test('Should emit Left with ParsingFailure on malformed data', () async {
        // Arrange
        final testStream = Stream.value("invalid|data");
        when(() => mockBleClient.subscribe()).thenAnswer((_) => testStream);

        // Act
        final stream = repository.getSensorStream();

        // Assert
        await expectLater(
          stream,
          emits(isA<Left<Failure, SensorData>>()),
        );
      });

      test('Should emit Left with ConnectionFailure on BLE error', () async {
        // Arrange
        final errorStream = Stream<String>.error(Exception('BLE error'));
        when(() => mockBleClient.subscribe()).thenAnswer((_) => errorStream);

        // Act
        final stream = repository.getSensorStream();

        // Assert
        await expectLater(
          stream,
          emits(isA<Left<Failure, SensorData>>()),
        );
      });
    });

    group('scanDevices', () {
      test('Should return Right with devices on successful scan', () async {
        // Arrange
        final devices = [MockDevice(), MockDevice()];
        when(() => mockBleClient.scan()).thenAnswer((_) async => devices);

        // Act
        final result = await repository.scanDevices();

        // Assert
        expect(result, isA<Right<Failure, List<Device>>>());
        result.fold(
          (failure) => fail('Should not fail'),
          (deviceList) => expect(deviceList.length, 2),
        );
      });

      test('Should return Left with ScanFailure on timeout', () async {
        // Arrange
        when(() => mockBleClient.scan()).thenThrow(TimeoutException('Scan timeout'));

        // Act
        final result = await repository.scanDevices();

        // Assert
        expect(result, isA<Left<Failure, List<Device>>>());
      });
    });
  });
}
```

### Testing Mock Repositories

```dart
group('MockPulsoRepository', () {
  late MockPulsoRepository repository;

  setUp(() {
    repository = MockPulsoRepository();
  });

  test('Should emit sensor data within valid ranges', () async {
    // Arrange
    final stream = repository.getSensorStream();

    // Act & Assert
    await expectLater(
      stream.take(10),
      emitsInOrder([
        predicate<Either<Failure, SensorData>>((either) {
          return either.fold(
            (l) => false,
            (data) {
              return data.temperature >= 20 && data.temperature <= 30 &&
                     data.humidity >= 50 && data.humidity <= 70 &&
                     data.pressure >= 1050 && data.pressure <= 1150 &&
                     data.battery >= 0 && data.battery <= 100;
            },
          );
        }),
        // Repeat for 9 more emissions
      ]),
    );
  });

  test('Should emit data at approximately 10Hz', () async {
    // Arrange
    final stream = repository.getSensorStream();
    final stopwatch = Stopwatch()..start();

    // Act
    await stream.take(10).toList();
    stopwatch.stop();

    // Assert
    final elapsed = stopwatch.elapsedMilliseconds;
    expect(elapsed, greaterThan(900)); // 10 items * 100ms ≈ 1000ms
    expect(elapsed, lessThan(1100)); // Allow some variance
  });
});
```

## Presentation Layer Tests

### Testing Riverpod Providers

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  group('SensorNotifier', () {
    late ProviderContainer container;
    late MockPulsoRepository mockRepository;

    setUp(() {
      mockRepository = MockPulsoRepository();
      container = ProviderContainer(
        overrides: [
          pulsoRepositoryProvider.overrideWithValue(mockRepository),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Should start with loading state', () {
      // Act
      final state = container.read(sensorNotifierProvider);

      // Assert
      expect(state, const AsyncValue<SensorData>.loading());
    });

    test('Should transition to data state on successful stream', () async {
      // Arrange
      final testData = SensorData(
        temperature: 25.5,
        humidity: 60.2,
        pressure: 1050.3,
        battery: 85.0,
      );
      when(() => mockRepository.getSensorStream()).thenAnswer(
        (_) => Stream.value(Right(testData)),
      );

      // Act
      await container.read(sensorNotifierProvider.notifier).startListening();
      await Future.delayed(Duration(milliseconds: 100)); // Wait for stream

      // Assert
      final state = container.read(sensorNotifierProvider);
      expect(state, isA<AsyncData<SensorData>>());
      state.when(
        data: (data) {
          expect(data.temperature, 25.5);
          expect(data.pressure, 1050.3);
        },
        loading: () => fail('Should not be loading'),
        error: (_, __) => fail('Should not be error'),
      );
    });

    test('Should transition to error state on stream failure', () async {
      // Arrange
      final failure = ConnectionFailure('Test failure');
      when(() => mockRepository.getSensorStream()).thenAnswer(
        (_) => Stream.value(Left(failure)),
      );

      // Act
      await container.read(sensorNotifierProvider.notifier).startListening();
      await Future.delayed(Duration(milliseconds: 100));

      // Assert
      final state = container.read(sensorNotifierProvider);
      expect(state, isA<AsyncError>());
    });
  });
}
```

### Widget Tests

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('PressureWidget', () {
    testWidgets('Should display pressure value from provider', (tester) async {
      // Arrange
      final testData = SensorData(
        temperature: 25.5,
        humidity: 60.2,
        pressure: 1050.3,
        battery: 85.0,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sensorProvider.overrideWith((ref) => AsyncValue.data(testData)),
          ],
          child: const MaterialApp(home: PressureWidget()),
        ),
      );

      // Act
      await tester.pump();

      // Assert
      expect(find.text('1050.3'), findsOneWidget);
    });

    testWidgets('Should display loading indicator when loading', (tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sensorProvider.overrideWith((ref) => const AsyncValue.loading()),
          ],
          child: const MaterialApp(home: PressureWidget()),
        ),
      );

      // Act
      await tester.pump();

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('Should display error message on error', (tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sensorProvider.overrideWith(
              (ref) => AsyncValue.error('Test error', StackTrace.empty),
            ),
          ],
          child: const MaterialApp(home: PressureWidget()),
        ),
      );

      // Act
      await tester.pump();

      // Assert
      expect(find.text('Test error'), findsOneWidget);
    });
  });
}
```

## Best Practices Summary

### DO:
- ✅ Follow AAA pattern strictly
- ✅ Use descriptive test names (readable sentences)
- ✅ Test edge cases and error scenarios
- ✅ Use mocktail for all mocks
- ✅ One logical assertion per test
- ✅ Use `setUp` for common initialization
- ✅ Verify mock interactions with `verify()`
- ✅ Test state transitions in providers
- ✅ Test parsers with malformed data

### DON'T:
- ❌ Use real network/BLE calls in tests
- ❌ Use singletons or global state
- ❌ Test implementation details
- ❌ Write dependent tests (order matters)
- ❌ Ignore error cases
- ❌ Use `dynamic` in test code
- ❌ Skip setUp/tearDown when needed
- ❌ Mix multiple assertions unrelated to each other

## Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/visualizer/data/repositories/pulso_repository_test.dart

# Run tests matching pattern
flutter test --name "SensorData"

# Run tests in watch mode (requires package)
flutter test --watch
```

## Coverage Thresholds

Aim for these coverage percentages:
- **Overall:** > 80%
- **Domain:** 100%
- **Data:** > 90%
- **Presentation:** > 70%

To view coverage:
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```
