import 'package:equatable/equatable.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';
import 'package:my_new_app/data/models/producer_model.dart';
import 'package:my_new_app/data/repositories/studio_producer_repository.dart';

class ProducerChatState extends Equatable {
  const new({
    this.sortMode = ProducerSortMode.match,
    this.producerId,
    this.messages = const [],
    this.chatDay = 0,
    this.typing = false,
    this.typingSender = ChatSender.producer,
    this.studioPrompt = false,
    this.feedbackPrompt = false,
    this.feedbackKind = FeedbackKind.arrangement,
    this.revRound = 1,
    this.mixRound = 1,
    this.masterRound = 1,
    this.suggestion,
    this.customOpen = false,
    this.customText = '',
    this.draft = '',
    this.voicePlayingKey,
    this.finalVersion,
    this.latestStage = 1,
  });

  final ProducerSortMode sortMode;
  final String? producerId;
  final List<ChatMessageModel> messages;
  final int chatDay;
  final bool typing;
  final ChatSender typingSender;
  final bool studioPrompt;
  final bool feedbackPrompt;
  final FeedbackKind feedbackKind;
  final int revRound;
  final int mixRound;
  final int masterRound;
  final String? suggestion;
  final bool customOpen;
  final String customText;
  final String draft;
  final String? voicePlayingKey;
  final String? finalVersion;
  final int latestStage;

  ProducerModel get activeProducer => NaariSeedData.producers.firstWhere(
    (p) => p.id == producerId,
    orElse: () => NaariSeedData.producers.first,
  );

  String get typingName => typingSender == ChatSender.engineer
      ? NaariSeedData.engineerName
      : activeProducer.name;

  int get versionMessageCount =>
      messages.where((m) => m.type == ChatMessageType.version).length;

  bool get canSubmitFeedback =>
      suggestion != null || customText.trim().isNotEmpty;

  ProducerChatState copyWith({
    ProducerSortMode? sortMode,
    String? producerId,
    bool clearProducerId = false,
    List<ChatMessageModel>? messages,
    int? chatDay,
    bool? typing,
    ChatSender? typingSender,
    bool? studioPrompt,
    bool? feedbackPrompt,
    FeedbackKind? feedbackKind,
    int? revRound,
    int? mixRound,
    int? masterRound,
    String? suggestion,
    bool clearSuggestion = false,
    bool? customOpen,
    String? customText,
    String? draft,
    String? voicePlayingKey,
    bool clearVoicePlayingKey = false,
    String? finalVersion,
    bool clearFinalVersion = false,
    int? latestStage,
  }) {
    return ProducerChatState(
      sortMode: sortMode ?? this.sortMode,
      producerId: clearProducerId ? null : (producerId ?? this.producerId),
      messages: messages ?? this.messages,
      chatDay: chatDay ?? this.chatDay,
      typing: typing ?? this.typing,
      typingSender: typingSender ?? this.typingSender,
      studioPrompt: studioPrompt ?? this.studioPrompt,
      feedbackPrompt: feedbackPrompt ?? this.feedbackPrompt,
      feedbackKind: feedbackKind ?? this.feedbackKind,
      revRound: revRound ?? this.revRound,
      mixRound: mixRound ?? this.mixRound,
      masterRound: masterRound ?? this.masterRound,
      suggestion: clearSuggestion ? null : (suggestion ?? this.suggestion),
      customOpen: customOpen ?? this.customOpen,
      customText: customText ?? this.customText,
      draft: draft ?? this.draft,
      voicePlayingKey: clearVoicePlayingKey
          ? null
          : (voicePlayingKey ?? this.voicePlayingKey),
      finalVersion: clearFinalVersion
          ? null
          : (finalVersion ?? this.finalVersion),
      latestStage: latestStage ?? this.latestStage,
    );
  }

  @override
  List<Object?> get props => [
    sortMode,
    producerId,
    messages,
    chatDay,
    typing,
    typingSender,
    studioPrompt,
    feedbackPrompt,
    feedbackKind,
    revRound,
    mixRound,
    masterRound,
    suggestion,
    customOpen,
    customText,
    draft,
    voicePlayingKey,
    finalVersion,
    latestStage,
  ];
}
