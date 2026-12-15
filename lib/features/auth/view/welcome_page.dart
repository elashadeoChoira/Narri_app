import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_checkbox_row.dart';
import 'package:my_new_app/core/widgets/elements/naari_illustrations.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class WelcomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const Positioned.fill(
                      top: 24,
                      bottom: 48,
                      child: IgnorePointer(child: NaariWelcomeLineArt()),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(28, 32, 28, 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/umg-crest.png',
                            height: 52,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 20),
                          Image.asset(
                            'assets/images/naari-wordmark.png',
                            width: 220,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'her voice to the world',
                            textAlign: TextAlign.center,
                            style: NaariTypography.display(
                              size: 38,
                              color: NaariColors.crimson,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 280),
                            child: Text(
                              'Sing once. We build the song around your voice.',
                              textAlign: TextAlign.center,
                              style: NaariTypography.body(size: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
                child: Column(
                  children: [
                    NaariCheckboxRow(
                      checked: state.agreeSignup,
                      onToggle: () => context.read<AuthBloc>().add(
                        const AuthAgreeSignupToggled(),
                      ),
                      labelSpan: TextSpan(
                        children: [
                          const TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'terms & conditions',
                            style: NaariTypography.body(
                              size: 13,
                              color: NaariColors.blue,
                              height: 1.4,
                            ).copyWith(decoration: TextDecoration.underline),
                          ),
                          const TextSpan(text: ' and the '),
                          TextSpan(
                            text: 'privacy policy',
                            style: NaariTypography.body(
                              size: 13,
                              color: NaariColors.blue,
                              height: 1.4,
                            ).copyWith(decoration: TextDecoration.underline),
                          ),
                          const TextSpan(text: '.'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    NaariButton(
                      label: 'Sign up as a singer',
                      fullWidth: true,
                      disabled: !state.agreeSignup,
                      trailingIcon: LucideIcons.chevronRight,
                      onPressed: () =>
                          unawaited(Get.toNamed<void>(AppRoutes.name)),
                    ),
                    const SizedBox(height: 8),
                    NaariButton(
                      label: 'Already a member? Sign in',
                      variant: NaariButtonVariant.ghost,
                      fullWidth: true,
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          const AuthSignInBypassed(),
                        );
                        unawaited(Get.offAllNamed<void>(AppRoutes.home));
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
