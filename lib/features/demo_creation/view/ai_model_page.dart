import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/ai_model_option_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class AiModelPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final models = Get.find<ProjectRepository>().getAiModels();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NaariBackHeader(
                backLabel: 'Back',
                onBack: () => Get.back<void>(),
                onMinimize: () {
                  context.read<RecordingBloc>().add(
                    const RecordingAudioStoppedAll(),
                  );
                  context.read<ProjectBloc>().add(
                    const ProjectDocked(AppRoutes.aiModel),
                  );
                  unawaited(Get.offAllNamed<void>(AppRoutes.home));
                },
              ),
              const SizedBox(height: 12),
              const NaariEyebrow('Your AI builder', color: NaariColors.blue),
              const SizedBox(height: 10),
              Text(
                'Who builds the music around you?',
                style: NaariTypography.display(size: 32),
              ),
              const SizedBox(height: 10),
              Text(
                'Your voice is never changed. Switch any time.',
                style: NaariTypography.body(size: 14),
              ),
              const SizedBox(height: 12),
              ...models.map(
                (m) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AiModelOptionCard(
                    model: m,
                    selected: state.modelId == m.id,
                    onTap: () => context.read<ProjectBloc>().add(
                      ProjectAiModelSelected(m.id),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              NaariButton(
                label: 'Build my demo',
                fullWidth: true,
                trailingIcon: LucideIcons.chevronRight,
                onPressed: () {
                  context.read<ProjectBloc>()
                    ..add(const ProjectAiModelConfirmed())
                    ..add(const ProjectBuildStarted());
                  unawaited(Get.toNamed<void>(AppRoutes.buildDemo));
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
