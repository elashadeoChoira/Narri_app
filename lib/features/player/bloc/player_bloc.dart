import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:my_new_app/features/player/bloc/player_event.dart';
import 'package:my_new_app/features/player/bloc/player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  new() : super(const PlayerState()) {
    on<PlayerTogglePlayPressed>(_onTogglePlayPressed);
    on<PlayerTrackPicked>(_onTrackPicked);
    on<PlayerSecondTicked>(_onSecondTicked);
    on<PlayerStopped>(_onStopped);
    on<PlayerReset>(_onReset);
  }

  Timer? _timer;

  void _startTimer(int durationSec) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) add(PlayerSecondTicked(durationSec));
    });
  }

  void _onTogglePlayPressed(
    PlayerTogglePlayPressed event,
    Emitter<PlayerState> emit,
  ) {
    if (state.playing) {
      _timer?.cancel();
      _timer = null;
      emit(state.copyWith(playing: false));
    } else {
      emit(state.copyWith(playing: true, durationSec: event.durationSec));
      _startTimer(event.durationSec);
    }
  }

  void _onTrackPicked(PlayerTrackPicked event, Emitter<PlayerState> emit) {
    emit(
      state.copyWith(
        trackKey: event.trackKey,
        positionSec: 0,
        durationSec: event.durationSec,
        playing: true,
      ),
    );
    _startTimer(event.durationSec);
  }

  void _onSecondTicked(PlayerSecondTicked event, Emitter<PlayerState> emit) {
    if (state.positionSec >= event.durationSec) {
      _timer?.cancel();
      _timer = null;
      emit(state.copyWith(playing: false, positionSec: 0));
    } else {
      emit(state.copyWith(positionSec: state.positionSec + 1));
    }
  }

  void _onStopped(PlayerStopped event, Emitter<PlayerState> emit) {
    _timer?.cancel();
    _timer = null;
    emit(state.copyWith(playing: false));
  }

  void _onReset(PlayerReset event, Emitter<PlayerState> emit) {
    _timer?.cancel();
    _timer = null;
    emit(const PlayerState());
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
