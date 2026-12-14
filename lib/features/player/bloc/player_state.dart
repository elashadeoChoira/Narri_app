import 'package:equatable/equatable.dart';

class PlayerState extends Equatable {
  const new({
    this.trackKey = 'p2-v3',
    this.playing = false,
    this.positionSec = 0,
    this.durationSec = 151,
  });

  final String trackKey;
  final bool playing;
  final int positionSec;
  final int durationSec;

  double get progress =>
      durationSec <= 0 ? 0 : (positionSec / durationSec).clamp(0.0, 1.0);

  PlayerState copyWith({
    String? trackKey,
    bool? playing,
    int? positionSec,
    int? durationSec,
  }) {
    return PlayerState(
      trackKey: trackKey ?? this.trackKey,
      playing: playing ?? this.playing,
      positionSec: positionSec ?? this.positionSec,
      durationSec: durationSec ?? this.durationSec,
    );
  }

  @override
  List<Object?> get props => [trackKey, playing, positionSec, durationSec];
}
