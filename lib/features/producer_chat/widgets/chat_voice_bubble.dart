import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_waveform_bars.dart';

class ChatVoiceBubble extends StatelessWidget {
  const new({
    required this.duration,
    required this.isFromSinger,
    required this.playing,
    required this.onTogglePlay,
    super.key,
  });

  final String duration;
  final bool isFromSinger;
  final bool playing;
  final VoidCallback onTogglePlay;

  @override
  Widget build(BuildContext context) {
    final bg = isFromSinger ? NaariColors.ink1 : NaariColors.paper;
    final fg = isFromSinger ? NaariColors.creamText : NaariColors.ink1;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 12, 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(isFromSinger ? 16 : 4),
          bottomRight: Radius.circular(isFromSinger ? 4 : 16),
        ),
        border: isFromSinger ? null : Border.all(color: NaariColors.line1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTogglePlay,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: NaariColors.crimson,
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
          const SizedBox(width: 10),
          NaariWaveformBars(
            count: 22,
            playing: playing,
            color: fg,
            maxHeight: 26,
            seed: 1.4,
          ),
          const SizedBox(width: 10),
          Text(duration, style: NaariTypography.mono(color: fg)),
        ],
      ),
    );
  }
}
