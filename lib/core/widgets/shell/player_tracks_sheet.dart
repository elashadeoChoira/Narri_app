import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_art_tile.dart';
import 'package:my_new_app/data/models/track_item_model.dart';

class PlayerTracksSheet extends StatelessWidget {
  const new({
    required this.tracks,
    required this.activeKeyId,
    required this.onTrackSelected,
    super.key,
  });

  final List<TrackItemModel> tracks;
  final String activeKeyId;
  final ValueChanged<TrackItemModel> onTrackSelected;

  static Future<void> show({
    required List<TrackItemModel> tracks,
    required String activeKeyId,
    required ValueChanged<TrackItemModel> onTrackSelected,
  }) {
    return Get.bottomSheet<void>(
      PlayerTracksSheet(
        tracks: tracks,
        activeKeyId: activeKeyId,
        onTrackSelected: (t) {
          Get.back<void>();
          onTrackSelected(t);
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: NaariColors.ink1.withValues(alpha: 0.5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: NaariColors.cream,
        borderRadius: NaariRadii.sheetTopRadius,
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Play a track', style: NaariTypography.cardTitle()),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Get.back<void>(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Text(
                      'Done',
                      style: NaariTypography.uiLabel(color: NaariColors.blue),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...tracks.map((track) {
              final selected = track.keyId == activeKeyId;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTrackSelected(track),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 60),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? NaariColors.crimsonTint
                          : NaariColors.paper,
                      borderRadius: NaariRadii.cardRadius,
                    ),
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
                            children: [
                              Text(
                                track.title,
                                style: NaariTypography.cardTitle(size: 16),
                              ),
                              Text(
                                track.subtitle,
                                style: NaariTypography.mono(),
                              ),
                            ],
                          ),
                        ),
                        if (selected)
                          const Icon(
                            LucideIcons.audioLines,
                            size: 20,
                            color: NaariColors.crimson,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
