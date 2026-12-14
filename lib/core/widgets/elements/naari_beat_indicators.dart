import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

class NaariBeatIndicators extends StatelessWidget {
  const new({required this.activeBeat, super.key});

  final int activeBeat;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List<Widget>.generate(4, (i) {
          final isCurrent = activeBeat == i;
          final size = isCurrent ? 16.0 : 8.0;
          final color = isCurrent
              ? (i == 0 ? NaariColors.crimsonBright : NaariColors.creamText)
              : NaariColors.ink3;
          return Padding(
            padding: EdgeInsets.only(left: i == 0 ? 0 : 6),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              width: size,
              height: size,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          );
        }),
      ),
    );
  }
}
