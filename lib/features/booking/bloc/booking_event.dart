import 'package:equatable/equatable.dart';

sealed class BookingEvent extends Equatable {
  const new();

  @override
  List<Object?> get props => [];
}

final class BookingStudioSelected extends BookingEvent {
  const new(this.studioId);
  final String studioId;

  @override
  List<Object?> get props => [studioId];
}

final class BookingDaySelected extends BookingEvent {
  const new(this.dayLabel);
  final String dayLabel;

  @override
  List<Object?> get props => [dayLabel];
}

final class BookingSlotSelected extends BookingEvent {
  const new(this.slot);
  final String slot;

  @override
  List<Object?> get props => [slot];
}

final class BookingPayMethodSelected extends BookingEvent {
  const new(this.method);
  final String method;

  @override
  List<Object?> get props => [method];
}

final class BookingPaymentStarted extends BookingEvent {
  const new();
}

final class BookingAgreeArToggled extends BookingEvent {
  const new();
}

final class BookingSubmittedToAr extends BookingEvent {
  const new();
}

final class BookingShortlistSimulated extends BookingEvent {
  const new();
}

final class BookingNotificationDismissed extends BookingEvent {
  const new();
}

final class BookingReset extends BookingEvent {
  const new();
}
