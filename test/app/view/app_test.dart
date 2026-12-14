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
  });
}
