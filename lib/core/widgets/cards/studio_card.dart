import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/currency_formatter.dart';
import 'package:my_new_app/data/models/studio_model.dart';

class StudioCard extends StatelessWidget {
  const new({
    required this.studio,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final StudioModel studio;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final rateLabel = '${CurrencyFormatter.formatInr(studio.hourlyRate)}/hr';
    final fullLabel = CurrencyFormatter.formatInr(studio.threeHourFullTotal);
    final payLabel = CurrencyFormatter.formatInr(studio.discountedTotal);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: NaariColors.paper,
          borderRadius: NaariRadii.cardRadius,
          border: Border.all(
            color: selected ? NaariColors.crimson : NaariColors.line1,
            width: selected ? 2 : 1,
          ),
          boxShadow: NaariSpacing.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    studio.name,
                    style: NaariTypography.cardTitle(size: 17),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  studio.distance,
                  style: NaariTypography.mono(
                    size: 13,
                    color: NaariColors.ink2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              studio.meta,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: NaariTypography.mono(),
            ),
            const SizedBox(height: 4),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Text(
                  rateLabel,
                  style: NaariTypography.display(
                    size: 17,
                    height: 1.2,
                    letterSpacing: -0.02,
                  ),
                ),
                Text('3 hrs $fullLabel', style: NaariTypography.mono()),
                Text(
                  'you pay $payLabel',
                  style: NaariTypography.mono(
                    weight: FontWeight.w600,
                    color: NaariColors.success,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
