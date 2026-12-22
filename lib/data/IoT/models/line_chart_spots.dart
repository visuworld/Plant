import 'package:farmassist/utils/fixed_sized_queue.dart';
import 'package:fl_chart/fl_chart.dart';

/// A wrapper of [FixedSizedQueue] that stores coordinates
/// of points in a real-time line chart plot.
class LineChartSpots {
  LineChartSpots(int size) : _spots = FixedSizedQueue<FlSpot>(size);

  final FixedSizedQueue<FlSpot> _spots;

  void add(String value) {
    final double y = double.tryParse(value) ?? 0.0;
    final bool pushForward = _spots.length == _spots.size;

    _spots.add(FlSpot((_spots.length + 1).toDouble(), y));

    if (pushForward) {
      _spots.queue = _spots.queue.map((s) => FlSpot(s.x - 1, s.y)).toList();
    }
  }

  int get length => _spots.length;
  List<FlSpot> toList() => _spots.toList();
}
