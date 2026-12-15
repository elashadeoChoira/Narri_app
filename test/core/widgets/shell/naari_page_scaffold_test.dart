import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';

void main() {
  group('NaariPageScaffold', () {
    testWidgets('uses the available width on phone-sized screens', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: NaariPageScaffold(
            child: SizedBox(key: ValueKey('page-content'), height: 24),
          ),
        ),
      );

      expect(
        tester.getSize(find.byKey(const ValueKey('page-content'))).width,
        390,
      );
    });

    testWidgets('centers content within tablet and desktop width limits', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(800, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: NaariPageScaffold(
            child: SizedBox(key: ValueKey('page-content'), height: 24),
          ),
        ),
      );

      final tabletContent = tester.getRect(
        find.byKey(const ValueKey('page-content')),
      );
      expect(tabletContent.width, 720);
      expect(tabletContent.center.dx, 400);

      tester.view.physicalSize = const Size(1440, 900);
      await tester.pump();

      final desktopContent = tester.getRect(
        find.byKey(const ValueKey('page-content')),
      );
      expect(desktopContent.width, 960);
      expect(desktopContent.center.dx, 720);
    });

    testWidgets('allows content to scroll on compact-height screens', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 480);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: NaariPageScaffold(
            child: Column(
              children: [
                SizedBox(height: 700, child: Text('Long content')),
                Spacer(),
              ],
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      await tester.drag(find.text('Long content'), const Offset(0, -200));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
