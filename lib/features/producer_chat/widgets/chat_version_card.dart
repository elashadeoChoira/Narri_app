import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_waveform_bars.dart';

class ChatVersionCard extends StatelessWidget {
  const new({
    required this.label,
    required this.note,
    required this.duration,
    required this.playing,
    required this.isFinalized,
    required this.canFinalize,
    required this.onTogglePlay,
    required this.onFinalize,
    super.key,
  });

  final String label;
  final String note;
  final String duration;
  final bool playing;
  final bool isFinalized;
  final bool canFinalize;
  final VoidCallback onTogglePlay;
  final VoidCallback onFinalize;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: 260,
        maxWidth: MediaQuery.sizeOf(context).width * 0.84,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: NaariColors.paper,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
          border: Border.all(
            color: isFinalized ? NaariColors.crimson : NaariColors.line1,
            width: isFinalized ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onTogglePlay,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: NaariColors.ink1,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      playing ? LucideIcons.pause : LucideIcons.play,
                      size: 18,
                      color: NaariColors.creamText,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: NaariTypography.cardTitle(size: 16)),
                      Text(
                        note,
                        style: NaariTypography.body(
                          size: 13,
                          color: NaariColors.ink3,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  duration,
                  style: NaariTypography.mono(color: NaariColors.ink2),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: NaariWaveformBars(
                count: 34,
                playing: playing,
                color: NaariColors.crimson,
                maxHeight: 22,
                seed: 1.4,
              ),
            ),
            if (isFinalized) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    LucideIcons.check,
                    size: 16,
                    color: NaariColors.success,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Final · sent to A&R',
                    style: NaariTypography.uiLabel(
                      size: 13,
                      color: NaariColors.success,
                    ),
                  ),
                ],
              ),
            ],
            if (canFinalize) ...[
              const SizedBox(height: 10),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onFinalize,
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: NaariRadii.pillRadius,
                    border: Border.all(color: NaariColors.crimson, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Finalize this version',
                    style: NaariTypography.uiLabel(
                      size: 14,
                      color: NaariColors.crimson,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
