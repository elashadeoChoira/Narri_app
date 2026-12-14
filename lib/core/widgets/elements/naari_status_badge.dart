import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariStatusBadge extends StatelessWidget {
  const new({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.height = 22,
    this.fontSize = 10,
    super.key,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: NaariRadii.pillRadius,
      ),
      alignment: Alignment.center,
      child: Text(
        label.toUpperCase(),
        style: NaariTypography.eyebrow(size: fontSize, color: textColor),
      ),
    );
  }
}
