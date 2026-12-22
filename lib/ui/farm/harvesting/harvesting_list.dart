import 'package:farmassist/data/farm/repositories/local_farm_store.dart';
import 'package:farmassist/data/farm/utils/weather_strings.dart';
import 'package:farmassist/ui/farm/harvesting/display_harvesting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:getwidget/components/appbar/gf_appbar.dart';
import 'package:getwidget/components/button/gf_icon_button.dart';
import 'package:getwidget/components/list_tile/gf_list_tile.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:page_transition/page_transition.dart';

import '../../../app_theme.dart';

class HarvestList extends StatefulWidget {
  const HarvestList({super.key});

  @override
  State<HarvestList> createState() => _HarvestListState();
}

class _HarvestListState extends State<HarvestList> {
  String? _option;

  int convert(String month) => LocalFarmStore.months.indexOf(month) + 1;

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
          'View Harvesting Entry',
          style: TextStyle(color: AppTheme.nearlyBlack),
        ),
        backgroundColor: AppTheme.nearlyWhite,
      ),
      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: LocalFarmStore.instance.harvestings,
        builder: (context, allItems, _) {
          final items = _option == null
              ? allItems
              : allItems.where((e) => e['month'] == convert(_option!)).toList();

          if (items.isEmpty) {
            return const Center(child: Text('No harvesting entries found.'));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final doc = items[index];
              final String itemTitle = doc['name'].toString();
              final String date = doc['harvestDate'].toString();
              final String harvest = doc['harvestDate'].toString();
              final String number = doc['noOfPlants'].toString();
              final double est = (doc['estimatedHarvest'] as num).toDouble();
              final String yieldQty = doc['harvestQuantity'].toString();

              return GFListTile(
                padding: const EdgeInsets.all(10.0),
                titleText: Strings.toTitleCase(itemTitle),
                subTitleText: '$date  •  Yield: $yieldQty',
                color: Colors.blueGrey[100],
                icon: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    PageTransition(
                      type: PageTransitionType.leftToRightWithFade,
                      child: DisplayHarvesting(
                        documentID: doc['id'].toString(),
                        plantName: itemTitle,
                        plantDate: date,
                        plantQuantity: yieldQty,
                        plantEstimate: est,
                        plantNo: number,
                        plantHarvest: harvest,
                        plantMonth: doc['month'] as int,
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
