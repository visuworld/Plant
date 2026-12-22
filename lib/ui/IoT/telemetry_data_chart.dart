import 'package:farmassist/data/IoT/telemetry_data_repository.dart';
import 'package:farmassist/ui/IoT/telemetry_data_card_item.dart';
import 'package:farmassist/utils/fixed_sized_queue.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class TelemetryDataChart extends StatefulWidget {
  TelemetryDataChart({
    super.key,
    required this.data,
    required this.numData,
    required this.cardItem,
  })  : spots = LineChartSpots(numData),
        bottomTitles = FixedSizedQueue<String>(numData),
        xIndexes = List<int>.generate(numData, (i) => i);

  final String data;
  final int numData;
  final LineChartSpots spots;
  final FixedSizedQueue<String> bottomTitles;
  final List<int> xIndexes;
  final TelemetryDataCardItem cardItem;

  @override
  State<TelemetryDataChart> createState() => _TelemetryDataChartState();
}

class _TelemetryDataChartState extends State<TelemetryDataChart> {
  bool _hasReadPrev = false;
  DateTime _prevTimestamp = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  Widget build(BuildContext context) {
    if (!_hasReadPrev) {
      return FutureBuilder<List<TelemetryData>>(
        future: RepositoryProvider.of<TelemetryDataRepository>(
          context,
          listen: false,
        ).readPrevReadings(widget.data, widget.numData),
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            for (final data in snapshot.data!) {
              if (data.value != null && data.timestamp != null) {
                widget.spots.add(data.value!);
                widget.bottomTitles.add(DateFormat.ms().format(data.timestamp!));
                _prevTimestamp = data.timestamp!;
              }
            }
            Future.delayed(Duration.zero, () {
              if (mounted) {
                setState(() {
                  _hasReadPrev = true;
                });
              }
            });
          } else if (snapshot.hasError) {
            Future.delayed(Duration.zero, () {
              if (mounted) {
                setState(() {
                  _hasReadPrev = true;
                });
              }
            });
          }
          return const SizedBox.shrink();
        },
      );
    } else {
      final TelemetryData? data = context.watch<TelemetryData?>();
      if (data != null &&
          data.timestamp != null &&
          data.value != null &&
          data.timestamp != _prevTimestamp) {
        _prevTimestamp = data.timestamp!;
        widget.spots.add(data.value!);
        widget.bottomTitles.add(DateFormat.ms().format(data.timestamp!));
      }

      if (widget.spots.length == 0) {
        return const SizedBox.shrink();
      } else {
        return _buildLineChart();
      }
    }
  }

  LineChart _buildLineChart() {
    return LineChart(
      LineChartData(
        lineTouchData: _lineTouchData(),
        titlesData: _titlesData(),
        lineBarsData: _lineBarsData(widget.spots),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            _horizontalLine(widget.cardItem.lowerThreshold),
            _horizontalLine(widget.cardItem.upperThreshold),
          ],
        ),
        clipData: const FlClipData.all(),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        minX: 0.8,
        maxX: widget.numData.toDouble() + 0.2,
        maxY: widget.cardItem.upperBoundary,
        minY: widget.cardItem.lowerBoundary,
      ),
    );
  }

  List<LineChartBarData> _lineBarsData(LineChartSpots spots) {
    final spotList = spots.toList();
    return [
      LineChartBarData(
        spots: spotList,
        showingIndicators:
            List<int>.generate(spotList.length, (i) => i),
        isCurved: true,
        curveSmoothness: 0,
        color: Colors.white,
        barWidth: 4,
        isStrokeCapRound: true,
        shadow: const Shadow(
          blurRadius: 10,
          color: Colors.black,
        ),
        belowBarData: BarAreaData(
          show: true,
          color: Colors.transparent,
        ),
        dotData: FlDotData(
          show: true,
          getDotPainter: (_, __, ___, ____) {
            return FlDotCirclePainter(
              radius: 5,
              color: Colors.red,
              strokeWidth: 2,
              strokeColor: Colors.black,
            );
          },
        ),
      ),
    ];
  }

  LineTouchData _lineTouchData() {
    return LineTouchData(
      enabled: true,
      handleBuiltInTouches: true,
      getTouchedSpotIndicator: (_, spotIndexes) {
        return spotIndexes.map((_) {
          return const TouchedSpotIndicatorData(
            FlLine(color: Colors.pink),
            FlDotData(show: true),
          );
        }).toList();
      },
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (_) => Colors.pink,
        tooltipRoundedRadius: 8,
        getTooltipItems: (lineBarsSpot) {
          return lineBarsSpot.map((lineBarSpot) {
            return LineTooltipItem(
              lineBarSpot.y.toString(),
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            );
          }).toList();
        },
      ),
    );
  }

  FlTitlesData _titlesData() {
    return FlTitlesData(
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 28,
          interval: 1,
          getTitlesWidget: (x, meta) {
            final idx = x.ceil() - 1;
            if (idx >= 0 && idx < widget.bottomTitles.length) {
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  widget.bottomTitles[idx],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  HorizontalLine _horizontalLine(double threshold) {
    return HorizontalLine(
      y: threshold,
      color: Colors.red.withOpacity(0.8),
      strokeWidth: 3,
      dashArray: [20, 2],
      label: HorizontalLineLabel(
        show: true,
        alignment: Alignment.center,
        style: const TextStyle(
          color: Colors.white,
          backgroundColor: Colors.pink,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}
