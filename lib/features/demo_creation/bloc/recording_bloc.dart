import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:my_new_app/core/services/naari_navigation_service.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_event.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_state.dart';

class RecordingBloc extends Bloc<RecordingEvent, RecordingState> {
  new({this._feedbackService}) : super(const RecordingState()) {
    on<RecordingToggled>(_onToggled);
    on<RecordingSecondTicked>(_onSecondTicked);
    on<RecordingCompletedToScale>(_onCompletedToScale);
    on<RecordingRewound>(_onRewound);
    on<RecordingBpmChanged>(_onBpmChanged);
    on<RecordingTapTempoPressed>(_onTapTempoPressed);
    on<RecordingTapReset>(_onTapReset);
    on<RecordingMetronomeToggled>(_onMetronomeToggled);
    on<RecordingBeatTicked>(_onBeatTicked);
    on<RecordingClickToggled>(_onClickToggled);
    on<RecordingDroneToggled>(_onDroneToggled);
    on<RecordingDroneStopped>(_onDroneStopped);
    on<RecordingPlaybackToggled>(_onPlaybackToggled);
    on<RecordingPlaybackTicked>(_onPlaybackTicked);
    on<RecordingPlaybackStopped>(_onPlaybackStopped);
    on<RecordingAudioStoppedAll>(_onAudioStoppedAll);
    on<RecordingReset>(_onReset);
  }

  final NaariNavigationService? _feedbackService;
  Timer? _recTimer;
  Timer? _metroTimer;
  Timer? _scaleDelayTimer;
  Timer? _tapResetTimer;
  Timer? _playbackTimer;
  final List<int> _tapTimestampsMs = [];

  void _startMetroTimer(int bpm) {
    _metroTimer?.cancel();
    add(const RecordingBeatTicked());
    final intervalMs = (60000 / bpm).round();
    _metroTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (!isClosed) add(const RecordingBeatTicked());
    });
  }

  void _stopMetroTimer() {
    _metroTimer?.cancel();
    _metroTimer = null;
  }

  void _onToggled(RecordingToggled event, Emitter<RecordingState> emit) {
    if (state.recStatus == RecordingStatus.recording) {
      _recTimer?.cancel();
      _recTimer = null;
      emit(
        state.copyWith(recStatus: RecordingStatus.done, readyForScale: false),
      );
      _scaleDelayTimer?.cancel();
      _scaleDelayTimer = Timer(const Duration(milliseconds: 2200), () {
        if (!isClosed) add(const RecordingCompletedToScale());
      });
    } else {
      _scaleDelayTimer?.cancel();
      final shouldStartMetro = state.clickOn && !state.metroOn;
      emit(
        state.copyWith(
          recStatus: RecordingStatus.recording,
          recSec: 0,
          readyForScale: false,
          metroOn: shouldStartMetro || state.metroOn,
        ),
      );
      if (shouldStartMetro) {
        _startMetroTimer(state.bpm);
      }
      _recTimer?.cancel();
      _recTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!isClosed) add(const RecordingSecondTicked());
      });
    }
  }

  void _onSecondTicked(
    RecordingSecondTicked event,
    Emitter<RecordingState> emit,
  ) {
    if (state.recSec >= 240) {
      add(const RecordingToggled());
      return;
    }
    emit(state.copyWith(recSec: state.recSec + 1));
  }

  void _onCompletedToScale(
    RecordingCompletedToScale event,
    Emitter<RecordingState> emit,
  ) {
    _stopMetroTimer();
    emit(state.copyWith(metroOn: false, beat: -1, readyForScale: true));
  }

  void _onRewound(RecordingRewound event, Emitter<RecordingState> emit) {
    if (state.recStatus == RecordingStatus.recording) return;
    _scaleDelayTimer?.cancel();
    emit(
      state.copyWith(
        recStatus: RecordingStatus.idle,
        recSec: 0,
        readyForScale: false,
      ),
    );
  }

  void _onBpmChanged(RecordingBpmChanged event, Emitter<RecordingState> emit) {
    final bpm = event.bpm.clamp(40, 200);
    _tapTimestampsMs.clear();
    emit(state.copyWith(bpm: bpm, tapCount: 0));
    if (state.metroOn) {
      _startMetroTimer(bpm);
    }
  }

  void _onTapTempoPressed(
    RecordingTapTempoPressed event,
    Emitter<RecordingState> emit,
  ) {
    final now = DateTime.now().millisecondsSinceEpoch;
    _tapTimestampsMs.add(now);
    _tapTimestampsMs.removeWhere((t) => now - t >= 4000);
    while (_tapTimestampsMs.length > 6) {
      _tapTimestampsMs.removeAt(0);
    }

    var nextBpm = state.bpm;
    if (_tapTimestampsMs.length >= 3) {
      final interval =
          (_tapTimestampsMs.last - _tapTimestampsMs.first) /
          (_tapTimestampsMs.length - 1);
      if (interval > 0) {
        nextBpm = (60000 / interval).round().clamp(40, 200);
      }
    }

    _feedbackService?.playClickFeedback(accent: true);
    emit(state.copyWith(bpm: nextBpm, tapCount: _tapTimestampsMs.length));
    if (state.metroOn && nextBpm != state.bpm) {
      _startMetroTimer(nextBpm);
    }

    _tapResetTimer?.cancel();
    _tapResetTimer = Timer(const Duration(milliseconds: 2500), () {
      if (!isClosed) add(const RecordingTapReset());
    });
  }

  void _onTapReset(RecordingTapReset event, Emitter<RecordingState> emit) {
    _tapTimestampsMs.clear();
    emit(state.copyWith(tapCount: 0));
  }

  void _onMetronomeToggled(
    RecordingMetronomeToggled event,
    Emitter<RecordingState> emit,
  ) {
    if (state.metroOn) {
      _stopMetroTimer();
      emit(state.copyWith(metroOn: false, beat: -1));
    } else {
      emit(state.copyWith(metroOn: true));
      _startMetroTimer(state.bpm);
    }
  }

  void _onBeatTicked(RecordingBeatTicked event, Emitter<RecordingState> emit) {
    final nextBeat = (state.beat + 1) % 4;
    if (state.clickOn) {
      _feedbackService?.playClickFeedback(accent: nextBeat == 0);
    }
    emit(state.copyWith(beat: nextBeat));
  }

  void _onClickToggled(
    RecordingClickToggled event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(clickOn: !state.clickOn));
  }

  void _onDroneToggled(
    RecordingDroneToggled event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(droneOn: !state.droneOn));
  }

  void _onDroneStopped(
    RecordingDroneStopped event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(droneOn: false));
  }

  void _onPlaybackToggled(
    RecordingPlaybackToggled event,
    Emitter<RecordingState> emit,
  ) {
    if (state.playbackPlaying) {
      _playbackTimer?.cancel();
      _playbackTimer = null;
      emit(state.copyWith(playbackPlaying: false));
    } else {
      emit(state.copyWith(playbackPlaying: true));
      _playbackTimer?.cancel();
      _playbackTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!isClosed) add(const RecordingPlaybackTicked());
      });
    }
  }

  void _onPlaybackTicked(
    RecordingPlaybackTicked event,
    Emitter<RecordingState> emit,
  ) {
    if (state.playbackSec >= 168) {
      _playbackTimer?.cancel();
      _playbackTimer = null;
      emit(state.copyWith(playbackPlaying: false, playbackSec: 0));
    } else {
      emit(state.copyWith(playbackSec: state.playbackSec + 1));
    }
  }

  void _onPlaybackStopped(
    RecordingPlaybackStopped event,
    Emitter<RecordingState> emit,
  ) {
    _playbackTimer?.cancel();
    _playbackTimer = null;
    emit(state.copyWith(playbackPlaying: false));
  }

  void _onAudioStoppedAll(
    RecordingAudioStoppedAll event,
    Emitter<RecordingState> emit,
  ) {
    _stopMetroTimer();
    _playbackTimer?.cancel();
    _playbackTimer = null;
    emit(
      state.copyWith(
        metroOn: false,
        beat: -1,
        droneOn: false,
        playbackPlaying: false,
        readyForScale: false,
      ),
    );
  }

  void _onReset(RecordingReset event, Emitter<RecordingState> emit) {
    _recTimer?.cancel();
    _stopMetroTimer();
    _scaleDelayTimer?.cancel();
    _tapResetTimer?.cancel();
    _playbackTimer?.cancel();
    _tapTimestampsMs.clear();
    emit(const RecordingState());
  }

  @override
  Future<void> close() {
    _recTimer?.cancel();
    _stopMetroTimer();
    _scaleDelayTimer?.cancel();
    _tapResetTimer?.cancel();
    _playbackTimer?.cancel();
    return super.close();
  }
}
