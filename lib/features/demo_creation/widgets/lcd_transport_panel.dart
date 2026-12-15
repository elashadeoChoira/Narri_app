import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/elements/naari_beat_indicators.dart';

class LcdTransportPanel extends StatelessWidget {
  const new({
    required this.bpm,
    required this.keyShort,
    required this.metroOn,
    required this.recSec,
    required this.beat,
    required this.barBeatLabel,
    required this.onOpenBpm,
    required this.onToggleMetro,
    super.key,
  });

  final int bpm;
  final String keyShort;
  final bool metroOn;
  final int recSec;
  final int beat;
  final String barBeatLabel;
  final VoidCallback onOpenBpm;
  final VoidCallback onToggleMetro;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: NaariColors.ink2,
        borderRadius: NaariRadii.cardRadius,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onOpenBpm,
                  child: _statBox(value: '$bpm', label: 'tempo'),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _statBox(value: '4/4', label: 'time'),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _statBox(value: keyShort, label: 'key'),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onToggleMetro,
                child: Container(
                  width: 52,
                  height: 44,
                  decoration: BoxDecoration(
                    color: metroOn ? NaariColors.blue : NaariColors.ink1,
                    borderRadius: NaariRadii.fieldRadius,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    LucideIcons.timer,
                    size: 20,
                    color: NaariColors.creamText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    DateTimeFormatter.formatMmSs(recSec),
                    style: NaariTypography.mono(
                      size: 34,
                      weight: FontWeight.w600,
                      color: NaariColors.creamText,
                      height: 1,
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  NaariBeatIndicators(activeBeat: beat),
                  const SizedBox(height: 6),
                  Text(
                    'bar $barBeatLabel',
                    style: NaariTypography.mono(
                      color: NaariColors.mutedOnDark1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox({required String value, required String label}) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: NaariColors.ink1,
        borderRadius: NaariRadii.fieldRadius,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: NaariTypography.mono(
              size: 18,
              weight: FontWeight.w600,
              color: NaariColors.creamText,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            style: NaariTypography.eyebrow(
              size: 9,
              color: NaariColors.mutedOnDark1,
            ),
          ),
        ],
      ),
    );
  }
}
