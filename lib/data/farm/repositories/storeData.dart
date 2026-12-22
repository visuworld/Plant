import 'package:farmassist/data/farm/repositories/local_farm_store.dart';
import 'package:intl/intl.dart';

const List<String> months = LocalFarmStore.months;

void addData(Map<String, dynamic> obj) {
  final DateTime dt = obj['plantDate'] as DateTime;
  final DateFormat formatter = DateFormat('dd-MM-yyyy');
  final String formatted = formatter.format(dt);

  final double estimate = (obj['plantEstimated'] as num).toDouble();
  final int day = estimate.round() * 7;
  final DateTime futureDate = dt.add(Duration(days: day));
  final String harvestDate = formatter.format(futureDate);

  final String name = (obj['plantName'] as String).toLowerCase();

  final Map<String, dynamic> data = {
    'name': name,
    'noOfPlants': obj['plantNumber'],
    'date': formatted,
    'estimatedHarvest': estimate,
    'monthEN': months[dt.month - 1],
    'month': dt.month,
    'year': dt.year,
    'day': dt.day,
    'week': dt.weekday,
    'harvestDate': harvestDate,
    'harvested': false,
    'harvestMonth': futureDate.month,
    'harvestDay': futureDate.day,
    'harvestYear': futureDate.year,
  };

  LocalFarmStore.instance.addPlanting(data);
}
