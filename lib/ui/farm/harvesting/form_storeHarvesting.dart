import 'package:farmassist/data/farm/repositories/harvest_storeData.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:getwidget/components/appbar/gf_appbar.dart';
import 'package:getwidget/components/button/gf_icon_button.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:intl/intl.dart';

import '../../../app_theme.dart';

class StoreHarvesting extends StatefulWidget {
  const StoreHarvesting({
    super.key,
    required this.documentID,
    required this.plantName,
    required this.plantNo,
    required this.plantDate,
    required this.plantEstimate,
    required this.plantHarvest,
    required this.plantMonth,
  });

  final String documentID;
  final String plantName;
  final String plantNo;
  final String plantDate;
  final double plantEstimate;
  final String plantHarvest;
  final int plantMonth;

  @override
  State<StoreHarvesting> createState() => _StoreHarvestingState();
}

class _StoreHarvestingState extends State<StoreHarvesting> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GFAppBar(
        leading: GFIconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
          type: GFButtonType.transparent,
        ),
        title: const Text(
          'Create Harvesting Entry',
          style: TextStyle(color: AppTheme.nearlyWhite),
        ),
        backgroundColor: AppTheme.pastelGreen,
      ),
      body: Container(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10.0),
                children: <Widget>[
                  FormBuilder(
                    key: _formKey,
                    child: Column(
                      children: <Widget>[
                        FormBuilderTextField(
                          readOnly: true,
                          initialValue: widget.plantName,
                          name: 'plantName',
                          decoration: const InputDecoration(
                            labelText: 'Plant Name',
                            icon: Icon(Icons.local_florist_outlined),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FormBuilderTextField(
                          readOnly: true,
                          name: 'plantNumber',
                          initialValue: widget.plantNo,
                          decoration: const InputDecoration(
                            labelText: 'No. of Plants',
                            icon: Icon(Icons.format_list_numbered),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FormBuilderTextField(
                          readOnly: true,
                          name: 'plantDate',
                          initialValue: widget.plantDate,
                          decoration: const InputDecoration(
                            labelText: 'Date',
                            icon: Icon(Icons.date_range),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FormBuilderSlider(
                          enabled: false,
                          name: 'plantEstimated',
                          min: 1.0,
                          max: 12.0,
                          initialValue: widget.plantEstimate.clamp(1.0, 12.0),
                          divisions: 11,
                          activeColor: Colors.red,
                          inactiveColor: Colors.pink[100],
                          decoration: const InputDecoration(
                            labelText: 'Estimated Harvest Date (weeks)',
                            icon: Icon(Icons.timelapse),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FormBuilderTextField(
                          readOnly: true,
                          name: 'plantEstimatedDate',
                          initialValue: widget.plantHarvest,
                          decoration: const InputDecoration(
                            labelText: 'Estimated Harvest Date',
                            icon: Icon(Icons.date_range),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Divider(color: Colors.black, height: 10.0),
                        const SizedBox(height: 10),
                        FormBuilderTextField(
                          name: 'harvestQuantity',
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'This field cannot be empty.';
                            }
                            if (int.tryParse(v.trim()) == null) {
                              return 'Enter numbers only.';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Harvest Yield',
                            icon: Icon(Icons.format_list_numbered),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FormBuilderDateTimePicker(
                          name: 'harvestDate',
                          format: DateFormat('dd-MM-yyyy'),
                          currentDate: DateTime.now(),
                          inputType: InputType.date,
                          initialValue: DateTime.now(),
                          lastDate: DateTime.now(),
                          decoration: const InputDecoration(
                            labelText: 'Harvest Date',
                            icon: Icon(Icons.date_range),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: MaterialButton(
                          color: Colors.red,
                          child: const Text('Reset',
                              style: TextStyle(color: Colors.white)),
                          onPressed: () => _formKey.currentState?.reset(),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: MaterialButton(
                          color: Theme.of(context).colorScheme.secondary,
                          child: const Text('Submit',
                              style: TextStyle(color: Colors.white)),
                          onPressed: () {
                            if (_formKey.currentState?.saveAndValidate() ??
                                false) {
                              updatePlanting(widget.documentID);
                              harvestData(_formKey.currentState!.value);
                              Navigator.pop(context);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
