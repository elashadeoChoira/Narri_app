import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';

class BpmBottomSheet extends StatelessWidget {
  const new({super.key});

  static Future<void> show(BuildContext context) {
    final recBloc = context.read<RecordingBloc>();
    final projBloc = context.read<ProjectBloc>();
    return Get.bottomSheet<void>(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: recBloc),
          BlocProvider.value(value: projBloc),
        ],
        child: const BpmBottomSheet(),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: NaariColors.ink1.withValues(alpha: 0.5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: NaariColors.cream,
        borderRadius: NaariRadii.sheetTopRadius,
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
      child: SafeArea(
        top: false,
        child: BlocConsumer<RecordingBloc, RecordingState>(
          listenWhen: (prev, curr) => prev.bpm != curr.bpm,
          listener: (context, state) {
            context.read<ProjectBloc>().add(ProjectBpmSynced(state.bpm));
          },
          builder: (context, state) {
            final isTapping = state.tapCount > 0;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tempo', style: NaariTypography.cardTitle()),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Get.back<void>(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Text(
                          'Done',
                          style: NaariTypography.uiLabel(
                            color: NaariColors.blue,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _circleIconBtn(
                      icon: LucideIcons.minus,
                      onTap: () => context.read<RecordingBloc>().add(
                        RecordingBpmChanged(state.bpm - 2),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            '${state.bpm}',
                            style: NaariTypography.display(size: 56),
                          ),
                          const SizedBox(height: 4),
                          const NaariEyebrow(
                            'beats per minute',
                            color: NaariColors.ink3,
                          ),
                        ],
                      ),
                    ),
                    _circleIconBtn(
                      icon: LucideIcons.plus,
                      onTap: () => context.read<RecordingBloc>().add(
                        RecordingBpmChanged(state.bpm + 2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: NaariSeedData.bpmPresets.map((preset) {
                    return NaariPillChip(
                      label: '${preset.$1} ${preset.$2}',
                      selected: state.bpm == preset.$2,
                      useBlueTone: false,
                      height: 40,
                      onTap: () => context.read<RecordingBloc>().add(
                        RecordingBpmChanged(preset.$2),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => context.read<RecordingBloc>().add(
                    const RecordingTapTempoPressed(),
                  ),
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: isTapping
                          ? NaariColors.crimson
                          : Colors.transparent,
                      borderRadius: NaariRadii.pillRadius,
                      border: Border.all(color: NaariColors.crimson, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      isTapping ? 'Tap ${state.tapCount}…' : 'Tap the tempo',
                      style: NaariTypography.uiLabel(
                        color: isTapping
                            ? NaariColors.creamText
                            : NaariColors.crimson,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Click in headphones', style: NaariTypography.body()),
                    Switch(
                      value: state.clickOn,
                      activeThumbColor: NaariColors.creamText,
                      activeTrackColor: NaariColors.crimson,
                      onChanged: (_) => context.read<RecordingBloc>().add(
                        const RecordingClickToggled(),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _circleIconBtn({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: NaariColors.ink1, width: 2),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: NaariColors.ink1),
      ),
    );
  }
}
