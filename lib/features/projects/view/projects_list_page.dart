import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/project_list_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/models/project_model.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ProjectsListPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final savedProjects = Get.find<ProjectRepository>().getSavedProjects();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      scrollContent: false,
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, projectState) {
          return BlocBuilder<BookingBloc, BookingState>(
            builder: (context, bookingState) {
              final activeProject = ProjectModel(
                id: 'p1',
                title: projectState.title,
                meta:
                    '${projectState.scaleName} · ${projectState.bpm} BPM · '
                    '2:48',
                stage: bookingState.shortlisted ? 7 : projectState.stage,
                artBg: NaariColors.crimson,
                versions: projectState.totalVersionCount,
                isActiveProject: true,
              );
              final allProjects = [activeProject, ...savedProjects];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NaariBackHeader(
                    backLabel: 'Home',
                    onBack: () =>
                        unawaited(Get.offAllNamed<void>(AppRoutes.home)),
                  ),
                  const SizedBox(height: 8),
                  Text('My projects', style: NaariTypography.display()),
                  const SizedBox(height: 12),
                  Text(
                    'Tap one to see where it is.',
                    style: NaariTypography.body(),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.only(top: 4, bottom: 12),
                      children: allProjects
                          .map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: ProjectListCard(
                                project: p,
                                onTap: () {
                                  context.read<ProjectBloc>().add(
                                    ProjectSelected(p.id),
                                  );
                                  unawaited(
                                    Get.toNamed<void>(AppRoutes.project),
                                  );
                                },
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  NaariButton(
                    label: 'New project',
                    fullWidth: true,
                    leadingIcon: LucideIcons.plus,
                    onPressed: () {
                      context.read<ProjectBloc>().add(
                        const ProjectNewStarted(),
                      );
                      unawaited(Get.toNamed<void>(AppRoutes.addDemo));
                    },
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
