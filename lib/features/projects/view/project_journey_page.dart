import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/journey_stage_hero_card.dart';
import 'package:my_new_app/core/widgets/cards/journey_timeline_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/models/project_model.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_event.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ProjectJourneyPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = Get.find<ProjectRepository>();
    final savedProjects = repo.getSavedProjects();
    final stages = repo.getStages();

    return NaariPageScaffold(
      child: BlocBuilder<ProjectBloc, ProjectState>(
        builder: (context, projectState) {
          return BlocBuilder<BookingBloc, BookingState>(
            builder: (context, bookingState) {
              return BlocBuilder<ProducerChatBloc, ProducerChatState>(
                builder: (context, chatState) {
                  final viewed = savedProjects.cast<ProjectModel?>().firstWhere(
                    (p) => p?.id == projectState.projectId,
                    orElse: () => null,
                  );
                  final isLive = viewed == null;
                  final vStage = viewed != null
                      ? viewed.stage
                      : projectState.stage;
                  final vShort = viewed != null
                      ? viewed.stage >= 7
                      : bookingState.shortlisted;
                  final cStage = vShort ? 7 : math.min(vStage, 7);

                  final title = viewed?.title ?? projectState.title;
                  final meta = viewed != null
                      ? '${viewed.meta} · v${viewed.versions}'
                      : '${projectState.scaleName} · ${projectState.bpm} '
                            'BPM · v${projectState.totalVersionCount}';

                  final cta = _ctaForStage(
                    cStage,
                    producerName: chatState.activeProducer.name,
                  );

                  final facts = viewed != null
                      ? [
                          JourneySummaryFact(
                            label: 'Details',
                            value: viewed.meta,
                          ),
                          JourneySummaryFact(
                            label: 'Versions',
                            value: 'v${viewed.versions}',
                          ),
                          JourneySummaryFact(
                            label: 'Stage',
                            value: stages[(viewed.stage - 1).clamp(0, 6)].label,
                          ),
                        ]
                      : [
                          JourneySummaryFact(
                            label: 'Scale',
                            value: projectState.scaleName,
                          ),
                          JourneySummaryFact(
                            label: 'Tempo',
                            value: '${projectState.bpm} BPM',
                          ),
                          JourneySummaryFact(
                            label: 'Versions',
                            value: 'v${projectState.totalVersionCount}',
                          ),
                        ];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
                        child: NaariBackHeader(
                          backLabel: 'My projects',
                          onBack: () => Get.back<void>(),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: NaariTypography.display(size: 36),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(meta, style: NaariTypography.mono()),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'step $cStage of 7',
                              style: NaariTypography.mono(),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                          child: Column(
                            children: [
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => context.read<ProjectBloc>().add(
                                  const ProjectJourneyToggled(),
                                ),
                                child: Container(
                                  height: 56,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  decoration: BoxDecoration(
                                    color: NaariColors.paper,
                                    borderRadius: NaariRadii.cardRadius,
                                    border: Border.all(
                                      color: NaariColors.line1,
                                    ),
                                    boxShadow: NaariSpacing.cardShadow,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Your journey',
                                          style: NaariTypography.cardTitle(
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        projectState.journeyOpen
                                            ? 'close'
                                            : 'all 7 steps',
                                        style: NaariTypography.mono(),
                                      ),
                                      const SizedBox(width: 10),
                                      Icon(
                                        projectState.journeyOpen
                                            ? LucideIcons.chevronUp
                                            : LucideIcons.chevronDown,
                                        size: 20,
                                        color: NaariColors.ink1,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                child: projectState.journeyOpen
                                    ? JourneyTimelineCard(
                                        stages: stages,
                                        currentStage: vStage,
                                        isShortlisted: vShort,
                                        onStageTap: (stage) {
                                          if (stage.route == AppRoutes.chat) {
                                            const event =
                                                ProducerChatEnsuredForJump();
                                            context
                                                .read<ProducerChatBloc>()
                                                .add(event);
                                          }
                                          unawaited(
                                            Get.toNamed<void>(stage.route),
                                          );
                                        },
                                      )
                                    : JourneyStageHeroCard(
                                        eyebrow: cta.eyebrow,
                                        stepCountLabel: 'step $cStage of 7',
                                        title: cta.title,
                                        line: cta.line,
                                        currentStage: cStage,
                                        backgroundColor: cta.bg,
                                        facts: facts,
                                        showCta: isLive,
                                        ctaLabel: cta.buttonLabel,
                                        onCtaPressed: () {
                                          if (cta.route == AppRoutes.chat) {
                                            const event =
                                                ProducerChatEnsuredForJump();
                                            context
                                                .read<ProducerChatBloc>()
                                                .add(event);
                                          }
                                          unawaited(
                                            Get.toNamed<void>(cta.route),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  _StageCta _ctaForStage(int stage, {required String producerName}) {
    return switch (stage) {
      1 => const _StageCta(
        eyebrow: 'Step 1',
        title: 'Add your voice',
        buttonLabel: 'Add your demo',
        route: AppRoutes.addDemo,
        bg: NaariColors.crimson,
        line: 'One recording is all it takes to start.',
      ),
      2 => const _StageCta(
        eyebrow: 'Step 2',
        title: 'Your demo is ready',
        buttonLabel: 'Send to producers',
        route: AppRoutes.producers,
        bg: NaariColors.crimson,
        line: 'It sounds like a song now. Send it out.',
      ),
      3 => _StageCta(
        eyebrow: 'Step 3',
        title: '$producerName is on it',
        buttonLabel: 'Open the thread',
        route: AppRoutes.chat,
        bg: NaariColors.blue,
        line: 'A real producer is shaping your song.',
      ),
      4 => const _StageCta(
        eyebrow: 'Step 4',
        title: 'Studio time',
        buttonLabel: 'Book a studio',
        route: AppRoutes.studios,
        bg: NaariColors.crimson,
        line: 'Your best take is still ahead of you.',
      ),
      5 => const _StageCta(
        eyebrow: 'Step 5',
        title: 'Ready for A&R',
        buttonLabel: 'Submit to A&R',
        route: AppRoutes.finalTrack,
        bg: NaariColors.blue,
        line: 'This is the part you have been working towards.',
      ),
      6 => const _StageCta(
        eyebrow: 'With A&R',
        title: 'Universal is listening',
        buttonLabel: 'See status',
        route: AppRoutes.finalTrack,
        bg: NaariColors.blue,
        line: 'Two to four weeks. We tell you the moment it moves.',
      ),
      _ => const _StageCta(
        eyebrow: 'Shortlisted',
        title: 'Universal picked your track',
        buttonLabel: 'See your track',
        route: AppRoutes.finalTrack,
        bg: NaariColors.crimson,
        line: 'Her voice to the world — this is where it starts.',
      ),
    };
  }
}

class _StageCta {
  const new({
    required this.eyebrow,
    required this.title,
    required this.buttonLabel,
    required this.route,
    required this.bg,
    required this.line,
  });

  final String eyebrow;
  final String title;
  final String buttonLabel;
  final String route;
  final Color bg;
  final String line;
}
