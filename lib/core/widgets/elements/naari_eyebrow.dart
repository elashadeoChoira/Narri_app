import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariEyebrow extends StatelessWidget {
  const new(
    this.text, {
    this.color = NaariColors.crimson,
    this.size = 11,
    this.letterSpacingEm = 0.16,
    super.key,
  });

  final String text;
  final Color color;
  final double size;
  final double letterSpacingEm;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: NaariTypography.eyebrow(
        size: size,
        color: color,
        letterSpacingEm: letterSpacingEm,
      ),
    );
  }
}
