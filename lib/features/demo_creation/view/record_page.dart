import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_pulsing_dot.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/demo_creation/widgets/bpm_bottom_sheet.dart';
import 'package:my_new_app/features/demo_creation/widgets/daw_track_lanes.dart';
import 'package:my_new_app/features/demo_creation/widgets/lcd_transport_panel.dart';
import 'package:my_new_app/features/demo_creation/widgets/lyrics_teleprompter_panel.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class RecordPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      backgroundColor: NaariColors.ink1,
      child: BlocConsumer<RecordingBloc, RecordingState>(
        listenWhen: (prev, curr) => !prev.readyForScale && curr.readyForScale,
        listener: (context, state) {
          unawaited(Get.offNamed<void>(AppRoutes.scale));
        },
        builder: (context, recState) {
          return BlocBuilder<ProjectBloc, ProjectState>(
            builder: (context, projState) {
              final isRecording =
                  recState.recStatus == RecordingStatus.recording;
              final isDone = recState.recStatus == RecordingStatus.done;

              final hint = switch (recState.recStatus) {
                RecordingStatus.idle =>
                  'Tap the red button. A hook or the whole song — up to 4:00.',
                RecordingStatus.recording =>
                  'Recording take 1 · '
                      '${(240 - recState.recSec).clamp(0, 240)}s left · '
                      'tap to stop',
                RecordingStatus.done => 'Take 1 saved. Finding your scale…',
              };

              final bandNote = projState.modelChosen
                  ? 'Added by ${projState.selectedModel.name} after your take'
                  : 'The AI adds this after your take';

              final lyricLines = projState.lyricLines;
              final promptIdx = recState.teleprompterIndex(lyricLines.length);
              final compactHeader = MediaQuery.sizeOf(context).width < 480;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                    child: NaariBackHeader(
                      backLabel: 'Back',
                      dark: true,
                      onBack: () {
                        context.read<RecordingBloc>().add(
                          const RecordingAudioStoppedAll(),
                        );
                        Get.back<void>();
                      },
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!compactHeader) ...[
                            Text(
                              'New recording',
                              style: NaariTypography.uiLabel(
                                color: NaariColors.creamText,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              context.read<RecordingBloc>().add(
                                const RecordingAudioStoppedAll(),
                              );
                              context.read<ProjectBloc>().add(
                                const ProjectDocked(AppRoutes.record),
                              );
                              unawaited(Get.offAllNamed<void>(AppRoutes.home));
                            },
                            child: const SizedBox(
                              width: 40,
                              height: 44,
                              child: Icon(
                                LucideIcons.chevronDown,
                                size: 20,
                                color: NaariColors.creamText,
                              ),
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => context.read<ProjectBloc>().add(
                              const ProjectLyricsPanelToggled(),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    LucideIcons.penLine,
                                    size: 18,
                                    color: projState.lyricsPanelOpen
                                        ? NaariColors.crimsonTint
                                        : NaariColors.creamText,
                                  ),
                                  if (!compactHeader) ...[
                                    const SizedBox(width: 6),
                                    Text(
                                      'Lyrics',
                                      style: NaariTypography.uiLabel(
                                        size: 13,
                                        color: projState.lyricsPanelOpen
                                            ? NaariColors.crimsonTint
                                            : NaariColors.creamText,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  LcdTransportPanel(
                    bpm: recState.bpm,
                    keyShort: isDone ? projState.keyShort : '—',
                    metroOn: recState.metroOn,
                    recSec: recState.recSec,
                    beat: recState.beat,
                    barBeatLabel: recState.barBeatLabel,
                    onOpenBpm: () => unawaited(BpmBottomSheet.show(context)),
                    onToggleMetro: () => context.read<RecordingBloc>().add(
                      const RecordingMetronomeToggled(),
                    ),
                  ),
                  DawTrackLanes(
                    rulerBars: recState.rulerBars,
                    isRecording: isRecording,
                    isDone: isDone,
                    regionFraction: recState.regionFraction,
                    bandNote: bandNote,
                  ),
                  if (projState.lyricsPanelOpen)
                    LyricsTeleprompterPanel(
                      lines: lyricLines,
                      activeIndex: promptIdx,
                      isRecording: isRecording,
                      onEditLyrics: () =>
                          unawaited(Get.toNamed<void>(AppRoutes.lyrics)),
                    ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: Text(
                      hint,
                      textAlign: TextAlign.center,
                      style: NaariTypography.body(
                        size: 13,
                        color: NaariColors.mutedOnDark1,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => context.read<RecordingBloc>().add(
                            const RecordingRewound(),
                          ),
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: NaariColors.ink3,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.skipBack,
                              size: 22,
                              color: NaariColors.creamText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 28),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => context.read<RecordingBloc>().add(
                            const RecordingToggled(),
                          ),
                          child: AnimatedContainer(
                            duration: NaariMotion.fast,
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: isRecording
                                  ? NaariColors.crimson
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: NaariColors.creamText,
                                width: 4,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              isRecording
                                  ? LucideIcons.square
                                  : isDone
                                  ? LucideIcons.rotateCcw
                                  : LucideIcons.mic,
                              size: 32,
                              color: isRecording || isDone
                                  ? NaariColors.creamText
                                  : NaariColors.crimson,
                            ),
                          ),
                        ),
                        const SizedBox(width: 28),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => context.read<RecordingBloc>().add(
                            const RecordingClickToggled(),
                          ),
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: recState.clickOn
                                  ? NaariColors.blue
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: recState.clickOn
                                    ? NaariColors.blue
                                    : NaariColors.ink3,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.headphones,
                              size: 22,
                              color: NaariColors.creamText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isDone)
                    Container(
                      margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: NaariColors.blue,
                        borderRadius: NaariRadii.cardRadius,
                      ),
                      child: Row(
                        children: [
                          const NaariPulsingDot(dotSize: 12),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Listening for your scale…',
                                  style: NaariTypography.uiLabel(
                                    color: NaariColors.creamText,
                                  ),
                                ),
                                Text(
                                  'Take 1 saved · this takes a few seconds',
                                  style: NaariTypography.body(
                                    size: 13,
                                    color: NaariColors.blueTint,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
