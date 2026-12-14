import 'package:equatable/equatable.dart';

enum ChatSender { singer, producer, engineer }

enum ChatMessageType { text, voice, demo, version, files, timeline }

enum FeedbackKind { arrangement, mix, master }

class StudioTakeItem extends Equatable {
  const new({required this.name, required this.note, required this.duration});

  final String name;
  final String note;
  final String duration;

  @override
  List<Object?> get props => [name, note, duration];
}

class ChatMessageModel extends Equatable {
  const new({
    required this.id,
    required this.sender,
    required this.type,
    required this.dayOffset,
    required this.timeLabel,
    this.text = '',
    this.duration = '',
    this.versionLabel = '',
    this.versionNote = '',
    this.isMastered = false,
  });

  final String id;
  final ChatSender sender;
  final ChatMessageType type;
  final int dayOffset;
  final String timeLabel;
  final String text;
  final String duration;
  final String versionLabel;
  final String versionNote;
  final bool isMastered;

  @override
  List<Object?> get props => [
    id,
    sender,
    type,
    dayOffset,
    timeLabel,
    text,
    duration,
    versionLabel,
    versionNote,
    isMastered,
  ];
}
