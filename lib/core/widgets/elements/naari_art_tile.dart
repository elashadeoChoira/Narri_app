import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariArtTile extends StatelessWidget {
  const new({
    required this.title,
    required this.backgroundColor,
    this.size = 64,
    this.radius = 10,
    this.fontSize = 12,
    this.padding = 6,
    super.key,
  });

  final String title;
  final Color backgroundColor;
  final double size;
  final double radius;
  final double fontSize;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.bottomLeft,
      child: Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: NaariTypography.display(
          size: fontSize,
          color: NaariColors.creamText,
        ),
      ),
    );
  }
}
