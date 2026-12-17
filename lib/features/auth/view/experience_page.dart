import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/experience_level_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_event.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';

class ExperiencePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = Get.find<AuthRepository>().getExperienceLevels();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NaariEyebrow('One question'),
              const SizedBox(height: 16),
              Text(
                'Have you ever made a song before?',
                style: NaariTypography.display(),
              ),
              const SizedBox(height: 16),
              Text(
                'No wrong answer. It only changes how much we explain.',
                style: NaariTypography.body(),
              ),
              const SizedBox(height: 20),
              ...levels.map(
                (lv) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ExperienceLevelCard(
                    level: lv,
                    selected: state.experienceLevel == lv.label,
                    onTap: () => context.read<AuthBloc>().add(
                      AuthExperienceSelected(lv.label),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              NaariButton(
                label: 'Start your journey',
                fullWidth: true,
                disabled: state.experienceLevel == null,
                trailingIcon: LucideIcons.chevronRight,
                onPressed: () =>
                    unawaited(Get.offAllNamed<void>(AppRoutes.aadhaarGender)),
              ),
            ],
          );
        },
      ),
    );
  }
}
