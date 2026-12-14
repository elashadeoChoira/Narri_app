import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariCheckboxRow extends StatelessWidget {
  const new({
    required this.checked,
    required this.onToggle,
    required this.labelSpan,
    this.alignTop = false,
    super.key,
  });

  final bool checked;
  final VoidCallback onToggle;
  final InlineSpan labelSpan;
  final bool alignTop;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onToggle,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          crossAxisAlignment: alignTop
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: NaariMotion.fast,
              curve: NaariMotion.ease,
              width: 24,
              height: 24,
              margin: alignTop
                  ? const EdgeInsets.only(top: 2)
                  : EdgeInsets.zero,
              decoration: BoxDecoration(
                color: checked ? NaariColors.crimson : NaariColors.paper,
                borderRadius: NaariRadii.fieldRadius,
                border: Border.all(
                  color: checked ? NaariColors.crimson : NaariColors.line2,
                ),
              ),
              child: checked
                  ? const Icon(
                      LucideIcons.check,
                      size: 16,
                      color: NaariColors.creamText,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                labelSpan,
                style: NaariTypography.body(size: 13, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
