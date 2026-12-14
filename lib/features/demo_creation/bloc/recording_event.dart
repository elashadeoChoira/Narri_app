import 'package:equatable/equatable.dart';

sealed class RecordingEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class RecordingToggled extends RecordingEvent {
  const new();
}

final class RecordingSecondTicked extends RecordingEvent {
  const new();
}

final class RecordingCompletedToScale extends RecordingEvent {
  const new();
}

final class RecordingRewound extends RecordingEvent {
  const new();
}

final class RecordingBpmChanged extends RecordingEvent {
  const new(this.bpm);
  final int bpm;

  @override
  List<Object?> get props => [bpm];
}

final class RecordingTapTempoPressed extends RecordingEvent {
  const new();
}

final class RecordingTapReset extends RecordingEvent {
  const new();
}

final class RecordingMetronomeToggled extends RecordingEvent {
  const new();
}

final class RecordingBeatTicked extends RecordingEvent {
  const new();
}

final class RecordingClickToggled extends RecordingEvent {
  const new();
}

final class RecordingDroneToggled extends RecordingEvent {
  const new();
}

final class RecordingDroneStopped extends RecordingEvent {
  const new();
}

final class RecordingPlaybackToggled extends RecordingEvent {
  const new();
}

final class RecordingPlaybackTicked extends RecordingEvent {
  const new();
}

final class RecordingPlaybackStopped extends RecordingEvent {
  const new();
}

final class RecordingAudioStoppedAll extends RecordingEvent {
  const new();
}

final class RecordingReset extends RecordingEvent {
  const new();
}
