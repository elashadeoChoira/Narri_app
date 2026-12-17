import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_illustrations.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class IntroPage extends StatefulWidget {
  const new({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  int _videoSlideIndex = 0;
  int _horizontalDragDistance = 0;
  int _slideDirection = 1;

  void _changeSlide(
    BuildContext context, {
    required int index,
    required int currentIndex,
    required int slideCount,
  }) {
    if (index < 0 || index >= slideCount) return;

    setState(() {
      _slideDirection = index > currentIndex ? 1 : -1;
      _videoSlideIndex = index;
    });
    context.read<AuthBloc>().add(AuthIntroIndexChanged(index));
  }

  @override
  Widget build(BuildContext context) {
    final slides = Get.find<AuthRepository>().getIntroSlides();

    return NaariPageScaffold(
      scrollContent: false,
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final slide = slides[state.introIndex.clamp(0, slides.length - 1)];
          final isLast = state.introIndex >= slides.length - 1;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () =>
                        unawaited(Get.offNamed<void>(AppRoutes.welcome)),
                    child: SizedBox(
                      height: 44,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Center(
                          child: Text(
                            'Skip',
                            style: NaariTypography.uiLabel(
                              color: NaariColors.ink3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragStart: (_) => _horizontalDragDistance = 0,
                  onHorizontalDragUpdate: (details) {
                    _horizontalDragDistance += details.delta.dx.round();
                  },
                  onHorizontalDragEnd: (_) {
                    if (_horizontalDragDistance.abs() >= 40) {
                      _changeSlide(
                        context,
                        index:
                            state.introIndex +
                            (_horizontalDragDistance < 0 ? 1 : -1),
                        currentIndex: state.introIndex,
                        slideCount: slides.length,
                      );
                    }
                    _horizontalDragDistance = 0;
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                    child: AnimatedSwitcher(
                      duration: NaariMotion.sheet,
                      switchInCurve: NaariMotion.ease,
                      transitionBuilder: (child, animation) {
                        final isIncoming =
                            child.key == ValueKey<int>(slide.index);
                        final offset = isIncoming
                            ? _slideDirection.toDouble()
                            : -_slideDirection.toDouble();
                        return SlideTransition(
                          position: animation.drive(
                            Tween<Offset>(
                              begin: Offset(offset, 0),
                              end: Offset.zero,
                            ).chain(CurveTween(curve: NaariMotion.ease)),
                          ),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: SingleChildScrollView(
                        key: ValueKey<int>(slide.index),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 296,
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: slide.bgColor,
                                borderRadius: NaariRadii.cardRadius,
                              ),
                              child: NaariIntroIllustration(
                                slideIndex: slide.index,
                                playVideo: _videoSlideIndex == slide.index,
                              ),
                            ),
                            const SizedBox(height: 20),
                            NaariEyebrow(
                              slide.eyebrow,
                              color: slide.eyebrowColor,
                            ),
                            const SizedBox(height: 14),
                            Text(slide.title, style: NaariTypography.display()),
                            const SizedBox(height: 14),
                            Text(
                              slide.body,
                              style: NaariTypography.body(size: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: List<Widget>.generate(slides.length, (i) {
                          final active = i == state.introIndex;
                          return AnimatedContainer(
                            duration: NaariMotion.sheet,
                            curve: NaariMotion.ease,
                            margin: const EdgeInsets.only(right: 6),
                            height: 6,
                            width: active ? 28 : 8,
                            decoration: BoxDecoration(
                              color: active
                                  ? NaariColors.crimson
                                  : NaariColors.line2,
                              borderRadius: NaariRadii.pillRadius,
                            ),
                          );
                        }),
                      ),
                    ),
                    NaariButton(
                      label: isLast ? 'Get started' : 'Next',
                      trailingIcon: LucideIcons.chevronRight,
                      onPressed: () {
                        if (isLast) {
                          unawaited(Get.offNamed<void>(AppRoutes.welcome));
                        } else {
                          _changeSlide(
                            context,
                            index: state.introIndex + 1,
                            currentIndex: state.introIndex,
                            slideCount: slides.length,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
