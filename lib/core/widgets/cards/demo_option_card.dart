import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class DemoOptionCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isPrimary = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final bg = isPrimary ? NaariColors.crimson : NaariColors.paper;
    final titleColor = isPrimary ? NaariColors.creamText : NaariColors.ink1;
    final subColor = isPrimary ? NaariColors.creamText : NaariColors.ink2;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: isPrimary ? 126 : 120),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: NaariRadii.cardRadius,
          border: isPrimary ? null : Border.all(color: NaariColors.line1),
          boxShadow: isPrimary ? null : NaariSpacing.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: titleColor),
            const SizedBox(height: 10),
            Text(
              title,
              style: NaariTypography.display(
                size: 26,
                color: titleColor,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: NaariTypography.body(
                size: 14,
                color: subColor,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
