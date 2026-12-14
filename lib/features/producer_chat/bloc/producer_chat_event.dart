import 'package:equatable/equatable.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';
import 'package:my_new_app/data/repositories/studio_producer_repository.dart';

sealed class ProducerChatEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class ProducerSortChanged extends ProducerChatEvent {
  const new(this.sortMode);
  final ProducerSortMode sortMode;

  @override
  List<Object?> get props => [sortMode];
}

final class ProducerDemoSent extends ProducerChatEvent {
  const new({
    required this.producerId,
    required this.singerFirstName,
    required this.scaleName,
  });

  final String producerId;
  final String singerFirstName;
  final String scaleName;

  @override
  List<Object?> get props => [producerId, singerFirstName, scaleName];
}

final class ProducerScriptStepTriggered extends ProducerChatEvent {
  const new({
    required this.step,
    required this.singerFirstName,
    required this.scaleName,
  });

  final ScriptStep step;
  final String singerFirstName;
  final String scaleName;

  @override
  List<Object?> get props => [step, singerFirstName, scaleName];
}

final class ProducerTypingShown extends ProducerChatEvent {
  const new(this.sender);
  final ChatSender sender;

  @override
  List<Object?> get props => [sender];
}

final class ProducerSuggestionPicked extends ProducerChatEvent {
  const new(this.suggestion);
  final String suggestion;

  @override
  List<Object?> get props => [suggestion];
}

final class ProducerCustomFeedbackToggled extends ProducerChatEvent {
  const new();
}

final class ProducerCustomTextChanged extends ProducerChatEvent {
  const new(this.text);
  final String text;

  @override
  List<Object?> get props => [text];
}

final class ProducerFeedbackSubmitted extends ProducerChatEvent {
  const new({required this.singerFirstName, required this.scaleName});

  final String singerFirstName;
  final String scaleName;

  @override
  List<Object?> get props => [singerFirstName, scaleName];
}

final class ProducerVersionApproved extends ProducerChatEvent {
  const new({required this.singerFirstName, required this.scaleName});

  final String singerFirstName;
  final String scaleName;

  @override
  List<Object?> get props => [singerFirstName, scaleName];
}

final class ProducerPostStudioStarted extends ProducerChatEvent {
  const new({required this.singerFirstName, required this.scaleName});

  final String singerFirstName;
  final String scaleName;

  @override
  List<Object?> get props => [singerFirstName, scaleName];
}

final class ProducerDraftChanged extends ProducerChatEvent {
  const new(this.text);
  final String text;

  @override
  List<Object?> get props => [text];
}

final class ProducerDraftSent extends ProducerChatEvent {
  const new();
}

final class ProducerVoicePlayToggled extends ProducerChatEvent {
  const new(this.keyId);
  final String keyId;

  @override
  List<Object?> get props => [keyId];
}

final class ProducerVersionFinalized extends ProducerChatEvent {
  const new(this.versionLabel);
  final String versionLabel;

  @override
  List<Object?> get props => [versionLabel];
}

final class ProducerChatEnsuredForJump extends ProducerChatEvent {
  const new();
}

final class ProducerChatReset extends ProducerChatEvent {
  const new();
}
