import 'package:farmassist/data/farm/repositories/local_farm_store.dart';
import 'package:intl/intl.dart';

void harvestData(Map<String, dynamic> obj) {
  final DateTime harvestDt = obj['harvestDate'] as DateTime;
  final DateFormat formatter = DateFormat('dd-MM-yyyy');
  final String harvestDate = formatter.format(harvestDt);

  final Map<String, dynamic> data = {
    'name': obj['plantName'],
    'noOfPlants': obj['plantNumber'],
    'date': obj['plantDate'],
    'estimatedHarvest': obj['plantEstimated'],
    'month': harvestDt.month,
    'year': harvestDt.year,
    'day': harvestDt.day,
    'week': harvestDt.weekday,
    'harvestQuantity': obj['harvestQuantity'].toString(),
    'harvestDate': harvestDate,
  };

  LocalFarmStore.instance.addHarvesting(data);
}

void updatePlanting(String id) {
  LocalFarmStore.instance.markPlantingHarvested(id);
}
