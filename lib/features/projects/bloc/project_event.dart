import 'package:equatable/equatable.dart';

sealed class ProjectEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class ProjectSelected extends ProjectEvent {
  const new(this.projectId);
  final String projectId;

  @override
  List<Object?> get props => [projectId];
}

final class ProjectNewStarted extends ProjectEvent {
  const new();
}

final class ProjectTitleChanged extends ProjectEvent {
  const new(this.title);
  final String title;

  @override
  List<Object?> get props => [title];
}

final class ProjectStageUpdated extends ProjectEvent {
  const new(this.stage);
  final int stage;

  @override
  List<Object?> get props => [stage];
}

final class ProjectJourneyToggled extends ProjectEvent {
  const new();
}

final class ProjectUploadToggled extends ProjectEvent {
  const new();
}

final class ProjectLyricThemeChanged extends ProjectEvent {
  const new(this.theme);
  final String theme;

  @override
  List<Object?> get props => [theme];
}

final class ProjectMoodSelected extends ProjectEvent {
  const new(this.mood);
  final String mood;

  @override
  List<Object?> get props => [mood];
}

final class ProjectLyricsEdited extends ProjectEvent {
  const new(this.lyrics);
  final String lyrics;

  @override
  List<Object?> get props => [lyrics];
}

final class ProjectLyricsGenerated extends ProjectEvent {
  const new();
}

final class ProjectLyricsPanelToggled extends ProjectEvent {
  const new();
}

final class ProjectScaleRootSelected extends ProjectEvent {
  const new(this.root);
  final String root;

  @override
  List<Object?> get props => [root];
}

final class ProjectScaleModeSelected extends ProjectEvent {
  const new(this.mode);
  final String mode;

  @override
  List<Object?> get props => [mode];
}

final class ProjectDemoPromptChanged extends ProjectEvent {
  const new(this.prompt);
  final String prompt;

  @override
  List<Object?> get props => [prompt];
}

final class ProjectDemoChipToggled extends ProjectEvent {
  const new(this.chip);
  final String chip;

  @override
  List<Object?> get props => [chip];
}

final class ProjectAiModelSelected extends ProjectEvent {
  const new(this.modelId);
  final String modelId;

  @override
  List<Object?> get props => [modelId];
}

final class ProjectAiModelConfirmed extends ProjectEvent {
  const new();
}

final class ProjectBuildStarted extends ProjectEvent {
  const new({this.incrementDemoVersion = false});
  final bool incrementDemoVersion;

  @override
  List<Object?> get props => [incrementDemoVersion];
}

final class ProjectBuildStepTicked extends ProjectEvent {
  const new(this.step);
  final int step;

  @override
  List<Object?> get props => [step];
}

final class ProjectBuildFinished extends ProjectEvent {
  const new();
}

final class ProjectRepromptChipToggled extends ProjectEvent {
  const new(this.chip);
  final String chip;

  @override
  List<Object?> get props => [chip];
}

final class ProjectRepromptChanged extends ProjectEvent {
  const new(this.text);
  final String text;

  @override
  List<Object?> get props => [text];
}

final class ProjectDocked extends ProjectEvent {
  const new(this.route);
  final String? route;

  @override
  List<Object?> get props => [route];
}

final class ProjectBpmSynced extends ProjectEvent {
  const new(this.bpm);
  final int bpm;

  @override
  List<Object?> get props => [bpm];
}

final class ProjectChatVersionCountSynced extends ProjectEvent {
  const new(this.chatVersions);
  final int chatVersions;

  @override
  List<Object?> get props => [chatVersions];
}

final class ProjectReset extends ProjectEvent {
  const new();
}
