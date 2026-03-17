import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A stream provider that emits a random integer at ~10Hz (every 100ms).
///
/// This is ONLY used for testing purposes — it simulates the high-frequency
/// data stream that will eventually come from a Bluetooth Pulso sensor.
///
/// CRITICAL: This provider has NO references to Pensa's Bluetooth classes
/// (e.g., `PulsoRepository`, `TemperoData`). It is a pure in-process mock.
///
/// In performance tests, the [SheetMusicViewerScreen] must remain stable
/// even when this stream is active — the WebView must NOT rebuild in response
/// to these updates.
final mockTelemetryProvider = StreamProvider<int>((ref) {
  final random = Random();
  return Stream.periodic(
    const Duration(milliseconds: 100), // 10 Hz
    (_) => random.nextInt(1000),
  );
});
