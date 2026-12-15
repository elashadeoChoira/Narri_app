import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class LyricsTeleprompterPanel extends StatelessWidget {
  const new({
    required this.lines,
    required this.activeIndex,
    required this.isRecording,
    required this.onEditLyrics,
    super.key,
  });

  final List<String> lines;
  final int activeIndex;
  final bool isRecording;
  final VoidCallback onEditLyrics;

  @override
  Widget build(BuildContext context) {
    final hasLyrics = lines.isNotEmpty;
    final counter = hasLyrics ? '${activeIndex + 1}/${lines.length}' : '';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
        color: NaariColors.inkDarkCard,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.inkDarkBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            color: NaariColors.ink1,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isRecording
                            ? NaariColors.crimson
                            : NaariColors.ink3,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    NaariEyebrow(
                      hasLyrics && isRecording ? 'Now singing' : 'Your lyrics',
                      color: NaariColors.crimsonTint,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (counter.isNotEmpty) ...[
                      Text(
                        counter,
                        style: NaariTypography.mono(
                          size: 11,
                          color: NaariColors.mutedOnDark1,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onEditLyrics,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Text(
                          hasLyrics ? 'Edit' : 'Lyrics help',
                          style: NaariTypography.uiLabel(
                            size: 13,
                            color: NaariColors.crimsonTint,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 150,
            child: hasLyrics
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: ClipRect(
                      child: Stack(
                        children: [
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 400),
                            curve: NaariMotion.ease,
                            left: 0,
                            right: 0,
                            top: -activeIndex * 50.0 + 50.0,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List<Widget>.generate(lines.length, (
                                i,
                              ) {
                                final isCurrent = i == activeIndex;
                                final isAdjacent = (i - activeIndex).abs() == 1;
                                final color = isCurrent
                                    ? NaariColors.creamText
                                    : isAdjacent
                                    ? NaariColors.mutedOnDark3
                                    : NaariColors.mutedOnDark2;
                                return SizedBox(
                                  height: 50,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      lines[i],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: NaariTypography.display(
                                        size: isCurrent ? 21 : 17,
                                        weight: isCurrent
                                            ? FontWeight.w800
                                            : FontWeight.w700,
                                        color: color,
                                        height: 1.2,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No words yet. Sing what you have — or draft '
                          'lyrics and they scroll here while you record.',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: NaariTypography.body(
                            color: NaariColors.mutedOnDark1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: onEditLyrics,
                          child: Container(
                            width: double.infinity,
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              borderRadius: NaariRadii.pillRadius,
                              border: Border.all(
                                color: NaariColors.crimsonTint,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    'Need help with lyrics?',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: NaariTypography.uiLabel(
                                      size: 14,
                                      color: NaariColors.crimsonTint,
                                    ),
                                  ),
                                ),
                              ],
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
}
