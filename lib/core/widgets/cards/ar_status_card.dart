import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pulsing_dot.dart';

class ArReviewingCard extends StatelessWidget {
  const new({required this.submittedOn, super.key});

  final String submittedOn;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: NaariColors.blue,
        borderRadius: NaariRadii.cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              NaariPulsingDot(),
              SizedBox(width: 8),
              NaariEyebrow('A&R reviewing', color: NaariColors.creamText),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Your track is with Universal Music India.',
            style: NaariTypography.display(
              size: 26,
              color: NaariColors.creamText,
              height: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Usually two to four weeks. You'll get a notification here "
            "the moment it's shortlisted.",
            style: NaariTypography.body(size: 14, color: NaariColors.creamText),
          ),
          const SizedBox(height: 12),
          Text(
            'Submitted $submittedOn',
            style: NaariTypography.mono(color: NaariColors.blueTint),
          ),
        ],
      ),
    );
  }
}

class ArWhatHappensNextCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What happens next', style: NaariTypography.cardTitle()),
          const SizedBox(height: 10),
          Text(
            'The A&R team will call you this week. Your producer and '
            'your studio are already looped in. Nothing else to do — '
            'you did the hard part.',
            style: NaariTypography.body(size: 14),
          ),
        ],
      ),
    );
  }
}
