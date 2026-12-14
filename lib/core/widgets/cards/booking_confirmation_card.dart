import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';

class BookingConfirmationCard extends StatelessWidget {
  const new({
    required this.studioName,
    required this.studioAddress,
    required this.dayLabel,
    required this.slotRangeLabel,
    required this.producerName,
    required this.paidLabel,
    required this.upiRef,
    super.key,
  });

  final String studioName;
  final String studioAddress;
  final String dayLabel;
  final String slotRangeLabel;
  final String producerName;
  final String paidLabel;
  final String upiRef;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(studioName, style: NaariTypography.cardTitle(size: 20)),
          const SizedBox(height: 6),
          Text(studioAddress, style: NaariTypography.body(size: 14)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _cell('Date', dayLabel)),
              const SizedBox(width: 12),
              Expanded(child: _cell('Time', slotRangeLabel)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _cell('Producer', '$producerName · remote')),
              const SizedBox(width: 12),
              Expanded(
                child: _cell('Booking', NaariSeedData.bookingReferenceId),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _cell('Paid', paidLabel)),
              const SizedBox(width: 12),
              Expanded(child: _cell('UPI ref', upiRef)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cell(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NaariEyebrow(label, color: NaariColors.ink3, letterSpacingEm: 0.1),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: NaariTypography.mono(size: 13, color: NaariColors.ink1),
        ),
      ],
    );
  }
}
