import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/data/models/studio_model.dart';

class StudioMapCard extends StatelessWidget {
  const new({
    required this.studios,
    required this.selectedStudioId,
    required this.onStudioTap,
    super.key,
  });

  final List<StudioModel> studios;
  final String? selectedStudioId;
  final ValueChanged<StudioModel> onStudioTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: NaariColors.blueTint,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          return Stack(
            children: [
              CustomPaint(size: Size(w, h), painter: _MapGridPainter()),
              const Positioned(
                left: 12,
                top: 12,
                child: NaariEyebrow(
                  'Map placeholder',
                  color: NaariColors.blueDeep,
                ),
              ),
              Positioned(
                left: w * 0.5 - 7,
                top: h * 0.58 - 7,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: NaariColors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: NaariColors.creamText, width: 3),
                  ),
                ),
              ),
              ...studios.map((s) {
                final selected = s.id == selectedStudioId;
                final left = (w * s.pinXFraction - 54).clamp(8.0, w - 120);
                final top = (h * s.pinYFraction - 38).clamp(8.0, h - 42);
                return Positioned(
                  left: left,
                  top: top,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onStudioTap(s),
                    child: Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? NaariColors.crimson
                            : NaariColors.ink1,
                        borderRadius: NaariRadii.pillRadius,
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33171310),
                            offset: Offset(0, 2),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            LucideIcons.mapPin,
                            size: 14,
                            color: NaariColors.creamText,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            s.shortName,
                            style: NaariTypography.uiLabel(
                              size: 12,
                              color: NaariColors.creamText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = NaariColors.line1.withValues(alpha: 0.6)
      ..strokeWidth = 1;
    const step = 36.0;
    for (var x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
