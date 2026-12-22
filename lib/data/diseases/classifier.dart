import 'dart:math';
import 'dart:typed_data';

class PredictionCategory {
  const PredictionCategory(this.label, this.score);

  final String label;
  final double score;
}

/// Web-compatible classifier interface.
/// On mobile/native builds, a TFLite interpreter can be plugged in.
/// On web/localhost, a deterministic demo prediction is returned from the
/// image bytes using the exact labels in `assets/dict.txt`.
abstract class Classifier {
  static const List<String> diseaseLabels = [
    'Corn Common Rust',
    'Corn Gray Leaf Spot',
    'Potato Early Blight',
    'Strawberry Leaf Scorch',
    'Tomato Leaf Mold',
    'Tomato Mosaic Virus',
  ];

  PredictionCategory predict(Uint8List imageBytes) {
    if (imageBytes.isEmpty) {
      return const PredictionCategory('Healthy', 0.92);
    }
    int hash = 0;
    final sampleCount = min(imageBytes.length, 256);
    for (int i = 0; i < sampleCount; i++) {
      hash = (hash + imageBytes[i] * (i + 1)) & 0x7fffffff;
    }
    final label = diseaseLabels[hash % diseaseLabels.length];
    final score = 0.72 + ((hash % 24) / 100.0);
    return PredictionCategory(label, score);
  }

  void close() {}
}
