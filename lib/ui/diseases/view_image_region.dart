import 'dart:async';
import 'dart:typed_data';

import 'package:farmassist/app_theme.dart';
import 'package:farmassist/data/diseases/classifier.dart';
import 'package:farmassist/data/diseases/disease_detection_model.dart';
import 'package:farmassist/ui/diseases/diagnosis.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';

class ViewImageRegion extends StatefulWidget {
  const ViewImageRegion({super.key, required this.diagnosis});

  final Diagnosis diagnosis;

  @override
  State<ViewImageRegion> createState() => _ViewImageRegionState();
}

class _ViewImageRegionState extends State<ViewImageRegion> {
  Uint8List? _imageBytes;
  late final Classifier _classifier;
  final Logger _logger = Logger();
  final ImagePicker _picker = ImagePicker();
  PredictionCategory? _category;

  Future<void> _onImageButtonPressed(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile == null) return;
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
      _predict(bytes);
    } catch (e) {
      _logger.w('Image pick failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not select image: $e')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _classifier = DiseaseDetectionModel();
  }

  void _predict(Uint8List imageBytes) {
    final prediction = _classifier.predict(imageBytes);

    setState(() {
      _category = prediction;
    });

    if (_category != null && _category!.score > 0.5) {
      Future.delayed(
        Duration.zero,
        () => widget.diagnosis.update(
          _category!.label,
          (_category!.score * 100).toStringAsFixed(2),
        ),
      );
    } else {
      Future.delayed(
        Duration.zero,
        () => widget.diagnosis.update('Healthy', null),
      );
    }
  }

  void _cancelImage() {
    setState(() {
      _imageBytes = null;
      _category = null;
    });
    Future.delayed(
      Duration.zero,
      () => widget.diagnosis.update('Disease', null),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: <Widget>[
          Container(
            height: 224.0,
            width: 224.0,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 20),
              borderRadius: BorderRadius.circular(18),
              color: Colors.white,
            ),
            child: Center(
              child: _imageBytes == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.eco_outlined,
                            size: 40, color: Colors.green),
                        const SizedBox(height: 8),
                        const Text(
                          'No image selected',
                          textAlign: TextAlign.center,
                          style: AppTheme.bodyText1,
                        ),
                        if (kIsWeb) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Web demo classifier active',
                            textAlign: TextAlign.center,
                            style: AppTheme.caption.copyWith(fontSize: 10),
                          ),
                        ],
                      ],
                    )
                  : Image.memory(
                      _imageBytes!,
                      height: 224.0,
                      width: 224.0,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          SizedBox(
            height: 90.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _buildButton(
                  const Icon(Icons.add_a_photo_outlined),
                  () => _onImageButtonPressed(ImageSource.camera),
                ),
                _buildButton(
                  const Icon(Icons.image_outlined),
                  () => _onImageButtonPressed(ImageSource.gallery),
                ),
                _buildButton(
                  const Icon(Icons.image_not_supported_outlined),
                  _cancelImage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(Icon icon, VoidCallback callback) {
    return ClipOval(
      child: Material(
        color: Colors.white,
        child: InkWell(
          splashColor: Colors.lightGreenAccent[100],
          onTap: callback,
          child: SizedBox(
            width: 56,
            height: 56,
            child: icon,
          ),
        ),
      ),
    );
  }
}
