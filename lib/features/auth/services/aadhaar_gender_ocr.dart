import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

enum AadhaarGender { female, male, transgender, unknown }

class AadhaarGenderOcr {
  Future<AadhaarGender> readGender(String imagePath) async {
    final recognizer = TextRecognizer();
    try {
      final recognizedText = await recognizer.processImage(
        InputImage.fromFilePath(imagePath),
      );
      return parseGender(recognizedText.text);
    } finally {
      await recognizer.close();
    }
  }

  static AadhaarGender parseGender(String recognizedText) {
    final words = recognizedText
        .toLowerCase()
        .replaceAll(RegExp('[^a-z]+'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .toSet();

    if (words.contains('transgender')) return AadhaarGender.transgender;
    if (words.contains('female')) return AadhaarGender.female;
    if (words.contains('male')) return AadhaarGender.male;
    return AadhaarGender.unknown;
  }
}
