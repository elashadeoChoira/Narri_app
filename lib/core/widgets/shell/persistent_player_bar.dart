import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/elements/naari_art_tile.dart';
import 'package:my_new_app/data/models/track_item_model.dart';

class PersistentPlayerBar extends StatelessWidget {
  const new({
    required this.track,
    required this.playing,
    required this.positionSec,
    required this.onTogglePlay,
    required this.onOpenSheet,
    super.key,
  });

  final TrackItemModel track;
  final bool playing;
  final int positionSec;
  final VoidCallback onTogglePlay;
  final VoidCallback onOpenSheet;

  @override
  Widget build(BuildContext context) {
    final progress = track.durationSec <= 0
        ? 0.0
        : (positionSec / track.durationSec).clamp(0.0, 1.0);

    return Material(
      color: NaariColors.ink1,
      child: SafeArea(
        top: false,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: NaariColors.inkDarkBorder)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LinearProgressIndicator(
                value: progress,
                minHeight: 3,
                backgroundColor: NaariColors.cream.withValues(alpha: 0.22),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  NaariColors.crimson,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 10, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: onOpenSheet,
                        child: Row(
                          children: [
                            NaariArtTile(
                              title: track.title,
                              backgroundColor: track.artBg,
                              size: 40,
                              radius: 8,
                              fontSize: 9,
                              padding: 4,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    track.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: NaariTypography.uiLabel(
                                      color: NaariColors.creamText,
                                    ),
                                  ),
                                  Text(
                                    track.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: NaariTypography.mono(
                                      size: 11,
                                      color: NaariColors.mutedOnDark2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              DateTimeFormatter.formatCompactTime(positionSec),
                              style: NaariTypography.mono(
                                size: 11,
                                color: NaariColors.mutedOnDark1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onTogglePlay,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: NaariColors.crimson,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          playing ? LucideIcons.pause : LucideIcons.play,
                          size: 20,
                          color: NaariColors.creamText,
                        ),
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onOpenSheet,
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          LucideIcons.listMusic,
                          size: 20,
                          color: NaariColors.mutedOnDark1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
