import 'package:equatable/equatable.dart';

sealed class PlayerEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class PlayerTogglePlayPressed extends PlayerEvent {
  const new({this.durationSec = 151});
  final int durationSec;

  @override
  List<Object?> get props => [durationSec];
}

final class PlayerTrackPicked extends PlayerEvent {
  const new({required this.trackKey, required this.durationSec});

  final String trackKey;
  final int durationSec;

  @override
  List<Object?> get props => [trackKey, durationSec];
}

final class PlayerSecondTicked extends PlayerEvent {
  const new(this.durationSec);
  final int durationSec;

  @override
  List<Object?> get props => [durationSec];
}

final class PlayerStopped extends PlayerEvent {
  const new();
}

final class PlayerReset extends PlayerEvent {
  const new();
}
