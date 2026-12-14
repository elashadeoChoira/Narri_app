import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_status_badge.dart';
import 'package:my_new_app/data/models/ai_model_option.dart';

class AiModelOptionCard extends StatelessWidget {
  const new({
    required this.model,
    required this.selected,
    required this.onTap,
    this.compact = false,
    super.key,
  });

  final AiModelOption model;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? NaariColors.blue : NaariColors.paper;
    final fg = selected ? NaariColors.creamText : NaariColors.ink1;
    final metaColor = selected ? NaariColors.blueTint : NaariColors.ink3;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        constraints: BoxConstraints(minHeight: compact ? 58 : 64),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 16,
          vertical: compact ? 10 : 12,
        ),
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
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? NaariColors.creamText : Colors.transparent,
                border: Border.all(
                  color: selected ? NaariColors.creamText : NaariColors.line2,
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(
                      LucideIcons.check,
                      size: 14,
                      color: NaariColors.blue,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        model.name,
                        style: NaariTypography.cardTitle(size: 17, color: fg),
                      ),
                      if (model.isRecommended)
                        NaariStatusBadge(
                          label: 'Pick for you',
                          backgroundColor: selected
                              ? NaariColors.creamText
                              : NaariColors.crimsonTint,
                          textColor: NaariColors.crimsonDeep,
                          height: 20,
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    model.bestFor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NaariTypography.mono(color: metaColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
