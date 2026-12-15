import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/core/widgets/elements/naari_avatar.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/bloc/auth_state.dart';
import 'package:my_new_app/features/booking/bloc/booking_bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_bloc.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_event.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_demo_bubble.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_feedback_panel.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_header_bar.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_input_bar.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_studio_files_card.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_text_bubble.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_timeline_card.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_version_card.dart';
import 'package:my_new_app/features/producer_chat/widgets/chat_voice_bubble.dart';
import 'package:my_new_app/features/producer_chat/widgets/production_flow_strip.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ProducerChatPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ProducerChatPage> createState() => _ProducerChatPageState();
}

class _ProducerChatPageState extends State<ProducerChatPage> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: NaariMotion.sheet,
        curve: NaariMotion.ease,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      resizeToAvoidBottomInset: true,
      safeBottom: false,
      scrollContent: false,
      child: BlocConsumer<ProducerChatBloc, ProducerChatState>(
        listener: (context, chatState) {
          _scrollToBottom();
          final projectBloc = context.read<ProjectBloc>();
          if (chatState.latestStage > projectBloc.state.stage) {
            projectBloc.add(ProjectStageUpdated(chatState.latestStage));
          }
          if (chatState.versionMessageCount !=
              projectBloc.state.chatVersionCount) {
            projectBloc.add(
              ProjectChatVersionCountSynced(chatState.versionMessageCount),
            );
          }
        },
        builder: (context, chatState) {
          return BlocBuilder<ProjectBloc, ProjectState>(
            builder: (context, projState) {
              return BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return BlocBuilder<BookingBloc, BookingState>(
                    builder: (context, bookingState) {
                      final producer = chatState.activeProducer;
                      final headerStatus = chatState.typing
                          ? 'typing…'
                          : chatState.messages.length > 1
                          ? 'online · in production'
                          : 'online';

                      final stripStatus = _productionStatusText(
                        chatState: chatState,
                        stage: projState.stage,
                      );
                      final demoMeta =
                          '${projState.scaleName} · ${projState.bpm} BPM · '
                          '2:48 · ${projState.selectedModel.name}';
                      const engineerLabel =
                          '${NaariSeedData.engineerName} · '
                          '${NaariSeedData.engineerRole}';

                      return Column(
                        children: [
                          ChatHeaderBar(
                            producer: producer,
                            statusText: headerStatus,
                            onBack: () => Get.back<void>(),
                          ),
                          ProductionFlowStrip(
                            songTitle: projState.title,
                            statusLabel: stripStatus,
                            currentStage: projState.stage,
                          ),
                          Expanded(
                            child: ListView(
                              controller: _scrollController,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 20,
                              ),
                              children: [
                                ...chatState.messages.map((msg) {
                                  final isSinger =
                                      msg.sender == ChatSender.singer;
                                  final isEngineer =
                                      msg.sender == ChatSender.engineer;
                                  final align = isSinger
                                      ? CrossAxisAlignment.end
                                      : CrossAxisAlignment.start;

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: Column(
                                      crossAxisAlignment: align,
                                      children: [
                                        if (isEngineer) ...[
                                          const Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              NaariAvatar(
                                                initials: NaariSeedData
                                                    .engineerInitials,
                                                backgroundColor:
                                                    NaariColors.success,
                                                size: 22,
                                                fontSize: 10,
                                              ),
                                              SizedBox(width: 8),
                                              NaariEyebrow(
                                                engineerLabel,
                                                size: 10,
                                                color: NaariColors.ink3,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                        ],
                                        _buildBubble(
                                          context: context,
                                          msg: msg,
                                          chatState: chatState,
                                          songTitle: projState.title,
                                          demoMeta: demoMeta,
                                          studioShortName: bookingState
                                              .selectedStudio
                                              .shortName,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          msg.timeLabel,
                                          style: NaariTypography.mono(
                                            size: 11,
                                            color: NaariColors.mutedOnDark1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                                if (chatState.typing)
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: NaariColors.paper,
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(16),
                                          topRight: Radius.circular(16),
                                          bottomRight: Radius.circular(16),
                                          bottomLeft: Radius.circular(4),
                                        ),
                                        border: Border.all(
                                          color: NaariColors.line1,
                                        ),
                                      ),
                                      child: Text(
                                        '${chatState.typingName} is typing…',
                                        style: NaariTypography.body(
                                          size: 13,
                                          color: NaariColors.ink3,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (chatState.feedbackPrompt)
                                  ChatFeedbackPanel(
                                    kind: chatState.feedbackKind,
                                    revRound: chatState.revRound,
                                    mixRound: chatState.mixRound,
                                    masterRound: chatState.masterRound,
                                    selectedSuggestion: chatState.suggestion,
                                    customOpen: chatState.customOpen,
                                    customText: chatState.customText,
                                    canSubmit: chatState.canSubmitFeedback,
                                    onSuggestionTap: (s) => context
                                        .read<ProducerChatBloc>()
                                        .add(ProducerSuggestionPicked(s)),
                                    onToggleCustom: () =>
                                        context.read<ProducerChatBloc>().add(
                                          const ProducerCustomFeedbackToggled(),
                                        ),
                                    onCustomTextChanged: (t) => context
                                        .read<ProducerChatBloc>()
                                        .add(ProducerCustomTextChanged(t)),
                                    onSubmitFeedback: () =>
                                        context.read<ProducerChatBloc>().add(
                                          ProducerFeedbackSubmitted(
                                            singerFirstName:
                                                authState.firstName,
                                            scaleName: projState.scaleName,
                                          ),
                                        ),
                                    onApprove: () =>
                                        context.read<ProducerChatBloc>().add(
                                          ProducerVersionApproved(
                                            singerFirstName:
                                                authState.firstName,
                                            scaleName: projState.scaleName,
                                          ),
                                        ),
                                  ),
                                if (chatState.studioPrompt)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: NaariButton(
                                      label: 'Find a studio near you',
                                      fullWidth: true,
                                      leadingIcon: LucideIcons.mapPin,
                                      onPressed: () => unawaited(
                                        Get.toNamed<void>(AppRoutes.studios),
                                      ),
                                    ),
                                  ),
                                if (chatState.finalVersion != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: NaariButton(
                                      label: 'Submit to A&R',
                                      fullWidth: true,
                                      trailingIcon: LucideIcons.chevronRight,
                                      onPressed: () => unawaited(
                                        Get.toNamed<void>(AppRoutes.finalTrack),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          ChatInputBar(
                            draft: chatState.draft,
                            onDraftChanged: (v) => context
                                .read<ProducerChatBloc>()
                                .add(ProducerDraftChanged(v)),
                            onSend: () => context.read<ProducerChatBloc>().add(
                              const ProducerDraftSent(),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBubble({
    required BuildContext context,
    required ChatMessageModel msg,
    required ProducerChatState chatState,
    required String songTitle,
    required String demoMeta,
    required String studioShortName,
  }) {
    final isSinger = msg.sender == ChatSender.singer;
    return switch (msg.type) {
      ChatMessageType.text => ChatTextBubble(
        text: msg.text,
        isFromSinger: isSinger,
      ),
      ChatMessageType.voice => ChatVoiceBubble(
        duration: msg.duration,
        isFromSinger: isSinger,
        playing: chatState.voicePlayingKey == msg.id,
        onTogglePlay: () => context.read<ProducerChatBloc>().add(
          ProducerVoicePlayToggled(msg.id),
        ),
      ),
      ChatMessageType.demo => ChatDemoBubble(title: songTitle, meta: demoMeta),
      ChatMessageType.timeline => const ChatTimelineCard(),
      ChatMessageType.files => ChatStudioFilesCard(
        messageId: msg.id,
        takes: NaariSeedData.studioTakes,
        studioShortName: studioShortName,
        playingKey: chatState.voicePlayingKey,
        onToggleTakePlay: (key) =>
            context.read<ProducerChatBloc>().add(ProducerVoicePlayToggled(key)),
      ),
      ChatMessageType.version => ChatVersionCard(
        label: msg.versionLabel,
        note: msg.versionNote,
        duration: msg.duration,
        playing: chatState.voicePlayingKey == msg.id,
        isFinalized: chatState.finalVersion == msg.versionLabel,
        canFinalize: msg.isMastered && chatState.finalVersion == null,
        onTogglePlay: () => context.read<ProducerChatBloc>().add(
          ProducerVoicePlayToggled(msg.id),
        ),
        onFinalize: () => context.read<ProducerChatBloc>().add(
          ProducerVersionFinalized(msg.versionLabel),
        ),
      ),
    };
  }

  String _productionStatusText({
    required ProducerChatState chatState,
    required int stage,
  }) {
    if (chatState.finalVersion != null) {
      return 'final · ${chatState.finalVersion}';
    }
    if (chatState.feedbackKind == FeedbackKind.master &&
        chatState.feedbackPrompt) {
      return '${NaariSeedData.engineerName} · mastering';
    }
    if (chatState.feedbackKind == FeedbackKind.mix &&
        chatState.feedbackPrompt) {
      return '${NaariSeedData.engineerName} · mixing';
    }
    if (stage >= 5) return 'mixing and mastering';
    if (stage >= 4) return 'studio recorded';
    if (chatState.feedbackPrompt) {
      return 'round ${chatState.revRound} · your call';
    }
    final eta = DateTimeFormatter.formatShortDateOffset(5);
    return 'first version by $eta';
  }
}
