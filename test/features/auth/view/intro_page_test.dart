import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/view/intro_page.dart';

void main() {
  testWidgets('keeps intro content scrollable at large text sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);
    Get.put<AuthRepository>(const AuthRepository());
    addTearDown(Get.reset);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: Size(390, 844),
              textScaler: TextScaler.linear(1.4),
            ),
            child: IntroPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final scrollView = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(AnimatedSwitcher),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollView.position.maxScrollExtent, greaterThan(0));
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -180),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Next'), findsOneWidget);
  });
}
