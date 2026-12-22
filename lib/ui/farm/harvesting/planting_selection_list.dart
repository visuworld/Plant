import 'package:farmassist/data/farm/repositories/local_farm_store.dart';
import 'package:farmassist/data/farm/utils/weather_strings.dart';
import 'package:farmassist/ui/farm/harvesting/form_storeHarvesting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:getwidget/components/appbar/gf_appbar.dart';
import 'package:getwidget/components/button/gf_icon_button.dart';
import 'package:getwidget/components/list_tile/gf_list_tile.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:page_transition/page_transition.dart';

import '../../../app_theme.dart';

class PlantingSelectionList extends StatefulWidget {
  const PlantingSelectionList({super.key});

  @override
  State<PlantingSelectionList> createState() => _PlantingSelectionListState();
}

class _PlantingSelectionListState extends State<PlantingSelectionList> {
  String? _option;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GFAppBar(
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70.0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: FormBuilderDropdown<String>(
                  name: 'month',
                  decoration: const InputDecoration(labelText: 'Month'),
                  onChanged: (value) => setState(() => _option = value),
                  hint: const Text('Select Month'),
                  items: LocalFarmStore.months
                      .map((month) => DropdownMenuItem<String>(
                            value: month,
                            child: Text(month),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
        leading: GFIconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
          type: GFButtonType.transparent,
        ),
        title: const Text(
          'Create Harvesting Entry',
          style: TextStyle(color: AppTheme.nearlyBlack),
        ),
        backgroundColor: AppTheme.nearlyWhite,
      ),
      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: LocalFarmStore.instance.plantings,
        builder: (context, allItems, _) {
          final items = allItems
              .where((e) =>
                  e['harvested'] == false &&
                  (_option == null || e['monthEN'] == _option))
              .toList();

          if (items.isEmpty) {
            return const Center(
              child: Text('No unharvested planting entries found.'),
            );
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final doc = items[index];
              final String docID = doc['id'].toString();
              final String itemTitle = doc['name'].toString();
              final String date = doc['date'].toString();
              final String harvest = doc['harvestDate'].toString();
              final String number = doc['noOfPlants'].toString();
              final double est = (doc['estimatedHarvest'] as num).toDouble();
              final int month = doc['month'] as int;

              return GFListTile(
                padding: const EdgeInsets.all(10.0),
                titleText: Strings.toTitleCase(itemTitle),
                subTitleText: date,
                color: Colors.blueGrey[100],
                icon: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition(
                      type: PageTransitionType.leftToRightWithFade,
                      child: StoreHarvesting(
                        documentID: docID,
                        plantName: itemTitle,
                        plantNo: number,
                        plantDate: date,
                        plantEstimate: est,
                        plantHarvest: harvest,
                        plantMonth: month,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
