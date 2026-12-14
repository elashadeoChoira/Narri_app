import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/data/models/auth_options_model.dart';

class LanguageOptionCard extends StatelessWidget {
  const new({
    required this.option,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final LanguageOptionModel option;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final disabled = option.isDisabled;
    final bg = disabled
        ? NaariColors.creamDeep
        : (selected ? NaariColors.blue : NaariColors.paper);
    final fg = disabled
        ? NaariColors.mutedOnDark1
        : (selected ? NaariColors.creamText : NaariColors.ink1);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: disabled ? null : onTap,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: NaariRadii.fieldRadius,
          border: disabled
              ? Border.all(color: NaariColors.line1)
              : (selected
                    ? Border.all(color: Colors.transparent, width: 2)
                    : Border.all(color: NaariColors.line2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              option.nativeLabel,
              style: NaariTypography.cardTitle(size: 17, color: fg),
            ),
            const SizedBox(height: 2),
            Text(
              option.statusLabel.toUpperCase(),
              style: NaariTypography.eyebrow(size: 11, color: fg),
            ),
          ],
        ),
      ),
    );
  }
}
