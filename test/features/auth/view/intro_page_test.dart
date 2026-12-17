import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/widgets/elements/naari_illustrations.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/view/intro_page.dart';

void main() {
  testWidgets('intro videos are bundled as Flutter assets', (tester) async {
    for (final asset in const [
      'assets/images/wireless_line_draw_4x.mp4',
      'assets/images/audio_controls_4x.mp4',
      'assets/images/global_voice_4x.mp4',
    ]) {
      expect((await rootBundle.load(asset)).lengthInBytes, greaterThan(0));
    }
  });

  testWidgets('intro illustration renders static line art before Next', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SizedBox(
          width: 320,
          height: 240,
          child: NaariIntroIllustration(slideIndex: 0),
        ),
      ),
    );

    expect(
      find.descendant(
        of: find.byType(NaariIntroIllustration),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('plays the first slide video and supports swiping back', (
    tester,
  ) async {
    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);
    Get.put<AuthRepository>(const AuthRepository());
    addTearDown(Get.reset);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(home: IntroPage()),
      ),
    );
    await tester.pumpAndSettle();

    final firstSlide = tester
        .widgetList<NaariIntroIllustration>(find.byType(NaariIntroIllustration))
        .single;
    expect(firstSlide.playVideo, isTrue);

    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final nextSlide = tester
        .widgetList<NaariIntroIllustration>(find.byType(NaariIntroIllustration))
        .singleWhere((illustration) => illustration.slideIndex == 1);
    expect(nextSlide.playVideo, isTrue);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(160, 0));
    await tester.pumpAndSettle();

    expect(authBloc.state.introIndex, 0);
    final returnedSlide = tester
        .widgetList<NaariIntroIllustration>(find.byType(NaariIntroIllustration))
        .singleWhere((illustration) => illustration.slideIndex == 0);
    expect(returnedSlide.playVideo, isTrue);
  });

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
