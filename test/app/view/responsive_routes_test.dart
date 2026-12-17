import 'dart:async';
import 'dart:ui' show Size;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show RenderFlex;
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/app.dart';
import 'package:my_new_app/app/routes/app_routes.dart';

void main() {
  testWidgets('routes render without overflow on a phone with large text', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    tester.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    addTearDown(Get.reset);

    await tester.pumpWidget(const App());
    await _finishRouteTransition(tester, route: AppRoutes.language);
    _expectNoLayoutException(tester, AppRoutes.language);

    for (final route in _routes.skip(1)) {
      unawaited(Get.toNamed<void>(route));
      await _finishRouteTransition(tester, route: route);
      _expectNoLayoutException(tester, route);

      Get.back<void>();
      await _finishRouteTransition(tester, route: 'return from $route');
      _expectNoLayoutException(tester, 'return from $route');
    }
  });
}

const List<String> _routes = [
  AppRoutes.language,
  AppRoutes.splash,
  AppRoutes.intro,
  AppRoutes.welcome,
  AppRoutes.name,
  AppRoutes.otp,
  AppRoutes.experience,
  AppRoutes.aadhaarGender,
  AppRoutes.home,
  AppRoutes.profile,
  AppRoutes.projects,
  AppRoutes.project,
  AppRoutes.addDemo,
  AppRoutes.lyrics,
  AppRoutes.record,
  AppRoutes.scale,
  AppRoutes.aiModel,
  AppRoutes.buildDemo,
  AppRoutes.playback,
  AppRoutes.producers,
  AppRoutes.chat,
  AppRoutes.studios,
  AppRoutes.book,
  AppRoutes.confirm,
  AppRoutes.finalTrack,
];

Future<void> _finishRouteTransition(
  WidgetTester tester, {
  required String route,
}) async {
  await tester.pump();
  _expectNoLayoutException(tester, route);
  await tester.pump(const Duration(milliseconds: 350));
  _expectNoLayoutException(tester, route);
  await tester.pump();
  _expectNoLayoutException(tester, route);
}

void _expectNoLayoutException(WidgetTester tester, String route) {
  final exception = tester.takeException();
  if (exception != null) {
    final details = exception is FlutterError
        ? exception.toStringDeep()
        : exception.toString();
    final overflowingFlexes = tester.allElements
        .map((element) => element.findRenderObject())
        .whereType<RenderFlex>()
        .map((flex) => flex.toStringDeep())
        .where((tree) => tree.contains('OVERFLOWING'))
        .join('\n');
    fail('Layout exception on $route:\n$details\n$overflowingFlexes');
  }
}
