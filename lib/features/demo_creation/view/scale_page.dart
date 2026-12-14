import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/scale_detected_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/demo_creation/widgets/ai_model_bottom_sheet.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ScalePage extends StatelessWidget {
  const new({super.key});

  void _startBuild(BuildContext context) {
    context.read<RecordingBloc>().add(const RecordingDroneStopped());
    context.read<ProjectBloc>().add(const ProjectBuildStarted());
    unawaited(Get.toNamed<void>(AppRoutes.buildDemo));
  }

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      resizeToAvoidBottomInset: true,
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, projState) {
          return BlocBuilder<RecordingBloc, RecordingState>(
            builder: (context, recState) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NaariBackHeader(
                    backLabel: 'Back',
                    onBack: () {
                      context.read<RecordingBloc>().add(
                        const RecordingDroneStopped(),
                      );
                      Get.back<void>();
                    },
                    onMinimize: () {
                      context.read<RecordingBloc>().add(
                        const RecordingAudioStoppedAll(),
                      );
                      context.read<ProjectBloc>().add(
                        const ProjectDocked(AppRoutes.scale),
                      );
                      unawaited(Get.offAllNamed<void>(AppRoutes.home));
                    },
                  ),
                  const SizedBox(height: 8),
                  const NaariEyebrow('We listened', color: NaariColors.blue),
                  const SizedBox(height: 10),
                  ScaleDetectedCard(
                    scaleName: projState.scaleName,
                    dronePlaying: recState.droneOn,
                    onToggleDrone: () => context.read<RecordingBloc>().add(
                      const RecordingDroneToggled(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Now describe the song you hear in your head.',
                    style: NaariTypography.display(size: 30),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: NaariSeedData.promptChips
                        .map(
                          (chip) => NaariPillChip(
                            label: chip,
                            selected: projState.demoChips.contains(chip),
                            onTap: () => context.read<ProjectBloc>().add(
                              ProjectDemoChipToggled(chip),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  NaariTextField(
                    value: projState.demoPrompt,
                    hintText: 'e.g. slow tabla, soft strings, big last chorus',
                    height: 52,
                    fontSize: 15,
                    onChanged: (v) => context.read<ProjectBloc>().add(
                      ProjectDemoPromptChanged(v),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const NaariEyebrow(
                    'Change the root',
                    color: NaariColors.ink3,
                  ),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: NaariSeedData.roots.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          mainAxisExtent: 40,
                        ),
                    itemBuilder: (context, index) {
                      final r = NaariSeedData.roots[index];
                      final selected = projState.root == r;
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => context.read<ProjectBloc>().add(
                          ProjectScaleRootSelected(r),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: selected
                                ? NaariColors.blue
                                : NaariColors.paper,
                            borderRadius: NaariRadii.fieldRadius,
                            border: Border.all(
                              color: selected
                                  ? Colors.transparent
                                  : NaariColors.line2,
                              width: selected ? 2 : 1,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            r,
                            style: NaariTypography.uiLabel(
                              color: selected
                                  ? NaariColors.creamText
                                  : NaariColors.ink1,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _modeButton(
                        context,
                        label: 'Minor',
                        value: 'minor',
                        selected: projState.mode == 'minor',
                      ),
                      const SizedBox(width: 8),
                      _modeButton(
                        context,
                        label: 'Major',
                        value: 'major',
                        selected: projState.mode == 'major',
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (projState.modelChosen) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: NaariColors.paper,
                        borderRadius: NaariRadii.cardRadius,
                        border: Border.all(color: NaariColors.line1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: 'Built with ',
                              style: NaariTypography.body(size: 14),
                              children: [
                                TextSpan(
                                  text: projState.selectedModel.name,
                                  style: NaariTypography.uiLabel(size: 14),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => unawaited(
                              AiModelBottomSheet.show(
                                context,
                                onConfirmBuild: () => _startBuild(context),
                              ),
                            ),
                            child: Text(
                              'Change',
                              style: NaariTypography.uiLabel(
                                size: 14,
                                color: NaariColors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  NaariButton(
                    label: projState.modelChosen
                        ? "Yes, that's my scale"
                        : 'Next · choose your AI',
                    fullWidth: true,
                    trailingIcon: LucideIcons.chevronRight,
                    onPressed: () {
                      if (projState.modelChosen) {
                        _startBuild(context);
                      } else {
                        unawaited(AiModelBottomSheet.show(
                          context,
                          onConfirmBuild: () => _startBuild(context),
                        ));
                      }
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _modeButton(
    BuildContext context, {
    required String label,
    required String value,
    required bool selected,
  }) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () =>
            context.read<ProjectBloc>().add(ProjectScaleModeSelected(value)),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: selected ? NaariColors.blue : NaariColors.paper,
            borderRadius: NaariRadii.pillRadius,
            border: Border.all(
              color: selected ? Colors.transparent : NaariColors.line2,
              width: selected ? 2 : 1,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: NaariTypography.uiLabel(
              color: selected ? NaariColors.creamText : NaariColors.ink1,
            ),
          ),
        ),
      ),
    );
  }
}
