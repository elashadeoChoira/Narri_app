import 'dart:async';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/routes/app_routes.dart';

/// GetX-powered navigation & route-state coordinator.
///
/// Tracks [currentRoute] reactively so the persistent bottom bars
/// (player bar and docked session bar) update automatically on route changes.
class NaariNavigationService extends GetxController {
  final RxString currentRoute = AppRoutes.language.obs;

  void onRouteChanged(String? route) {
    if (route != null && route.isNotEmpty) {
      currentRoute.value = route;
    }
  }

  void toNamed(String route, {dynamic arguments}) {
    unawaited(Get.toNamed<void>(route, arguments: arguments));
  }

  void offNamed(String route, {dynamic arguments}) {
    unawaited(Get.offNamed<void>(route, arguments: arguments));
  }

  void offAllNamed(String route, {dynamic arguments}) {
    unawaited(Get.offAllNamed<void>(route, arguments: arguments));
  }

  void back<T>({T? result}) {
    Get.back<T>(result: result);
  }

  void playClickFeedback({required bool accent}) {
    if (accent) {
      unawaited(HapticFeedback.mediumImpact());
    } else {
      unawaited(HapticFeedback.selectionClick());
    }
  }
}
