import 'dart:ui';

import 'package:equatable/equatable.dart';

class ProducerModel extends Equatable {
  const new({
    required this.id,
    required this.km,
    required this.region,
    required this.name,
    required this.initials,
    required this.city,
    required this.avatarBg,
    required this.matchLabel,
    required this.credits,
    required this.langs,
  });

  final String id;
  final int km;
  final String region;
  final String name;
  final String initials;
  final String city;
  final Color avatarBg;
  final String matchLabel;
  final String credits;
  final List<String> langs;

  @override
  List<Object?> get props => [
    id,
    km,
    region,
    name,
    initials,
    city,
    avatarBg,
    matchLabel,
    credits,
    langs,
  ];
}
