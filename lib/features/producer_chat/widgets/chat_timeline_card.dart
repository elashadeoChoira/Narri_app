import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class ChatTimelineCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final firstArrangementDate = DateTimeFormatter.formatShortDateOffset(5);
    final rows = [
      ('First arrangement', firstArrangementDate),
      ('Revision rounds', '2 days each'),
      ('Studio session', 'after you approve'),
    ];

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: 260,
        maxWidth: MediaQuery.sizeOf(context).width * 0.84,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: NaariColors.paper,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
          border: Border.all(color: NaariColors.line1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NaariEyebrow('Timeline', color: NaariColors.blue),
            const SizedBox(height: 10),
            ...rows.map(
              (r) => Container(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: NaariColors.line1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(r.$1, style: NaariTypography.uiLabel(size: 14)),
                    const SizedBox(width: 12),
                    Text(
                      r.$2,
                      style: NaariTypography.mono(color: NaariColors.ink2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
