import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_waveform_bars.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class BuildDemoPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      backgroundColor: NaariColors.ink1,
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      child: BlocConsumer<ProjectBloc, ProjectState>(
        listenWhen: (prev, curr) => !prev.buildCompleted && curr.buildCompleted,
        listener: (context, state) {
          if (state.dockedRoute == null) {
            unawaited(Get.offNamed<void>(AppRoutes.playback));
          }
        },
        builder: (context, state) {
          return BlocBuilder<RecordingBloc, RecordingState>(
            builder: (context, recState) {
              final stepIdx = state.buildStep;
              final title = stepIdx >= NaariSeedData.buildSteps.length
                  ? 'Almost there.'
                  : '${NaariSeedData.buildSteps[stepIdx]}…';
              final sourceLabel = recState.recStatus == RecordingStatus.done
                  ? 'in-app recording'
                  : 'uploaded file';
              final compactHeader = MediaQuery.sizeOf(context).width < 480;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: NaariEyebrow(
                          'Building your demo',
                          color: NaariColors.crimsonTint,
                        ),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          context.read<ProjectBloc>().add(
                            const ProjectDocked(AppRoutes.buildDemo),
                          );
                          unawaited(Get.offAllNamed<void>(AppRoutes.home));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                LucideIcons.chevronDown,
                                size: 18,
                                color: NaariColors.creamText,
                              ),
                              if (!compactHeader) ...[
                                const SizedBox(width: 6),
                                Text(
                                  'Keep working',
                                  style: NaariTypography.uiLabel(
                                    size: 13,
                                    color: NaariColors.creamText,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: NaariTypography.display(
                      color: NaariColors.creamText,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SizedBox(
                    height: 110,
                    child: Center(
                      child: NaariWaveformBars(
                        count: 42,
                        playing: true,
                        color: NaariColors.crimson,
                        maxHeight: 104,
                        seed: 1.7,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ...List<Widget>.generate(NaariSeedData.buildSteps.length, (
                    i,
                  ) {
                    final raw = NaariSeedData.buildSteps[i];
                    final label = i == 2
                        ? '$raw at ${state.bpm} BPM in ${state.scaleName}'
                        : raw;
                    final done = i < stepIdx;
                    final activeOrDone = i <= stepIdx;
                    final dotBg = done
                        ? NaariColors.success
                        : (i == stepIdx
                              ? NaariColors.crimson
                              : Colors.transparent);

                    return SizedBox(
                      height: 48,
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: dotBg,
                              shape: BoxShape.circle,
                              border: activeOrDone
                                  ? null
                                  : Border.all(
                                      color: NaariColors.inkDarkBorder,
                                      width: 2,
                                    ),
                            ),
                            child: done
                                ? const Icon(
                                    LucideIcons.check,
                                    size: 14,
                                    color: NaariColors.creamText,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              label,
                              style: NaariTypography.uiLabel(
                                size: 16,
                                color: activeOrDone
                                    ? NaariColors.creamText
                                    : NaariColors.ink3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Spacer(),
                  Text(
                    'Ready in about 45 seconds. Stay with it.',
                    style: NaariTypography.uiLabel(
                      color: NaariColors.creamText,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${state.selectedModel.name} · ${state.scaleName} · '
                    '${state.bpm} BPM · $sourceLabel',
                    style: NaariTypography.mono(
                      color: NaariColors.mutedOnDark1,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
