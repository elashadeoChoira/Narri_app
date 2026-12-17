import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_checkbox_row.dart';
import 'package:my_new_app/features/auth/view/aadhaar_gender_page.dart';

void main() {
  testWidgets('requires consent before choosing an Aadhaar image', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AadhaarGenderPage()));

    final buttons = find.byType(NaariButton);
    expect(tester.widget<NaariButton>(buttons.first).disabled, isTrue);
    expect(tester.widget<NaariButton>(buttons.last).disabled, isTrue);

    await tester.tap(find.byType(NaariCheckboxRow));
    await tester.pump();

    expect(tester.widget<NaariButton>(buttons.first).disabled, isFalse);
    expect(tester.widget<NaariButton>(buttons.last).disabled, isFalse);
  });
}
