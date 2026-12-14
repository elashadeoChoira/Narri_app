import 'dart:math' as math;

import 'package:equatable/equatable.dart';

enum RecordingStatus { idle, recording, done }

class RecordingState extends Equatable {
  const new({
    this.recStatus = RecordingStatus.idle,
    this.recSec = 0,
    this.bpm = 90,
    this.metroOn = false,
    this.beat = -1,
    this.clickOn = false,
    this.tapCount = 0,
    this.droneOn = false,
    this.readyForScale = false,
    this.playbackPlaying = false,
    this.playbackSec = 0,
  });

  final RecordingStatus recStatus;
  final int recSec;
  final int bpm;
  final bool metroOn;
  final int beat;
  final bool clickOn;
  final int tapCount;
  final bool droneOn;
  final bool readyForScale;
  final bool playbackPlaying;
  final int playbackSec;

  int get windowBars {
    final barSec = 240 / bpm;
    final elapsed = (recSec / barSec).ceil();
    return math.max(8, ((elapsed + 1) / 8).ceil() * 8);
  }

  List<int> get rulerBars {
    final step = windowBars ~/ 8;
    return List<int>.generate(8, (i) => i * step + 1);
  }

  double get regionFraction {
    if (recStatus == RecordingStatus.idle) return 0;
    final totalWindowSec = windowBars * 240 / bpm;
    return (recSec / totalWindowSec).clamp(0.0, 1.0);
  }

  String get barBeatLabel {
    if (recStatus == RecordingStatus.idle && !metroOn) return '1.1';
    final bar = (recSec / (240 / bpm)).floor() + 1;
    final currentBeat = metroOn ? math.max(0, beat) + 1 : 1;
    return '$bar.$currentBeat';
  }

  int teleprompterIndex(int lineCount) {
    if (lineCount <= 0) return 0;
    if (recStatus != RecordingStatus.recording) return 0;
    return math.min(lineCount - 1, recSec ~/ 5);
  }

  RecordingState copyWith({
    RecordingStatus? recStatus,
    int? recSec,
    int? bpm,
    bool? metroOn,
    int? beat,
    bool? clickOn,
    int? tapCount,
    bool? droneOn,
    bool? readyForScale,
    bool? playbackPlaying,
    int? playbackSec,
  }) {
    return RecordingState(
      recStatus: recStatus ?? this.recStatus,
      recSec: recSec ?? this.recSec,
      bpm: bpm ?? this.bpm,
      metroOn: metroOn ?? this.metroOn,
      beat: beat ?? this.beat,
      clickOn: clickOn ?? this.clickOn,
      tapCount: tapCount ?? this.tapCount,
      droneOn: droneOn ?? this.droneOn,
      readyForScale: readyForScale ?? this.readyForScale,
      playbackPlaying: playbackPlaying ?? this.playbackPlaying,
      playbackSec: playbackSec ?? this.playbackSec,
    );
  }

  @override
  List<Object?> get props => [
    recStatus,
    recSec,
    bpm,
    metroOn,
    beat,
    clickOn,
    tapCount,
    droneOn,
    readyForScale,
    playbackPlaying,
    playbackSec,
  ];
}
