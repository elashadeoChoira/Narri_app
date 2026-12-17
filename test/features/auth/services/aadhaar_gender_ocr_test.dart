import 'package:flutter_test/flutter_test.dart';
import 'package:my_new_app/features/auth/services/aadhaar_gender_ocr.dart';

void main() {
  test('reads the printed female marker', () {
    expect(AadhaarGenderOcr.parseGender('FEMALE'), AadhaarGender.female);
  });

  test('distinguishes male from female and transgender markers', () {
    expect(AadhaarGenderOcr.parseGender('MALE'), AadhaarGender.male);
    expect(
      AadhaarGenderOcr.parseGender('TRANSGENDER'),
      AadhaarGender.transgender,
    );
  });

  test('does not classify partial words or unreadable text', () {
    expect(AadhaarGenderOcr.parseGender('malevolent'), AadhaarGender.unknown);
    expect(AadhaarGenderOcr.parseGender(''), AadhaarGender.unknown);
  });
}
