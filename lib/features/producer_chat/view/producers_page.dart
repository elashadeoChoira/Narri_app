import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/cards/producer_card.dart';
import 'package:my_new_app/core/widgets/elements/naari_back_header.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/elements/naari_pill_chip.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/repositories/studio_producer_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_event.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ProducersPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = Get.find<ProducerChatRepository>();

    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
      child: BlocBuilder<ProducerChatBloc, ProducerChatState>(
        builder: (context, chatState) {
          return BlocBuilder<ProjectBloc, ProjectState>(
            builder: (context, projState) {
              return BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  final producers = repo.getProducers(chatState.sortMode);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NaariBackHeader(
                        backLabel: 'Project',
                        onBack: () => Get.back<void>(),
                      ),
                      const SizedBox(height: 6),
                      const NaariEyebrow('Step 2 of 5'),
                      const SizedBox(height: 8),
                      Text(
                        'Producers who fit your voice',
                        style: NaariTypography.display(size: 32),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const NaariEyebrow('Sort', color: NaariColors.ink3),
                          const SizedBox(width: 8),
                          NaariPillChip(
                            label: 'Match',
                            selected:
                                chatState.sortMode == ProducerSortMode.match,
                            onTap: () => context.read<ProducerChatBloc>().add(
                              const ProducerSortChanged(ProducerSortMode.match),
                            ),
                          ),
                          const SizedBox(width: 8),
                          NaariPillChip(
                            label: 'Nearest',
                            selected:
                                chatState.sortMode == ProducerSortMode.near,
                            onTap: () => context.read<ProducerChatBloc>().add(
                              const ProducerSortChanged(ProducerSortMode.near),
                            ),
                          ),
                          const SizedBox(width: 8),
                          NaariPillChip(
                            label: 'Region',
                            selected:
                                chatState.sortMode == ProducerSortMode.region,
                            onTap: () => context.read<ProducerChatBloc>().add(
                              const ProducerSortChanged(
                                ProducerSortMode.region,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...producers.map((p) {
                        final isSentToThis = chatState.producerId == p.id;
                        final isSentToOther =
                            chatState.producerId != null && !isSentToThis;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProducerCard(
                            producer: p,
                            isSentToThis: isSentToThis,
                            isSentToOther: isSentToOther,
                            showRegionInDistance:
                                chatState.sortMode == ProducerSortMode.region,
                            onAction: () {
                              if (!isSentToThis) {
                                context.read<ProducerChatBloc>().add(
                                  ProducerDemoSent(
                                    producerId: p.id,
                                    singerFirstName: authState.firstName,
                                    scaleName: projState.scaleName,
                                  ),
                                );
                                context.read<ProjectBloc>().add(
                                  const ProjectStageUpdated(3),
                                );
                              }
                              unawaited(Get.toNamed<void>(AppRoutes.chat));
                            },
                          ),
                        );
                      }),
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
}
