import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:my_new_app/app/app.dart';
import 'package:my_new_app/features/auth/view/language_page.dart';

void main() {
  group('App', () {
    testWidgets('renders the language page', (tester) async {
      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();
      expect(find.byType(LanguagePage), findsOneWidget);
    });

    testWidgets('renders without overflow on compact phones', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 480);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();

      expect(find.byType(LanguagePage), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
