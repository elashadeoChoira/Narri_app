import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_pulsing_dot.dart';
import 'package:my_new_app/core/widgets/elements/naari_status_badge.dart';
import 'package:my_new_app/data/models/stage_info_model.dart';

class JourneyTimelineCard extends StatelessWidget {
  const new({
    required this.stages,
    required this.currentStage,
    required this.isShortlisted,
    required this.onStageTap,
    super.key,
  });

  final List<StageInfoModel> stages;
  final int currentStage;
  final bool isShortlisted;
  final ValueChanged<StageInfoModel> onStageTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
      ),
      child: Column(
        children: List<Widget>.generate(stages.length, (index) {
          final stage = stages[index];
          final done =
              index + 1 < currentStage || (isShortlisted && index == 6);
          final active = index + 1 == currentStage && !isShortlisted;
          final notLast = index < stages.length - 1;

          final dotBg = done
              ? NaariColors.success
              : active
              ? NaariColors.crimson
              : NaariColors.paper;
          final lineBg = done ? NaariColors.success : NaariColors.line1;
          final titleColor = (done || active)
              ? NaariColors.ink1
              : NaariColors.mutedOnDark1;

          final statusLabel = done
              ? 'done'
              : (active ? (index == 5 ? 'live' : 'now') : 'pending');
          final badgeBg = done
              ? NaariColors.successTint
              : (active ? NaariColors.crimsonTint : NaariColors.creamDeep);
          final badgeFg = done
              ? NaariColors.success
              : (active ? NaariColors.crimsonDeep : NaariColors.ink3);

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onStageTap(stage),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 26,
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        if (active)
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: dotBg,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: NaariPulsingDot(
                                dotSize: 9,
                                ringColor: NaariColors.crimson,
                              ),
                            ),
                          )
                        else
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: dotBg,
                              shape: BoxShape.circle,
                              border: done
                                  ? null
                                  : Border.all(
                                      color: NaariColors.line2,
                                      width: 2,
                                    ),
                            ),
                            child: done
                                ? const Icon(
                                    LucideIcons.check,
                                    size: 14,
                                    color: NaariColors.creamText,
                                  )
                                : null,
                          ),
                        if (notLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.only(top: 4),
                              color: lineBg,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: notLast
                            ? const Border(
                                bottom: BorderSide(color: NaariColors.line1),
                              )
                            : null,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              stage.label,
                              style: NaariTypography.uiLabel(color: titleColor),
                            ),
                          ),
                          NaariStatusBadge(
                            label: statusLabel,
                            backgroundColor: badgeBg,
                            textColor: badgeFg,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
