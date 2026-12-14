import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/data/models/auth_options_model.dart';

class ExperienceLevelCard extends StatelessWidget {
  const new({
    required this.level,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final ExperienceLevelModel level;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? NaariColors.crimson : NaariColors.paper;
    final fg = selected ? NaariColors.creamText : NaariColors.ink1;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        constraints: const BoxConstraints(minHeight: 76),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: NaariRadii.cardRadius,
          border: Border.all(
            color: selected ? Colors.transparent : NaariColors.line2,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    level.label,
                    style: NaariTypography.cardTitle(color: fg),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    level.subtitle,
                    style: NaariTypography.body(
                      size: 13,
                      color: fg.withValues(alpha: 0.9),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 16),
              Icon(LucideIcons.check, size: 24, color: fg),
            ],
          ],
        ),
      ),
    );
  }
}
