import 'package:equatable/equatable.dart';
import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/studio_model.dart';

class BookingState extends Equatable {
  const new({
    this.studioId,
    this.day,
    this.slot,
    this.payMethod,
    this.paying = false,
    this.booked = false,
    this.upiRef = '',
    this.agreeAr = false,
    this.submitted = false,
    this.submittedDate,
    this.shortlisted = false,
    this.showShortlistNotif = false,
  });

  final String? studioId;
  final String? day;
  final String? slot;
  final String? payMethod;
  final bool paying;
  final bool booked;
  final String upiRef;
  final bool agreeAr;
  final bool submitted;
  final DateTime? submittedDate;
  final bool shortlisted;
  final bool showShortlistNotif;

  StudioModel get selectedStudio => NaariSeedData.studios.firstWhere(
    (s) => s.id == studioId,
    orElse: () => NaariSeedData.studios.first,
  );

  bool get canPay =>
      day != null && slot != null && payMethod != null && !paying;

  String get slotRangeLabel {
    if (slot == null) return '—';
    final startHour = int.tryParse(slot!.split(':').first) ?? 10;
    final endHour = startHour + 3;
    return '$slot – ${endHour.toString().padLeft(2, '0')}:00';
  }

  BookingState copyWith({
    String? studioId,
    bool clearStudioId = false,
    String? day,
    bool clearDay = false,
    String? slot,
    bool clearSlot = false,
    String? payMethod,
    bool clearPayMethod = false,
    bool? paying,
    bool? booked,
    String? upiRef,
    bool? agreeAr,
    bool? submitted,
    DateTime? submittedDate,
    bool? shortlisted,
    bool? showShortlistNotif,
  }) {
    return BookingState(
      studioId: clearStudioId ? null : (studioId ?? this.studioId),
      day: clearDay ? null : (day ?? this.day),
      slot: clearSlot ? null : (slot ?? this.slot),
      payMethod: clearPayMethod ? null : (payMethod ?? this.payMethod),
      paying: paying ?? this.paying,
      booked: booked ?? this.booked,
      upiRef: upiRef ?? this.upiRef,
      agreeAr: agreeAr ?? this.agreeAr,
      submitted: submitted ?? this.submitted,
      submittedDate: submittedDate ?? this.submittedDate,
      shortlisted: shortlisted ?? this.shortlisted,
      showShortlistNotif: showShortlistNotif ?? this.showShortlistNotif,
    );
  }

  @override
  List<Object?> get props => [
    studioId,
    day,
    slot,
    payMethod,
    paying,
    booked,
    upiRef,
    agreeAr,
    submitted,
    submittedDate,
    shortlisted,
    showShortlistNotif,
  ];
}
