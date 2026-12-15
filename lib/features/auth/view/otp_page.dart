import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_otp_boxes.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class OtpPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      resizeToAvoidBottomInset: true,
      child: BlocConsumer<AuthBloc, AuthState>(
        listenWhen: (prev, curr) => !prev.otpVerified && curr.otpVerified,
        listener: (context, state) {
          unawaited(Get.toNamed<void>(AppRoutes.experience));
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NaariEyebrow('Step 2 of 3'),
              const SizedBox(height: 16),
              Text('Enter the code', style: NaariTypography.display()),
              const SizedBox(height: 14),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text('Sent to ', style: NaariTypography.body()),
                  Text(
                    state.phone,
                    style: NaariTypography.mono(
                      size: 14,
                      color: NaariColors.ink1,
                    ),
                  ),
                  Text('. ', style: NaariTypography.body()),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Get.back<void>(),
                    child: Text(
                      'Change number',
                      style: NaariTypography.body(color: NaariColors.blue)
                          .copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              NaariOtpBoxes(
                otp: state.otp,
                onChanged: (v) =>
                    context.read<AuthBloc>().add(AuthOtpChanged(v)),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(
                    LucideIcons.info,
                    size: 16,
                    color: NaariColors.ink3,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Demo code: 482913',
                      style: NaariTypography.body(
                        size: 13,
                        color: NaariColors.ink3,
                      ),
                    ),
                  ),
                ],
              ),
              if (state.otpError) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.triangleAlert,
                      size: 16,
                      color: NaariColors.crimson,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "That code didn't match. Try 482913.",
                        style: NaariTypography.body(
                          size: 14,
                          color: NaariColors.crimson,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const Spacer(),
              NaariButton(
                label: 'Verify and continue',
                fullWidth: true,
                disabled: !state.isOtpComplete,
                trailingIcon: LucideIcons.chevronRight,
                onPressed: () =>
                    context.read<AuthBloc>().add(const AuthOtpVerified()),
              ),
              const SizedBox(height: 10),
              NaariButton(
                label: 'Resend code',
                variant: NaariButtonVariant.ghost,
                size: NaariButtonSize.md,
                fullWidth: true,
                onPressed: () =>
                    context.read<AuthBloc>().add(const AuthOtpResent()),
              ),
            ],
          );
        },
      ),
    );
  }
}
