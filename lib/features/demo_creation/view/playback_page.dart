import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/playback_track_card.dart';
import 'package:my_new_app/core/widgets/cards/reprompt_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class PlaybackPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      safeTop: false,
      resizeToAvoidBottomInset: true,
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, projState) {
          return BlocBuilder<RecordingBloc, RecordingState>(
            builder: (context, recState) {
              final eyebrow = projState.demoVersion > 1
                  ? 'ai demo v${projState.demoVersion}'
                  : 'your first demo';
              final meta =
                  '${projState.scaleName} · ${projState.bpm} BPM · '
                  '2:48 · ${projState.selectedModel.name}';
              final compactHeader = MediaQuery.sizeOf(context).width < 480;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    color: NaariColors.crimson,
                    padding: EdgeInsets.fromLTRB(
                      24,
                      MediaQuery.paddingOf(context).top + 16,
                      24,
                      20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: NaariEyebrow(
                                eyebrow,
                                size: 13,
                                color: NaariColors.creamText,
                                letterSpacingEm: 0.26,
                              ),
                            ),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                context.read<RecordingBloc>().add(
                                  const RecordingPlaybackStopped(),
                                );
                                context.read<ProjectBloc>().add(
                                  const ProjectDocked(AppRoutes.playback),
                                );
                                unawaited(
                                  Get.offAllNamed<void>(AppRoutes.home),
                                );
                              },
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
                                      'Minimize',
                                      style: NaariTypography.uiLabel(
                                        size: 13,
                                        color: NaariColors.creamText,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Your voice, with a whole band behind it.',
                          style: NaariTypography.display(
                            size: 30,
                            color: NaariColors.creamText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 14, 24, 18),
                      child: Column(
                        children: [
                          PlaybackTrackCard(
                            title: projState.title,
                            onTitleChanged: (v) => context
                                .read<ProjectBloc>()
                                .add(ProjectTitleChanged(v)),
                            playing: recState.playbackPlaying,
                            playSec: recState.playbackSec,
                            metaLabel: meta,
                            onTogglePlay: () => context
                                .read<RecordingBloc>()
                                .add(const RecordingPlaybackToggled()),
                          ),
                          const SizedBox(height: 10),
                          RepromptCard(
                            versionLabel: 'v${projState.demoVersion}',
                            chips: NaariSeedData.repromptChips,
                            selectedChip: projState.repromptChip,
                            customPrompt: projState.reprompt,
                            canRebuild: projState.canRebuildDemo,
                            onChipTap: (chip) => context
                                .read<ProjectBloc>()
                                .add(ProjectRepromptChipToggled(chip)),
                            onCustomPromptChanged: (v) => context
                                .read<ProjectBloc>()
                                .add(ProjectRepromptChanged(v)),
                            onRebuild: () {
                              context.read<RecordingBloc>().add(
                                const RecordingPlaybackStopped(),
                              );
                              context.read<ProjectBloc>().add(
                                const ProjectBuildStarted(
                                  incrementDemoVersion: true,
                                ),
                              );
                              unawaited(
                                Get.offNamed<void>(AppRoutes.buildDemo),
                              );
                            },
                          ),
                          const Spacer(),
                          NaariButton(
                            label: 'Send to producers',
                            fullWidth: true,
                            trailingIcon: LucideIcons.chevronRight,
                            onPressed: () {
                              context.read<RecordingBloc>().add(
                                const RecordingPlaybackStopped(),
                              );
                              context.read<ProjectBloc>().add(
                                const ProjectStageUpdated(2),
                              );
                              unawaited(Get.toNamed<void>(AppRoutes.producers));
                            },
                          ),
                        ],
                      ),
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
