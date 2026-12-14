import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariAvatar extends StatelessWidget {
  const new({
    required this.initials,
    required this.backgroundColor,
    this.size = 44,
    this.fontSize = 17,
    super.key,
  });

  final String initials;
  final Color backgroundColor;
  final double size;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: NaariTypography.display(
          size: fontSize,
          color: NaariColors.creamText,
          height: 1,
        ),
      ),
    );
  }
}
