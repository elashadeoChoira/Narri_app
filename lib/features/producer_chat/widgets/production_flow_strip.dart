import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';

class ProductionFlowStrip extends StatelessWidget {
  const new({
    required this.songTitle,
    required this.statusLabel,
    required this.currentStage,
    super.key,
  });

  final String songTitle;
  final String statusLabel;
  final int currentStage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: NaariColors.paper,
        border: Border(bottom: BorderSide(color: NaariColors.line1)),
      ),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              NaariEyebrow('Production · $songTitle', color: NaariColors.ink3),
              Text(
                statusLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: NaariTypography.mono(color: NaariColors.blue),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: List<Widget>.generate(
              NaariSeedData.prodFlowSteps.length,
              (i) {
                final (label, requiredStage) = NaariSeedData.prodFlowSteps[i];
                final active = currentStage >= requiredStage;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: i == NaariSeedData.prodFlowSteps.length - 1
                          ? 0
                          : 4,
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: active
                                ? NaariColors.blue
                                : NaariColors.line1,
                            borderRadius: NaariRadii.pillRadius,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: NaariTypography.uiLabel(
                            size: 10,
                            color: active
                                ? NaariColors.blue
                                : NaariColors.mutedOnDark1,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
