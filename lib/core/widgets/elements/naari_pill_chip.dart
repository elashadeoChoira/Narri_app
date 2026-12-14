import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariPillChip extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onTap,
    this.useBlueTone = true,
    this.dashed = false,
    this.leadingIcon,
    this.height = 36,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool useBlueTone;
  final bool dashed;
  final IconData? leadingIcon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? (useBlueTone ? NaariColors.blue : NaariColors.ink1)
        : NaariColors.paper;
    final fg = selected ? NaariColors.creamText : NaariColors.ink1;
    final borderColor = selected
        ? Colors.transparent
        : (dashed ? NaariColors.blue : NaariColors.line2);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: NaariRadii.pillRadius,
          border: Border.all(color: borderColor, width: selected ? 2 : 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, size: 14, color: fg),
              const SizedBox(width: 6),
            ],
            Text(label, style: NaariTypography.uiLabel(size: 13, color: fg)),
          ],
        ),
      ),
    );
  }
}
