import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/elements/naari_text_field.dart';
import 'package:my_new_app/core/widgets/elements/naari_waveform_bars.dart';

class PlaybackTrackCard extends StatelessWidget {
  const new({
    required this.title,
    required this.onTitleChanged,
    required this.playing,
    required this.playSec,
    required this.metaLabel,
    required this.onTogglePlay,
    super.key,
  });

  final String title;
  final ValueChanged<String> onTitleChanged;
  final bool playing;
  final int playSec;
  final String metaLabel;
  final VoidCallback onTogglePlay;

  @override
  Widget build(BuildContext context) {
    final progress = (playSec / 168).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SONG NAME',
            style: NaariTypography.eyebrow(color: NaariColors.ink3),
          ),
          const SizedBox(height: 4),
          NaariTextField(
            value: title,
            onChanged: onTitleChanged,
            height: 44,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
          const SizedBox(height: 12),
          Center(
            child: NaariWaveformBars(
              count: 46,
              playing: playing,
              color: NaariColors.crimson,
              maxHeight: 40,
              seed: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onTogglePlay,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: NaariColors.crimson,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    playing ? LucideIcons.pause : LucideIcons.play,
                    size: 26,
                    color: NaariColors.creamText,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: NaariRadii.pillRadius,
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 4,
                        backgroundColor: NaariColors.creamDeep,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          NaariColors.crimson,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          DateTimeFormatter.formatCompactTime(playSec),
                          style: NaariTypography.mono(),
                        ),
                        Text('2:48', style: NaariTypography.mono()),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(metaLabel, style: NaariTypography.mono()),
        ],
      ),
    );
  }
}
