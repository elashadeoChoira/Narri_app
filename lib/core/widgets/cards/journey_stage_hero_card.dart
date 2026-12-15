import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_stage_progress_bar.dart';

class JourneySummaryFact {
  const new({required this.label, required this.value});
  final String label;
  final String value;
}

class JourneyStageHeroCard extends StatelessWidget {
  const new({
    required this.eyebrow,
    required this.stepCountLabel,
    required this.title,
    required this.line,
    required this.currentStage,
    required this.backgroundColor,
    required this.facts,
    required this.showCta,
    required this.ctaLabel,
    required this.onCtaPressed,
    super.key,
  });

  final String eyebrow;
  final String stepCountLabel;
  final String title;
  final String line;
  final int currentStage;
  final Color backgroundColor;
  final List<JourneySummaryFact> facts;
  final bool showCta;
  final String ctaLabel;
  final VoidCallback onCtaPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: NaariRadii.cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NaariEyebrow(
            '$eyebrow · $stepCountLabel',
            color: NaariColors.creamText,
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: NaariTypography.display(
              size: 36,
              color: NaariColors.creamText,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            line,
            style: NaariTypography.body(size: 15, color: NaariColors.creamText),
          ),
          const SizedBox(height: 18),
          NaariStageProgressBar(currentStage: currentStage),
          const Spacer(),
          ...facts.map(
            (fact) => Container(
              padding: const EdgeInsets.only(top: 10),
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: NaariColors.cream.withValues(alpha: 0.28),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    fact.label,
                    style: NaariTypography.mono(color: NaariColors.creamText),
                  ),
                  Text(
                    fact.value,
                    style: NaariTypography.mono(color: NaariColors.creamText),
                  ),
                ],
              ),
            ),
          ),
          if (showCta) ...[
            const SizedBox(height: 20),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onCtaPressed,
              child: Container(
                height: 52,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: NaariColors.creamText,
                  borderRadius: NaariRadii.pillRadius,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        ctaLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: NaariTypography.uiLabel(size: 17),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      LucideIcons.chevronRight,
                      size: 20,
                      color: NaariColors.ink1,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
