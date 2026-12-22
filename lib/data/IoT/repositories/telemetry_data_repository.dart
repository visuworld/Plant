import 'dart:async';
import 'dart:math';

import 'package:farmassist/data/IoT/models/telemetry_data.dart';

/// Simulated live IoT telemetry repository for running Farmassist on localhost
/// without requiring Firebase Realtime Database.
class TelemetryDataRepository {
  final Random _rng = Random();

  static const Map<String, List<double>> _ranges = {
    'humidity': [52.0, 68.0],
    'temperature': [24.0, 31.0],
    'moisture': [40.0, 65.0],
    'pH': [5.8, 7.1],
    'salinity': [1.0, 2.4],
  };

  double _nextValue(String sensor) {
    final range = _ranges[sensor] ?? [20.0, 50.0];
    final val = range[0] + _rng.nextDouble() * (range[1] - range[0]);
    return double.parse(val.toStringAsFixed(2));
  }

  Stream<TelemetryData> readData(String data) {
    return Stream<TelemetryData>.periodic(
      const Duration(seconds: 3),
      (_) => TelemetryData(
        timestamp: DateTime.now(),
        value: _nextValue(data).toStringAsFixed(2),
      ),
    );
  }

  Future<List<TelemetryData>> readPrevReadings(String data, int num) async {
    final now = DateTime.now();
    return List<TelemetryData>.generate(num, (i) {
      final ts = now.subtract(Duration(seconds: (num - i) * 3));
      return TelemetryData(
        timestamp: ts,
        value: _nextValue(data).toStringAsFixed(2),
      );
    });
  }
}
