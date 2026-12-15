import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/home_action_card.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      scrollContent: false,
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          return BlocBuilder<ProjectBloc, ProjectState>(
            builder: (context, projectState) {
              final totalCount = 1 + NaariSeedData.savedProjects.length;
              final lyricsSub = projectState.hasLyrics
                  ? '${projectState.mood} · tap to edit'
                  : 'Tell us the story, we draft the first verse';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/naari-wordmark.png',
                          height: 26,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          authState.displayCity,
                          style: NaariTypography.mono(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Namaste, ${authState.firstName}.',
                    style: NaariTypography.display(),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                HomeHeroActionCard(
                                  icon: LucideIcons.mic,
                                  eyebrow: 'New project',
                                  title: 'Record a new song',
                                  subtitle:
                                      'One recording starts one journey — '
                                      'demo, producer, studio, A&R.',
                                  onTap: () {
                                    context.read<ProjectBloc>().add(
                                      const ProjectNewStarted(),
                                    );
                                    unawaited(
                                      Get.toNamed<void>(AppRoutes.addDemo),
                                    );
                                  },
                                ),
                                const SizedBox(height: 14),
                                HomeSecondaryActionCard(
                                  eyebrow: 'AI lyrics writer',
                                  eyebrowColor: NaariColors.blue,
                                  title: 'Need help with lyrics?',
                                  subtitle: lyricsSub,
                                  icon: LucideIcons.penLine,
                                  onTap: () => unawaited(
                                    Get.toNamed<void>(AppRoutes.lyrics),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                HomeSecondaryActionCard(
                                  eyebrow: 'My projects',
                                  eyebrowColor: NaariColors.ink3,
                                  title: 'My projects · $totalCount',
                                  subtitle: 'Saawan, Khwaab and your new song',
                                  icon: LucideIcons.folderOpen,
                                  onTap: () => unawaited(
                                    Get.toNamed<void>(AppRoutes.projects),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
