import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class BookingCostCard extends StatelessWidget {
  const new({
    required this.fullAmountLabel,
    required this.producerName,
    required this.discountAmountLabel,
    required this.youPayLabel,
    super.key,
  });

  final String fullAmountLabel;
  final String producerName;
  final String discountAmountLabel;
  final String youPayLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: NaariColors.creamDeep,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      child: Column(
        children: [
          _row('Studio, 3 hours · engineer', fullAmountLabel),
          const SizedBox(height: 6),
          _row('$producerName joining remotely', 'included'),
          const SizedBox(height: 6),
          _row(
            'naari special discount · 50%',
            '−$discountAmountLabel',
            color: NaariColors.success,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.only(top: 8),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: NaariColors.line2)),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Text('You pay', style: NaariTypography.cardTitle(size: 16)),
                Text(
                  youPayLabel,
                  style: NaariTypography.display(
                    size: 24,
                    letterSpacing: -0.02,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String left, String right, {Color? color}) {
    final textColor = color ?? NaariColors.ink2;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            left,
            style: NaariTypography.body(
              size: 14,
              color: textColor,
              height: 1.3,
            ),
          ),
        ),
        Text(right, style: NaariTypography.mono(size: 13, color: textColor)),
      ],
    );
  }
}
