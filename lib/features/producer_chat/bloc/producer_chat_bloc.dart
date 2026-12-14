import 'dart:async';
import 'dart:math' as math;

import 'package:bloc/bloc.dart';
import 'package:my_new_app/core/utils/date_time_formatter.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/chat_message_model.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_event.dart';
import 'package:my_new_app/features/producer_chat/bloc/producer_chat_state.dart';

class ProducerChatBloc extends Bloc<ProducerChatEvent, ProducerChatState> {
  new() : super(const ProducerChatState()) {
    on<ProducerSortChanged>(_onSortChanged);
    on<ProducerDemoSent>(_onDemoSent);
    on<ProducerScriptStepTriggered>(_onScriptStepTriggered);
    on<ProducerTypingShown>(_onTypingShown);
    on<ProducerSuggestionPicked>(_onSuggestionPicked);
    on<ProducerCustomFeedbackToggled>(_onCustomFeedbackToggled);
    on<ProducerCustomTextChanged>(_onCustomTextChanged);
    on<ProducerFeedbackSubmitted>(_onFeedbackSubmitted);
    on<ProducerVersionApproved>(_onVersionApproved);
    on<ProducerPostStudioStarted>(_onPostStudioStarted);
    on<ProducerDraftChanged>(_onDraftChanged);
    on<ProducerDraftSent>(_onDraftSent);
    on<ProducerVoicePlayToggled>(_onVoicePlayToggled);
    on<ProducerVersionFinalized>(_onVersionFinalized);
    on<ProducerChatEnsuredForJump>(_onEnsuredForJump);
    on<ProducerChatReset>(_onReset);
  }

  final List<Timer> _scriptTimers = [];
  int _msgSeq = 0;

  void _cancelTimers() {
    for (final t in _scriptTimers) {
      t.cancel();
    }
    _scriptTimers.clear();
  }

  String _nextId() {
    _msgSeq += 1;
    return 'msg_$_msgSeq';
  }

  void _scheduleScript(
    List<ScriptStep> script, {
    required String singerFirstName,
    required String scaleName,
  }) {
    var elapsedMs = 0;
    for (final step in script) {
      elapsedMs += step.delayMs;
      final typingAt = math.max(100, elapsedMs - 1000);
      if (step.sender != ChatSender.singer) {
        _scriptTimers.add(
          Timer(Duration(milliseconds: typingAt), () {
            if (!isClosed) add(ProducerTypingShown(step.sender));
          }),
        );
      }
      _scriptTimers.add(
        Timer(Duration(milliseconds: elapsedMs), () {
          if (!isClosed) {
            add(
              ProducerScriptStepTriggered(
                step: step,
                singerFirstName: singerFirstName,
                scaleName: scaleName,
              ),
            );
          }
        }),
      );
    }
  }

  void _onSortChanged(
    ProducerSortChanged event,
    Emitter<ProducerChatState> emit,
  ) {
    emit(state.copyWith(sortMode: event.sortMode));
  }

  void _onDemoSent(ProducerDemoSent event, Emitter<ProducerChatState> emit) {
    _cancelTimers();
    final demoMsg = ChatMessageModel(
      id: _nextId(),
      sender: ChatSender.singer,
      type: ChatMessageType.demo,
      dayOffset: 0,
      timeLabel: DateTimeFormatter.formatChatTimestamp(0),
    );
    emit(
      state.copyWith(
        producerId: event.producerId,
        messages: [demoMsg],
        chatDay: 0,
        typing: false,
        studioPrompt: false,
        feedbackPrompt: false,
        feedbackKind: FeedbackKind.arrangement,
        revRound: 1,
        mixRound: 1,
        masterRound: 1,
        clearSuggestion: true,
        customOpen: false,
        customText: '',
        clearFinalVersion: true,
        latestStage: math.max(state.latestStage, 3),
      ),
    );
    _scheduleScript(
      NaariSeedData.initialChatScript,
      singerFirstName: event.singerFirstName,
      scaleName: event.scaleName,
    );
  }

  void _onTypingShown(
    ProducerTypingShown event,
    Emitter<ProducerChatState> emit,
  ) {
    emit(state.copyWith(typing: true, typingSender: event.sender));
  }

  void _onScriptStepTriggered(
    ProducerScriptStepTriggered event,
    Emitter<ProducerChatState> emit,
  ) {
    final step = event.step;
    final day = step.dayOffset ?? state.chatDay;
    final resolvedText = step.text
        .replaceAll('{n}', event.singerFirstName)
        .replaceAll('{s}', event.scaleName);

    final msg = ChatMessageModel(
      id: _nextId(),
      sender: step.sender,
      type: step.type,
      dayOffset: day,
      timeLabel: DateTimeFormatter.formatChatTimestamp(day),
      text: resolvedText,
      duration: step.duration,
      versionLabel: step.versionLabel,
      versionNote: step.versionNote,
      isMastered: step.isMastered,
    );

    emit(
      state.copyWith(
        typing: false,
        messages: [...state.messages, msg],
        chatDay: math.max(state.chatDay, day),
        studioPrompt: step.unlocksStudio || state.studioPrompt,
        feedbackPrompt: step.feedbackKind != null || state.feedbackPrompt,
        feedbackKind: step.feedbackKind ?? state.feedbackKind,
        latestStage: step.unlocksStudio
            ? math.max(state.latestStage, 4)
            : (step.advanceStage != null
                  ? math.max(state.latestStage, step.advanceStage!)
                  : state.latestStage),
      ),
    );
  }

  void _onSuggestionPicked(
    ProducerSuggestionPicked event,
    Emitter<ProducerChatState> emit,
  ) {
    if (state.suggestion == event.suggestion) {
      emit(state.copyWith(clearSuggestion: true));
    } else {
      emit(
        state.copyWith(
          suggestion: event.suggestion,
          customOpen: false,
          customText: '',
        ),
      );
    }
  }

  void _onCustomFeedbackToggled(
    ProducerCustomFeedbackToggled event,
    Emitter<ProducerChatState> emit,
  ) {
    final nextOpen = !state.customOpen;
    emit(state.copyWith(customOpen: nextOpen, clearSuggestion: nextOpen));
  }

  void _onCustomTextChanged(
    ProducerCustomTextChanged event,
    Emitter<ProducerChatState> emit,
  ) {
    emit(state.copyWith(customText: event.text));
  }

  void _onFeedbackSubmitted(
    ProducerFeedbackSubmitted event,
    Emitter<ProducerChatState> emit,
  ) {
    final custom = state.customText.trim();
    final chosen = custom.isNotEmpty ? custom : state.suggestion;
    if (chosen == null || chosen.isEmpty) return;

    final text = custom.isNotEmpty ? custom : '$chosen, please.';
    final kind = state.feedbackKind;
    final baseDay = (state.chatDay == 0 ? 5 : state.chatDay) + 1;

    final herMessage = ChatMessageModel(
      id: _nextId(),
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      dayOffset: state.chatDay,
      timeLabel: DateTimeFormatter.formatChatTimestamp(state.chatDay),
      text: text,
    );

    switch (kind) {
      case FeedbackKind.mix:
        final round = state.mixRound + 1;
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            mixRound: round,
            messages: [...state.messages, herMessage],
          ),
        );
        _scheduleScript(
          NaariSeedData.mixRevisionScript(round, baseDay),
          singerFirstName: event.singerFirstName,
          scaleName: event.scaleName,
        );
      case FeedbackKind.master:
        final round = state.masterRound + 1;
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            masterRound: round,
            messages: [...state.messages, herMessage],
          ),
        );
        _scheduleScript(
          NaariSeedData.masterRevisionScript(round, baseDay),
          singerFirstName: event.singerFirstName,
          scaleName: event.scaleName,
        );
      case FeedbackKind.arrangement:
        final round = state.revRound + 1;
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            revRound: round,
            messages: [...state.messages, herMessage],
          ),
        );
        _scheduleScript(
          NaariSeedData.revisionScript(round, baseDay),
          singerFirstName: event.singerFirstName,
          scaleName: event.scaleName,
        );
    }
  }

  void _onVersionApproved(
    ProducerVersionApproved event,
    Emitter<ProducerChatState> emit,
  ) {
    final kind = state.feedbackKind;
    final baseDay = (state.chatDay == 0 ? 5 : state.chatDay) + 1;

    switch (kind) {
      case FeedbackKind.mix:
        final msg = ChatMessageModel(
          id: _nextId(),
          sender: ChatSender.singer,
          type: ChatMessageType.text,
          dayOffset: state.chatDay,
          timeLabel: DateTimeFormatter.formatChatTimestamp(state.chatDay),
          text: 'The mix is right. Please master it.',
        );
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            messages: [...state.messages, msg],
          ),
        );
        _scheduleScript(
          NaariSeedData.masterScript(baseDay),
          singerFirstName: event.singerFirstName,
          scaleName: event.scaleName,
        );
      case FeedbackKind.master:
        final label = state.masterRound > 1
            ? 'master v${state.masterRound}'
            : 'master v1';
        final msg = ChatMessageModel(
          id: _nextId(),
          sender: ChatSender.singer,
          type: ChatMessageType.text,
          dayOffset: state.chatDay,
          timeLabel: DateTimeFormatter.formatChatTimestamp(state.chatDay),
          text: 'Approved. Send it to A&R.',
        );
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            finalVersion: label,
            latestStage: math.max(state.latestStage, 5),
            messages: [...state.messages, msg],
          ),
        );
      case FeedbackKind.arrangement:
        final msg = ChatMessageModel(
          id: _nextId(),
          sender: ChatSender.singer,
          type: ChatMessageType.text,
          dayOffset: state.chatDay,
          timeLabel: DateTimeFormatter.formatChatTimestamp(state.chatDay),
          text: 'This is the one.',
        );
        emit(
          state.copyWith(
            feedbackPrompt: false,
            clearSuggestion: true,
            customOpen: false,
            customText: '',
            messages: [...state.messages, msg],
          ),
        );
        _scheduleScript(
          NaariSeedData.approveArrangementScript,
          singerFirstName: event.singerFirstName,
          scaleName: event.scaleName,
        );
    }
  }

  void _onPostStudioStarted(
    ProducerPostStudioStarted event,
    Emitter<ProducerChatState> emit,
  ) {
    _cancelTimers();
    final baseDay = (state.chatDay == 0 ? 7 : state.chatDay) + 1;
    emit(
      state.copyWith(
        studioPrompt: false,
        feedbackKind: FeedbackKind.mix,
        latestStage: math.max(state.latestStage, 5),
      ),
    );
    _scheduleScript(
      NaariSeedData.postStudioScript(baseDay),
      singerFirstName: event.singerFirstName,
      scaleName: event.scaleName,
    );
  }

  void _onDraftChanged(
    ProducerDraftChanged event,
    Emitter<ProducerChatState> emit,
  ) {
    emit(state.copyWith(draft: event.text));
  }

  void _onDraftSent(ProducerDraftSent event, Emitter<ProducerChatState> emit) {
    final text = state.draft.trim();
    if (text.isEmpty) return;
    final msg = ChatMessageModel(
      id: _nextId(),
      sender: ChatSender.singer,
      type: ChatMessageType.text,
      dayOffset: state.chatDay,
      timeLabel: DateTimeFormatter.formatChatTimestamp(state.chatDay),
      text: text,
    );
    emit(state.copyWith(draft: '', messages: [...state.messages, msg]));
  }

  void _onVoicePlayToggled(
    ProducerVoicePlayToggled event,
    Emitter<ProducerChatState> emit,
  ) {
    if (state.voicePlayingKey == event.keyId) {
      emit(state.copyWith(clearVoicePlayingKey: true));
    } else {
      emit(state.copyWith(voicePlayingKey: event.keyId));
    }
  }

  void _onVersionFinalized(
    ProducerVersionFinalized event,
    Emitter<ProducerChatState> emit,
  ) {
    emit(
      state.copyWith(
        finalVersion: event.versionLabel,
        latestStage: math.max(state.latestStage, 5),
      ),
    );
  }

  void _onEnsuredForJump(
    ProducerChatEnsuredForJump event,
    Emitter<ProducerChatState> emit,
  ) {
    if (state.producerId != null) return;
    emit(
      state.copyWith(
        producerId: NaariSeedData.producers.first.id,
        latestStage: math.max(state.latestStage, 3),
        messages: [
          ChatMessageModel(
            id: _nextId(),
            sender: ChatSender.singer,
            type: ChatMessageType.demo,
            dayOffset: 0,
            timeLabel: '9:41 AM',
          ),
        ],
      ),
    );
  }

  void _onReset(ProducerChatReset event, Emitter<ProducerChatState> emit) {
    _cancelTimers();
    emit(const ProducerChatState());
  }

  @override
  Future<void> close() {
    _cancelTimers();
    return super.close();
  }
}
