import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/ai_model_option_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class AiModelBottomSheet extends StatelessWidget {
  const new({required this.onConfirmBuild, super.key});

  final VoidCallback onConfirmBuild;

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onConfirmBuild,
  }) {
    final projectBloc = context.read<ProjectBloc>();
    return Get.bottomSheet<void>(
      BlocProvider.value(
        value: projectBloc,
        child: AiModelBottomSheet(onConfirmBuild: onConfirmBuild),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: NaariColors.ink1.withValues(alpha: 0.5),
    );
  }

  @override
  Widget build(BuildContext context) {
    final models = Get.find<ProjectRepository>().getAiModels();

    return Container(
      decoration: const BoxDecoration(
        color: NaariColors.cream,
        borderRadius: NaariRadii.sheetTopRadius,
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
      child: SafeArea(
        top: false,
        child: BlocBuilder<ProjectBloc, ProjectState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: NaariColors.line2,
                      borderRadius: NaariRadii.pillRadius,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Who builds the music?',
                      style: NaariTypography.display(size: 26),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Get.back<void>(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child: Text(
                          'Close',
                          style: NaariTypography.uiLabel(
                            color: NaariColors.blue,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${state.scaleName} · ${state.bpm} BPM · '
                  'your voice is never changed',
                  style: NaariTypography.body(size: 14),
                ),
                const SizedBox(height: 10),
                ...models.map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: AiModelOptionCard(
                      model: m,
                      compact: true,
                      selected: state.modelId == m.id,
                      onTap: () => context.read<ProjectBloc>().add(
                        ProjectAiModelSelected(m.id),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                NaariButton(
                  label: 'Build my demo',
                  fullWidth: true,
                  trailingIcon: LucideIcons.chevronRight,
                  onPressed: () {
                    Get.back<void>();
                    onConfirmBuild();
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
