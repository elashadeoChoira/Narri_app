import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_art_tile.dart';
import 'package:my_new_app/core/widgets/elements/naari_status_badge.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/project_model.dart';

class ProjectListCard extends StatelessWidget {
  const new({required this.project, required this.onTap, super.key});

  final ProjectModel project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final stageInfo = NaariSeedData.stages[(project.stage - 1).clamp(0, 6)];
    final (badgeLabel, badgeBg, badgeFg) = _badgeForStage(project.stage);
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(project.title, style: NaariTypography.cardTitle()),
        const SizedBox(height: 2),
        Text(project.meta, style: NaariTypography.mono()),
        const SizedBox(height: 4),
        Text(
          '${stageInfo.label} · v${project.versions}',
          style: NaariTypography.body(size: 13, height: 1.3),
        ),
      ],
    );
    final badge = NaariStatusBadge(
      label: badgeLabel,
      backgroundColor: badgeBg,
      textColor: badgeFg,
      fontSize: 10,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 380;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: NaariColors.paper,
              borderRadius: NaariRadii.cardRadius,
              border: Border.all(color: NaariColors.line1),
              boxShadow: NaariSpacing.cardShadow,
            ),
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          NaariArtTile(
                            title: project.title,
                            backgroundColor: project.artBg,
                          ),
                          const SizedBox(width: 14),
                          Expanded(child: details),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Align(alignment: Alignment.centerRight, child: badge),
                    ],
                  )
                : Row(
                    children: [
                      NaariArtTile(
                        title: project.title,
                        backgroundColor: project.artBg,
                      ),
                      const SizedBox(width: 14),
                      Expanded(child: details),
                      const SizedBox(width: 8),
                      badge,
                    ],
                  ),
          ),
        );
      },
    );
  }

  (String, Color, Color) _badgeForStage(int stage) {
    if (stage >= 7) {
      return ('shortlisted', NaariColors.crimsonTint, NaariColors.crimsonDeep);
    }
    if (stage >= 6) {
      return ('a&r reviewing', NaariColors.blueTint, NaariColors.blueDeep);
    }
    if (stage >= 5) {
      return ('with a&r', NaariColors.blueTint, NaariColors.blueDeep);
    }
    if (stage >= 3) {
      return ('in production', NaariColors.successTint, NaariColors.success);
    }
    if (stage >= 2) {
      return ('demo ready', NaariColors.creamDeep, NaariColors.ink3);
    }
    return ('demo', NaariColors.creamDeep, NaariColors.ink3);
  }
}
