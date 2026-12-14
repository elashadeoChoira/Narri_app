import 'dart:async';
import 'dart:math' as math;

import 'package:bloc/bloc.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';
import 'package:my_new_app/features/projects/bloc/project_state.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  new({required this._repository}) : super(const ProjectState()) {
    on<ProjectSelected>(_onSelected);
    on<ProjectNewStarted>(_onNewStarted);
    on<ProjectTitleChanged>(_onTitleChanged);
    on<ProjectStageUpdated>(_onStageUpdated);
    on<ProjectJourneyToggled>(_onJourneyToggled);
    on<ProjectUploadToggled>(_onUploadToggled);
    on<ProjectLyricThemeChanged>(_onLyricThemeChanged);
    on<ProjectMoodSelected>(_onMoodSelected);
    on<ProjectLyricsEdited>(_onLyricsEdited);
    on<ProjectLyricsGenerated>(_onLyricsGenerated);
    on<ProjectLyricsPanelToggled>(_onLyricsPanelToggled);
    on<ProjectScaleRootSelected>(_onScaleRootSelected);
    on<ProjectScaleModeSelected>(_onScaleModeSelected);
    on<ProjectDemoPromptChanged>(_onDemoPromptChanged);
    on<ProjectDemoChipToggled>(_onDemoChipToggled);
    on<ProjectAiModelSelected>(_onAiModelSelected);
    on<ProjectAiModelConfirmed>(_onAiModelConfirmed);
    on<ProjectBuildStarted>(_onBuildStarted);
    on<ProjectBuildStepTicked>(_onBuildStepTicked);
    on<ProjectBuildFinished>(_onBuildFinished);
    on<ProjectRepromptChipToggled>(_onRepromptChipToggled);
    on<ProjectRepromptChanged>(_onRepromptChanged);
    on<ProjectDocked>(_onDocked);
    on<ProjectBpmSynced>(_onBpmSynced);
    on<ProjectChatVersionCountSynced>(_onChatVersionCountSynced);
    on<ProjectReset>(_onReset);
  }

  final ProjectRepository _repository;
  final List<Timer> _buildTimers = [];
  Timer? _lyricsTimer;

  void _cancelBuildTimers() {
    for (final timer in _buildTimers) {
      timer.cancel();
    }
    _buildTimers.clear();
  }

  void _onSelected(ProjectSelected event, Emitter<ProjectState> emit) {
    emit(state.copyWith(projectId: event.projectId, journeyOpen: false));
  }

  void _onNewStarted(ProjectNewStarted event, Emitter<ProjectState> emit) {
    emit(
      state.copyWith(
        projectId: 'p1',
        clearDockedRoute: true,
        uploadOpen: false,
      ),
    );
  }

  void _onTitleChanged(ProjectTitleChanged event, Emitter<ProjectState> emit) {
    emit(state.copyWith(title: event.title));
  }

  void _onStageUpdated(ProjectStageUpdated event, Emitter<ProjectState> emit) {
    emit(state.copyWith(stage: math.max(state.stage, event.stage)));
  }

  void _onJourneyToggled(
    ProjectJourneyToggled event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(journeyOpen: !state.journeyOpen));
  }

  void _onUploadToggled(
    ProjectUploadToggled event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(uploadOpen: !state.uploadOpen));
  }

  void _onLyricThemeChanged(
    ProjectLyricThemeChanged event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(lyricTheme: event.theme));
  }

  void _onMoodSelected(ProjectMoodSelected event, Emitter<ProjectState> emit) {
    emit(state.copyWith(mood: event.mood));
  }

  void _onLyricsEdited(ProjectLyricsEdited event, Emitter<ProjectState> emit) {
    emit(state.copyWith(lyrics: event.lyrics));
  }

  Future<void> _onLyricsGenerated(
    ProjectLyricsGenerated event,
    Emitter<ProjectState> emit,
  ) async {
    _lyricsTimer?.cancel();
    emit(state.copyWith(lyricsBusy: true));
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (isClosed) return;
    final draft = _repository.generateLyrics(state.lyricTheme, state.mood);
    emit(state.copyWith(lyricsBusy: false, lyrics: draft));
  }

  void _onLyricsPanelToggled(
    ProjectLyricsPanelToggled event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(lyricsPanelOpen: !state.lyricsPanelOpen));
  }

  void _onScaleRootSelected(
    ProjectScaleRootSelected event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(root: event.root));
  }

  void _onScaleModeSelected(
    ProjectScaleModeSelected event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(mode: event.mode));
  }

  void _onDemoPromptChanged(
    ProjectDemoPromptChanged event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(demoPrompt: event.prompt));
  }

  void _onDemoChipToggled(
    ProjectDemoChipToggled event,
    Emitter<ProjectState> emit,
  ) {
    final chips = List<String>.from(state.demoChips);
    if (chips.contains(event.chip)) {
      chips.remove(event.chip);
    } else {
      chips.add(event.chip);
    }
    emit(state.copyWith(demoChips: chips));
  }

  void _onAiModelSelected(
    ProjectAiModelSelected event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(modelId: event.modelId));
  }

  void _onAiModelConfirmed(
    ProjectAiModelConfirmed event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(modelChosen: true));
  }

  void _onBuildStarted(ProjectBuildStarted event, Emitter<ProjectState> emit) {
    _cancelBuildTimers();
    final nextDemoVersion = event.incrementDemoVersion
        ? state.demoVersion + 1
        : state.demoVersion;
    emit(
      state.copyWith(
        demoVersion: nextDemoVersion,
        modelChosen: true,
        buildStep: 0,
        buildCompleted: false,
        uploadOpen: false,
        reprompt: event.incrementDemoVersion ? '' : state.reprompt,
        clearRepromptChip: event.incrementDemoVersion,
      ),
    );

    const stepCount = 5;
    for (var i = 0; i < stepCount; i++) {
      _buildTimers.add(
        Timer(Duration(milliseconds: 1100 * (i + 1)), () {
          if (!isClosed) add(ProjectBuildStepTicked(i + 1));
        }),
      );
    }
    _buildTimers.add(
      Timer(const Duration(milliseconds: 1100 * stepCount + 700), () {
        if (!isClosed) add(const ProjectBuildFinished());
      }),
    );
  }

  void _onBuildStepTicked(
    ProjectBuildStepTicked event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(buildStep: event.step));
  }

  void _onBuildFinished(
    ProjectBuildFinished event,
    Emitter<ProjectState> emit,
  ) {
    final wasDockedOnBuild = state.dockedRoute == AppRoutes.buildDemo;
    emit(
      state.copyWith(
        stage: math.max(state.stage, 2),
        buildCompleted: true,
        dockedRoute: wasDockedOnBuild ? AppRoutes.playback : state.dockedRoute,
      ),
    );
  }

  void _onRepromptChipToggled(
    ProjectRepromptChipToggled event,
    Emitter<ProjectState> emit,
  ) {
    if (state.repromptChip == event.chip) {
      emit(state.copyWith(clearRepromptChip: true));
    } else {
      emit(state.copyWith(repromptChip: event.chip));
    }
  }

  void _onRepromptChanged(
    ProjectRepromptChanged event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(reprompt: event.text));
  }

  void _onDocked(ProjectDocked event, Emitter<ProjectState> emit) {
    if (event.route == null) {
      emit(state.copyWith(clearDockedRoute: true));
    } else {
      emit(state.copyWith(dockedRoute: event.route));
    }
  }

  void _onBpmSynced(ProjectBpmSynced event, Emitter<ProjectState> emit) {
    emit(state.copyWith(bpm: event.bpm));
  }

  void _onChatVersionCountSynced(
    ProjectChatVersionCountSynced event,
    Emitter<ProjectState> emit,
  ) {
    emit(state.copyWith(chatVersionCount: event.chatVersions));
  }

  void _onReset(ProjectReset event, Emitter<ProjectState> emit) {
    _cancelBuildTimers();
    _lyricsTimer?.cancel();
    emit(const ProjectState());
  }

  @override
  Future<void> close() {
    _cancelBuildTimers();
    _lyricsTimer?.cancel();
    return super.close();
  }
}
