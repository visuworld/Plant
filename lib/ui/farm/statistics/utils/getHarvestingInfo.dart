import 'package:farmassist/data/farm/repositories/local_farm_store.dart';

Map<int, String> _keys = {};
Map<String, int> _keys2 = {};

Map<int, List<Map<String, dynamic>>> getHarvesting() {
  final Map<int, List<Map<String, dynamic>>> harvesting = {};
  _keys = {};
  _keys2 = {};
  int index = 0;

  for (final element in LocalFarmStore.instance.harvestings.value) {
    if (element['month'] == -99) continue;
    final String name = element['name'] as String;
    final int qty = int.tryParse(element['harvestQuantity'].toString()) ?? 0;

    if (_keys2.containsKey(name)) {
      final int existingIdx = _keys2[name]!;
      final int oldYield = (harvesting[existingIdx]![0]['quantity'] as int);
      harvesting[existingIdx] = [
        {'name': name, 'quantity': qty + oldYield},
      ];
    } else {
      harvesting[index] = [
        {'name': name, 'quantity': qty},
      ];
      _keys2[name] = index;
      _keys[index] = name;
      index++;
    }
  }
  return harvesting;
}

Map<int, String> getKeys() => _keys;
