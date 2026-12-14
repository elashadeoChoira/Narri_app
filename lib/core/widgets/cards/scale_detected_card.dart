import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class ScaleDetectedCard extends StatelessWidget {
  const new({
    required this.scaleName,
    required this.dronePlaying,
    required this.onToggleDrone,
    super.key,
  });

  final String scaleName;
  final bool dronePlaying;
  final VoidCallback onToggleDrone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: NaariColors.blue,
        borderRadius: NaariRadii.cardRadius,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NaariEyebrow(
                  'Your voice sits in',
                  color: NaariColors.blueTint,
                ),
                const SizedBox(height: 2),
                Text(
                  scaleName,
                  style: NaariTypography.display(
                    size: 30,
                    color: NaariColors.creamText,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggleDrone,
            child: Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: NaariColors.creamText,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                dronePlaying ? LucideIcons.pause : LucideIcons.play,
                size: 24,
                color: NaariColors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
