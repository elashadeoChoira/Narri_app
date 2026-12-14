import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';

class NaariStageProgressBar extends StatelessWidget {
  const new({required this.currentStage, this.totalStages = 7, super.key});

  final int currentStage;
  final int totalStages;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List<Widget>.generate(totalStages, (index) {
        final activeOrDone = index + 1 <= currentStage;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == totalStages - 1 ? 0 : 5),
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: activeOrDone
                    ? NaariColors.creamText
                    : NaariColors.cream.withValues(alpha: 0.34),
                borderRadius: NaariRadii.pillRadius,
              ),
            ),
          ),
        );
      }),
    );
  }
}
