import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_waveform_bars.dart';

class DawTrackLanes extends StatelessWidget {
  const new({
    required this.rulerBars,
    required this.isRecording,
    required this.isDone,
    required this.regionFraction,
    required this.bandNote,
    super.key,
  });

  final List<int> rulerBars;
  final bool isRecording;
  final bool isDone;
  final double regionFraction;
  final String bandNote;

  @override
  Widget build(BuildContext context) {
    final laneState = isRecording
        ? 'REC ●'
        : isDone
        ? 'take 1'
        : 'armed';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 88),
            child: SizedBox(
              height: 18,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: rulerBars
                    .map(
                      (bar) => Expanded(
                        child: Container(
                          height: 10,
                          decoration: const BoxDecoration(
                            border: Border(
                              left: BorderSide(color: NaariColors.ink3),
                            ),
                          ),
                          padding: const EdgeInsets.only(left: 4),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              '$bar',
                              style: NaariTypography.mono(
                                size: 10,
                                color: NaariColors.mutedOnDark1,
                                height: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: NaariColors.ink2,
              borderRadius: NaariRadii.fieldRadius,
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                _laneHeader(
                  icon: LucideIcons.mic,
                  label: 'Voice',
                  subLabel: laneState,
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final totalW = constraints.maxWidth;
                      final regionW = isRecording || isDone
                          ? (totalW * regionFraction).clamp(6.0, totalW)
                          : 0.0;

                      return Stack(
                        children: [
                          CustomPaint(
                            size: Size(totalW, 96),
                            painter: _GridBeatPainter(),
                          ),
                          if (regionW > 0)
                            Positioned(
                              left: 0,
                              top: 8,
                              bottom: 8,
                              width: regionW,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: NaariColors.crimson,
                                  borderRadius: BorderRadius.circular(
                                    NaariRadii.bar,
                                  ),
                                ),
                                clipBehavior: Clip.hardEdge,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                alignment: Alignment.centerLeft,
                                child: OverflowBox(
                                  maxWidth: double.infinity,
                                  alignment: Alignment.centerLeft,
                                  child: NaariWaveformBars(
                                    count: 54,
                                    playing: isRecording,
                                    color: NaariColors.creamText,
                                    maxHeight: 60,
                                    seed: 0.9,
                                  ),
                                ),
                              ),
                            ),
                          Positioned(
                            left: regionW.clamp(0.0, totalW - 2),
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 2,
                              color: NaariColors.creamText,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Opacity(
            opacity: 0.75,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: NaariColors.inkDarkCard,
                borderRadius: NaariRadii.fieldRadius,
              ),
              clipBehavior: Clip.antiAlias,
              child: Row(
                children: [
                  _laneHeader(icon: LucideIcons.audioLines, label: 'Band'),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        bandNote,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: NaariTypography.body(
                          size: 12,
                          color: NaariColors.mutedOnDark1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _laneHeader({
    required IconData icon,
    required String label,
    String? subLabel,
  }) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: NaariColors.ink1,
        border: Border(right: BorderSide(color: NaariColors.ink3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: NaariColors.creamText),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: NaariTypography.uiLabel(
              size: 13,
              color: NaariColors.creamText,
            ),
          ),
          if (subLabel != null) ...[
            const SizedBox(height: 2),
            Text(
              subLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: NaariTypography.mono(
                size: 10,
                color: NaariColors.mutedOnDark1,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _GridBeatPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = NaariColors.cream.withValues(alpha: 0.12)
      ..strokeWidth = 1;
    final step = size.width / 8;
    for (var i = 1; i < 8; i++) {
      final x = step * i;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
