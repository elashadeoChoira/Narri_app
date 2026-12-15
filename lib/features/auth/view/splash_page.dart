import 'dart:async';
import 'dart:math' as math;

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2600), _goToIntro);
  }

  void _goToIntro() {
    if (mounted) {
      unawaited(Get.offNamed<void>(AppRoutes.intro));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return NaariPageScaffold(
      safeTop: false,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToIntro,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: NaariMotion.hero,
          curve: NaariMotion.ease,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 14 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: math.min(400, screenHeight * 0.52),
                color: NaariColors.crimson,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Expanded(
                      child: Image.asset(
                        'assets/images/singer-lineart-cream.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Made for women who sing.',
                        style: NaariTypography.display(
                          size: 30,
                          color: NaariColors.creamText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Image.asset(
                'assets/images/naari-lockup.png',
                width: 200,
                fit: BoxFit.contain,
              ),
              const Spacer(),
              Column(
                children: [
                  const NaariEyebrow('Powered by', color: NaariColors.ink3),
                  const SizedBox(height: 6),
                  Text(
                    'Choira Musictech Pvt. Ltd.',
                    style: NaariTypography.uiLabel(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'in collaboration with Universal Music India',
                    style: NaariTypography.mono(
                      size: 11,
                      color: NaariColors.mutedOnDark1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
