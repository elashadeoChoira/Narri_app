import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_art_tile.dart';

class FinalTrackCard extends StatelessWidget {
  const new({
    required this.title,
    required this.artistName,
    required this.studioShortName,
    required this.playing,
    required this.onTogglePlay,
    super.key,
  });

  final String title;
  final String artistName;
  final String studioShortName;
  final bool playing;
  final VoidCallback onTogglePlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
      ),
      child: Row(
        children: [
          NaariArtTile(
            title: title,
            backgroundColor: NaariColors.blue,
            size: 88,
            fontSize: 15,
            padding: 8,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: NaariTypography.cardTitle(size: 20)),
                const SizedBox(height: 2),
                Text(artistName, style: NaariTypography.body(size: 14)),
                const SizedBox(height: 6),
                Text(
                  '01 · 3:24 · WAV 48k · $studioShortName',
                  style: NaariTypography.mono(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTogglePlay,
            child: Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: NaariColors.crimson,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                playing ? LucideIcons.pause : LucideIcons.play,
                size: 22,
                color: NaariColors.creamText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
