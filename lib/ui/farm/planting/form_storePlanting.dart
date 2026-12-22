import 'package:farmassist/app_theme.dart';
import 'package:farmassist/data/farm/repositories/storeData.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:getwidget/components/appbar/gf_appbar.dart';
import 'package:getwidget/components/button/gf_icon_button.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:intl/intl.dart';

class formStorePlanting extends StatefulWidget {
  const formStorePlanting({super.key});

  @override
  State<formStorePlanting> createState() => _formStorePlantingState();
}

class _formStorePlantingState extends State<formStorePlanting> {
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
          'Create Planting Entry',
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
              key: _formKey,
              child: Column(
                children: <Widget>[
                  FormBuilderTextField(
                    name: 'plantName',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required.' : null,
                    decoration: const InputDecoration(
                      labelText: 'Plant Name',
                      icon: Icon(Icons.local_florist_outlined),
                    ),
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 10),
                  FormBuilderTextField(
                    name: 'plantNumber',
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Required.';
                      if (int.tryParse(v.trim()) == null) {
                        return 'Enter numbers only.';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'No. of Plants',
                      icon: Icon(Icons.format_list_numbered),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FormBuilderDateTimePicker(
                    name: 'plantDate',
                    format: DateFormat('dd-MM-yyyy'),
                    currentDate: DateTime.now(),
                    inputType: InputType.date,
                    initialValue: DateTime.now(),
                    lastDate: DateTime.now(),
                    decoration: const InputDecoration(
                      labelText: 'Date',
                      icon: Icon(Icons.date_range),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FormBuilderSlider(
                    name: 'plantEstimated',
                    min: 1.0,
                    max: 12.0,
                    initialValue: 5.0,
                    divisions: 11,
                    activeColor: Colors.red,
                    inactiveColor: Colors.pink[100],
                    decoration: const InputDecoration(
                      labelText: 'Estimated Harvest Date (weeks)',
                      icon: Icon(Icons.timelapse),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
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
                      if (_formKey.currentState?.saveAndValidate() ?? false) {
                        addData(_formKey.currentState!.value);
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
    );
  }
}
