import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariBackHeader extends StatelessWidget {
  const new({
    required this.backLabel,
    required this.onBack,
    this.onMinimize,
    this.minimizeLabel = 'Minimize',
    this.dark = false,
    this.trailing,
    super.key,
  });

  final String backLabel;
  final VoidCallback onBack;
  final VoidCallback? onMinimize;
  final String minimizeLabel;
  final bool dark;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final backColor = dark ? NaariColors.creamText : NaariColors.ink2;
    final minColor = dark ? NaariColors.creamText : NaariColors.blue;

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onBack,
          child: SizedBox(
            height: 44,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.chevronLeft, size: 20, color: backColor),
                const SizedBox(width: 4),
                Text(
                  backLabel,
                  style: NaariTypography.uiLabel(color: backColor),
                ),
              ],
            ),
          ),
        ),
        if (trailing != null)
          trailing!
        else if (onMinimize != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onMinimize,
            child: SizedBox(
              height: 44,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.chevronDown, size: 18, color: minColor),
                    const SizedBox(width: 4),
                    Text(
                      minimizeLabel,
                      style: NaariTypography.uiLabel(size: 13, color: minColor),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
