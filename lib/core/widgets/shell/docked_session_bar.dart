import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';

class DockedSessionBar extends StatelessWidget {
  const new({
    required this.dockedRoute,
    required this.projectTitle,
    required this.onResume,
    required this.onDiscard,
    super.key,
  });

  final String dockedRoute;
  final String projectTitle;
  final VoidCallback onResume;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final isBuild = dockedRoute == AppRoutes.buildDemo;
    final isPlayback = dockedRoute == AppRoutes.playback;
    final eyebrow = isBuild ? 'building · in progress' : 'in progress';
    final title = switch (dockedRoute) {
      AppRoutes.addDemo => 'Add your voice',
      AppRoutes.record => 'Recording take 1',
      AppRoutes.scale => 'Confirm your scale',
      AppRoutes.aiModel => 'Choose your AI',
      AppRoutes.buildDemo => 'Building your demo',
      AppRoutes.playback => projectTitle,
      _ => projectTitle,
    };
    final icon = isPlayback
        ? LucideIcons.audioLines
        : isBuild
        ? LucideIcons.sparkles
        : LucideIcons.mic;
    final artBg = isBuild ? NaariColors.blue : NaariColors.crimson;

    return Material(
      color: NaariColors.ink1,
      child: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: NaariColors.inkDarkBorder)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: artBg,
                  borderRadius: BorderRadius.circular(NaariRadii.artTile),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 20, color: NaariColors.creamText),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    NaariEyebrow(eyebrow, color: NaariColors.crimsonTint),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: NaariTypography.uiLabel(
                        color: NaariColors.creamText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onResume,
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: NaariColors.crimson,
                    borderRadius: NaariRadii.pillRadius,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Resume',
                    style: NaariTypography.uiLabel(
                      size: 14,
                      color: NaariColors.creamText,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onDiscard,
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(
                    LucideIcons.x,
                    size: 18,
                    color: NaariColors.mutedOnDark1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
