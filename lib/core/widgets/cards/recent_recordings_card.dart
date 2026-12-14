import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';

class RecentRecordingsCard extends StatelessWidget {
  const new({required this.files, required this.onFilePicked, super.key});

  final List<RecentRecordingFile> files;
  final ValueChanged<RecentRecordingFile> onFilePicked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: NaariColors.creamDeep,
        borderRadius: NaariRadii.cardRadius,
        border: Border.all(color: NaariColors.line1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: NaariEyebrow('Recent recordings', color: NaariColors.ink3),
          ),
          ...files.map(
            (f) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onFilePicked(f),
              child: Container(
                constraints: const BoxConstraints(minHeight: 54),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: NaariColors.line1)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.audioLines,
                      size: 20,
                      color: NaariColors.ink1,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            f.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: NaariTypography.uiLabel(),
                          ),
                          Text(
                            f.meta,
                            style: NaariTypography.body(
                              size: 12,
                              color: NaariColors.ink3,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      f.duration,
                      style: NaariTypography.mono(
                        size: 13,
                        color: NaariColors.ink2,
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
