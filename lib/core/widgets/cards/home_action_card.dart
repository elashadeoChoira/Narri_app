import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class HomeHeroActionCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String eyebrow;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 168),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: NaariColors.crimson,
          borderRadius: NaariRadii.cardRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 24, color: NaariColors.creamText),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NaariEyebrow(eyebrow, color: NaariColors.creamText),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: NaariTypography.display(
                    size: 30,
                    color: NaariColors.creamText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: NaariTypography.body(
                    size: 14,
                    color: NaariColors.creamText,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeSecondaryActionCard extends StatelessWidget {
  const new({
    required this.eyebrow,
    required this.eyebrowColor,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String eyebrow;
  final Color eyebrowColor;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 100),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: NaariColors.paper,
          borderRadius: NaariRadii.cardRadius,
          border: Border.all(color: NaariColors.line1),
          boxShadow: NaariSpacing.cardShadow,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NaariEyebrow(eyebrow, color: eyebrowColor),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: NaariTypography.display(size: 26, height: 1),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: NaariTypography.body(
                      size: 13,
                      color: NaariColors.ink3,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Icon(icon, size: 24, color: NaariColors.ink1),
          ],
        ),
      ),
    );
  }
}
