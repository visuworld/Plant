import 'package:farmassist/app_theme.dart';
import 'package:farmassist/data/IoT/models/telemetry_data.dart';
import 'package:farmassist/ui/IoT/reload_time.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelemetryDataReading extends StatelessWidget {
  const TelemetryDataReading({
    super.key,
    required this.data,
    this.reloadTime,
  });

  final String data;
  final ReloadTime? reloadTime;

  @override
  Widget build(BuildContext context) {
    final TelemetryData? telemetryData = context.watch<TelemetryData?>();

    if (telemetryData == null || telemetryData.value == null) {
      return _buildReading('...');
    } else {
      if (telemetryData.timestamp != null) {
        Future.delayed(
          Duration.zero,
          () => reloadTime?.update(telemetryData.timestamp!),
        );
      }
      return _buildReading(telemetryData.value!);
    }
  }

  Text _buildReading(String reading) {
    return Text(
      reading,
      textAlign: TextAlign.right,
      style: const TextStyle(
        fontFamily: AppTheme.fontName,
        fontWeight: FontWeight.w500,
        fontSize: 44,
        letterSpacing: 0.0,
        color: AppTheme.white,
      ),
    );
  }
}
