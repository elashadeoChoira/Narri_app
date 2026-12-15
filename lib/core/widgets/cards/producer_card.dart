import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_avatar.dart';
import 'package:my_new_app/core/widgets/elements/naari_status_badge.dart';
import 'package:my_new_app/data/models/producer_model.dart';

class ProducerCard extends StatelessWidget {
  const new({
    required this.producer,
    required this.isSentToThis,
    required this.isSentToOther,
    required this.showRegionInDistance,
    required this.onAction,
    super.key,
  });

  final ProducerModel producer;
  final bool isSentToThis;
  final bool isSentToOther;
  final bool showRegionInDistance;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final kmText =
        '${NumberFormat.decimalPattern('en_IN').format(producer.km)} km';
    final distLabel = showRegionInDistance
        ? '${producer.region} · $kmText'
        : kmText;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: NaariColors.paper,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
        boxShadow: NaariSpacing.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              NaariAvatar(
                initials: producer.initials,
                backgroundColor: producer.avatarBg,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(producer.name, style: NaariTypography.cardTitle()),
                    Text(
                      producer.city,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: NaariTypography.body(
                        size: 13,
                        color: NaariColors.ink3,
                        height: 1.3,
                      ),
                    ),
                    Text(
                      distLabel,
                      style: NaariTypography.mono(color: NaariColors.blue),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              NaariStatusBadge(
                label: producer.matchLabel,
                backgroundColor: NaariColors.blueTint,
                textColor: NaariColors.blueDeep,
                fontSize: 11,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Opacity(
            opacity: isSentToOther ? 0.4 : 1.0,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: isSentToOther ? null : onAction,
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: isSentToThis ? NaariColors.blue : NaariColors.crimson,
                  borderRadius: NaariRadii.pillRadius,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isSentToThis
                          ? LucideIcons.messageCircle
                          : LucideIcons.send,
                      size: 18,
                      color: NaariColors.creamText,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        isSentToThis ? 'Open thread' : 'Send my demo',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: NaariTypography.uiLabel(
                          size: 16,
                          color: NaariColors.creamText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
