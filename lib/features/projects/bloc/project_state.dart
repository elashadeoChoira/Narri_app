import 'dart:math' as math;

import 'package:equatable/equatable.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/ai_model_option.dart';

class ProjectState extends Equatable {
  const new({
    this.projectId = 'p1',
    this.title = 'Raat Rani',
    this.stage = 1,
    this.root = 'D',
    this.mode = 'minor',
    this.bpm = 90,
    this.demoPrompt = '',
    this.demoChips = const [],
    this.modelId = 'oasis',
    this.modelChosen = false,
    this.demoVersion = 1,
    this.chatVersionCount = 0,
    this.reprompt = '',
    this.repromptChip,
    this.lyricTheme = '',
    this.mood = 'Hopeful',
    this.lyrics = '',
    this.lyricsBusy = false,
    this.lyricsPanelOpen = true,
    this.journeyOpen = false,
    this.uploadOpen = false,
    this.buildStep = 0,
    this.buildCompleted = false,
    this.dockedRoute,
  });

  final String projectId;
  final String title;
  final int stage;
  final String root;
  final String mode;
  final int bpm;
  final String demoPrompt;
  final List<String> demoChips;
  final String modelId;
  final bool modelChosen;
  final int demoVersion;
  final int chatVersionCount;
  final String reprompt;
  final String? repromptChip;
  final String lyricTheme;
  final String mood;
  final String lyrics;
  final bool lyricsBusy;
  final bool lyricsPanelOpen;
  final bool journeyOpen;
  final bool uploadOpen;
  final int buildStep;
  final bool buildCompleted;
  final String? dockedRoute;

  String get scaleName => '$root $mode';

  String get keyShort => '$root${mode == 'minor' ? 'm' : ''}';

  int get totalVersionCount =>
      math.max(demoVersion, chatVersionCount + demoVersion - 1).clamp(1, 99);

  AiModelOption get selectedModel => NaariSeedData.aiModels.firstWhere(
    (m) => m.id == modelId,
    orElse: () => NaariSeedData.aiModels.first,
  );

  bool get hasLyrics => lyrics.trim().isNotEmpty;

  List<String> get lyricLines =>
      lyrics.split('\n').where((line) => line.trim().isNotEmpty).toList();

  bool get canRebuildDemo => repromptChip != null || reprompt.trim().isNotEmpty;

  ProjectState copyWith({
    String? projectId,
    String? title,
    int? stage,
    String? root,
    String? mode,
    int? bpm,
    String? demoPrompt,
    List<String>? demoChips,
    String? modelId,
    bool? modelChosen,
    int? demoVersion,
    int? chatVersionCount,
    String? reprompt,
    String? repromptChip,
    bool clearRepromptChip = false,
    String? lyricTheme,
    String? mood,
    String? lyrics,
    bool? lyricsBusy,
    bool? lyricsPanelOpen,
    bool? journeyOpen,
    bool? uploadOpen,
    int? buildStep,
    bool? buildCompleted,
    String? dockedRoute,
    bool clearDockedRoute = false,
  }) {
    return ProjectState(
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      stage: stage ?? this.stage,
      root: root ?? this.root,
      mode: mode ?? this.mode,
      bpm: bpm ?? this.bpm,
      demoPrompt: demoPrompt ?? this.demoPrompt,
      demoChips: demoChips ?? this.demoChips,
      modelId: modelId ?? this.modelId,
      modelChosen: modelChosen ?? this.modelChosen,
      demoVersion: demoVersion ?? this.demoVersion,
      chatVersionCount: chatVersionCount ?? this.chatVersionCount,
      reprompt: reprompt ?? this.reprompt,
      repromptChip: clearRepromptChip
          ? null
          : (repromptChip ?? this.repromptChip),
      lyricTheme: lyricTheme ?? this.lyricTheme,
      mood: mood ?? this.mood,
      lyrics: lyrics ?? this.lyrics,
      lyricsBusy: lyricsBusy ?? this.lyricsBusy,
      lyricsPanelOpen: lyricsPanelOpen ?? this.lyricsPanelOpen,
      journeyOpen: journeyOpen ?? this.journeyOpen,
      uploadOpen: uploadOpen ?? this.uploadOpen,
      buildStep: buildStep ?? this.buildStep,
      buildCompleted: buildCompleted ?? this.buildCompleted,
      dockedRoute: clearDockedRoute ? null : (dockedRoute ?? this.dockedRoute),
    );
  }

  @override
  List<Object?> get props => [
    projectId,
    title,
    stage,
    root,
    mode,
    bpm,
    demoPrompt,
    demoChips,
    modelId,
    modelChosen,
    demoVersion,
    chatVersionCount,
    reprompt,
    repromptChip,
    lyricTheme,
    mood,
    lyrics,
    lyricsBusy,
    lyricsPanelOpen,
    journeyOpen,
    uploadOpen,
    buildStep,
    buildCompleted,
    dockedRoute,
  ];
}
