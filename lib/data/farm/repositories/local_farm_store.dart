import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

/// In-memory store backing planting, harvesting, calendar events, and yield
/// statistics when running Farmassist locally without Firebase.
class LocalFarmStore {
  LocalFarmStore._() {
    _seed();
  }

  static final LocalFarmStore instance = LocalFarmStore._();

  final ValueNotifier<List<Map<String, dynamic>>> plantings =
      ValueNotifier<List<Map<String, dynamic>>>([]);
  final ValueNotifier<List<Map<String, dynamic>>> harvestings =
      ValueNotifier<List<Map<String, dynamic>>>([]);

  static const List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  void _seed() {
    final now = DateTime.now();
    final fmt = DateFormat('dd-MM-yyyy');

    final p1 = now.subtract(const Duration(days: 42));
    final p1H = p1.add(const Duration(days: 56));
    final p2 = now.subtract(const Duration(days: 20));
    final p2H = p2.add(const Duration(days: 49));
    final p3 = now.subtract(const Duration(days: 65));
    final p3H = p3.add(const Duration(days: 63));

    plantings.value = [
      {
        'id': 'seed-p1',
        'name': 'tomato',
        'noOfPlants': '120',
        'date': fmt.format(p1),
        'estimatedHarvest': 8.0,
        'monthEN': months[p1.month - 1],
        'month': p1.month,
        'year': p1.year,
        'day': p1.day,
        'week': p1.weekday,
        'harvestDate': fmt.format(p1H),
        'harvested': false,
        'harvestMonth': p1H.month,
        'harvestDay': p1H.day,
        'harvestYear': p1H.year,
      },
      {
        'id': 'seed-p2',
        'name': 'corn',
        'noOfPlants': '200',
        'date': fmt.format(p2),
        'estimatedHarvest': 7.0,
        'monthEN': months[p2.month - 1],
        'month': p2.month,
        'year': p2.year,
        'day': p2.day,
        'week': p2.weekday,
        'harvestDate': fmt.format(p2H),
        'harvested': false,
        'harvestMonth': p2H.month,
        'harvestDay': p2H.day,
        'harvestYear': p2H.year,
      },
      {
        'id': 'seed-p3',
        'name': 'potato',
        'noOfPlants': '150',
        'date': fmt.format(p3),
        'estimatedHarvest': 9.0,
        'monthEN': months[p3.month - 1],
        'month': p3.month,
        'year': p3.year,
        'day': p3.day,
        'week': p3.weekday,
        'harvestDate': fmt.format(p3H),
        'harvested': true,
        'harvestMonth': p3H.month,
        'harvestDay': p3H.day,
        'harvestYear': p3H.year,
      },
    ];

    harvestings.value = [
      {
        'id': 'seed-h1',
        'name': 'potato',
        'noOfPlants': '150',
        'date': fmt.format(p3),
        'estimatedHarvest': 9.0,
        'month': p3H.month,
        'year': p3H.year,
        'day': p3H.day,
        'week': p3H.weekday,
        'harvestQuantity': '85',
        'harvestDate': fmt.format(p3H),
      },
      {
        'id': 'seed-h2',
        'name': 'tomato',
        'noOfPlants': '90',
        'date': fmt.format(now.subtract(const Duration(days: 80))),
        'estimatedHarvest': 8.0,
        'month': now.month,
        'year': now.year,
        'day': now.day,
        'week': now.weekday,
        'harvestQuantity': '62',
        'harvestDate': fmt.format(now.subtract(const Duration(days: 24))),
      },
      {
        'id': 'seed-h3',
        'name': 'corn',
        'noOfPlants': '180',
        'date': fmt.format(now.subtract(const Duration(days: 90))),
        'estimatedHarvest': 7.0,
        'month': now.month,
        'year': now.year,
        'day': now.day,
        'week': now.weekday,
        'harvestQuantity': '110',
        'harvestDate': fmt.format(now.subtract(const Duration(days: 40))),
      },
    ];
  }

  void addPlanting(Map<String, dynamic> data) {
    final id = 'p-${DateTime.now().millisecondsSinceEpoch}';
    plantings.value = [
      ...plantings.value,
      {'id': id, ...data},
    ];
  }

  void markPlantingHarvested(String id) {
    plantings.value = plantings.value.map((p) {
      if (p['id'] == id) {
        return {...p, 'harvested': true};
      }
      return p;
    }).toList();
  }

  void addHarvesting(Map<String, dynamic> data) {
    final id = 'h-${DateTime.now().millisecondsSinceEpoch}';
    harvestings.value = [
      ...harvestings.value,
      {'id': id, ...data},
    ];
  }
}
