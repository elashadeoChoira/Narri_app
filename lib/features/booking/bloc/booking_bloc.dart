import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:my_new_app/features/booking/bloc/booking_event.dart';
import 'package:my_new_app/features/booking/bloc/booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  new() : super(const BookingState()) {
    on<BookingStudioSelected>(_onStudioSelected);
    on<BookingDaySelected>(_onDaySelected);
    on<BookingSlotSelected>(_onSlotSelected);
    on<BookingPayMethodSelected>(_onPayMethodSelected);
    on<BookingPaymentStarted>(_onPaymentStarted);
    on<BookingAgreeArToggled>(_onAgreeArToggled);
    on<BookingSubmittedToAr>(_onSubmittedToAr);
    on<BookingShortlistSimulated>(_onShortlistSimulated);
    on<BookingNotificationDismissed>(_onNotificationDismissed);
    on<BookingReset>(_onReset);
  }

  Timer? _notifTimer;

  void _onStudioSelected(
    BookingStudioSelected event,
    Emitter<BookingState> emit,
  ) {
    emit(state.copyWith(studioId: event.studioId));
  }

  void _onDaySelected(BookingDaySelected event, Emitter<BookingState> emit) {
    emit(state.copyWith(day: event.dayLabel));
  }

  void _onSlotSelected(BookingSlotSelected event, Emitter<BookingState> emit) {
    emit(state.copyWith(slot: event.slot));
  }

  void _onPayMethodSelected(
    BookingPayMethodSelected event,
    Emitter<BookingState> emit,
  ) {
    emit(state.copyWith(payMethod: event.method));
  }

  Future<void> _onPaymentStarted(
    BookingPaymentStarted event,
    Emitter<BookingState> emit,
  ) async {
    if (state.paying || !state.canPay) return;
    emit(state.copyWith(paying: true));
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (isClosed) return;
    final refNum = 100000000 + Random().nextInt(899999999);
    emit(state.copyWith(paying: false, booked: true, upiRef: 'UPI/4$refNum'));
  }

  void _onAgreeArToggled(
    BookingAgreeArToggled event,
    Emitter<BookingState> emit,
  ) {
    emit(state.copyWith(agreeAr: !state.agreeAr));
  }

  void _onSubmittedToAr(
    BookingSubmittedToAr event,
    Emitter<BookingState> emit,
  ) {
    if (!state.agreeAr) return;
    emit(state.copyWith(submitted: true, submittedDate: DateTime.now()));
  }

  void _onShortlistSimulated(
    BookingShortlistSimulated event,
    Emitter<BookingState> emit,
  ) {
    _notifTimer?.cancel();
    emit(
      state.copyWith(
        studioId: state.studioId ?? 'a',
        submitted: true,
        submittedDate: state.submittedDate ?? DateTime.now(),
        shortlisted: true,
        showShortlistNotif: true,
      ),
    );
    _notifTimer = Timer(const Duration(seconds: 6), () {
      if (!isClosed) add(const BookingNotificationDismissed());
    });
  }

  void _onNotificationDismissed(
    BookingNotificationDismissed event,
    Emitter<BookingState> emit,
  ) {
    emit(state.copyWith(showShortlistNotif: false));
  }

  void _onReset(BookingReset event, Emitter<BookingState> emit) {
    _notifTimer?.cancel();
    emit(const BookingState());
  }

  @override
  Future<void> close() {
    _notifTimer?.cancel();
    return super.close();
  }
}
