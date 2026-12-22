import 'package:farmassist/data/farm/repositories/local_farm_store.dart';

Map<DateTime, List<Map<String, dynamic>>> getHarvestEvents() {
  final Map<DateTime, List<Map<String, dynamic>>> events = {};
  for (final element in LocalFarmStore.instance.plantings.value) {
    if (element['month'] == -99) continue;
    final plantName = element['name'];
    final key = DateTime(
      element['harvestYear'] as int,
      element['harvestMonth'] as int,
      element['harvestDay'] as int,
    );
    final entry = {
      'name': 'Harvest $plantName',
      'isDone': element['harvested'] == true,
    };
    events.putIfAbsent(key, () => []).add(entry);
  }
  return events;
}
