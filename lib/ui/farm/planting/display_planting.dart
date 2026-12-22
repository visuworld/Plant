import 'package:farmassist/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:getwidget/components/appbar/gf_appbar.dart';
import 'package:getwidget/components/button/gf_icon_button.dart';
import 'package:getwidget/types/gf_button_type.dart';

class DisplayPlanting extends StatefulWidget {
  const DisplayPlanting({
    super.key,
    required this.plantName,
    required this.plantNo,
    required this.plantDate,
    required this.plantEstimate,
    required this.plantHarvest,
  });

  final String plantName;
  final String plantNo;
  final String plantDate;
  final double plantEstimate;
  final String plantHarvest;

  @override
  State<DisplayPlanting> createState() => _DisplayPlantingState();
}

class _DisplayPlantingState extends State<DisplayPlanting> {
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
          'View Planting Entry',
          style: TextStyle(color: AppTheme.nearlyWhite),
        ),
        backgroundColor: AppTheme.pastelGreen,
      ),
      body: Container(
        padding: const EdgeInsets.all(5.0),
        child: ListView(
          padding: const EdgeInsets.all(10.0),
          children: <Widget>[
            FormBuilder(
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
                    name: 'HarvestDate',
                    initialValue: widget.plantHarvest,
                    decoration: const InputDecoration(
                      labelText: 'Estimated Harvest Date',
                      icon: Icon(Icons.date_range),
                    ),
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
