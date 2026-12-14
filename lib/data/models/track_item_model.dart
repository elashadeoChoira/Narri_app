import 'dart:ui';

import 'package:equatable/equatable.dart';

class TrackItemModel extends Equatable {
  const new({
    required this.keyId,
    required this.title,
    required this.subtitle,
    required this.artBg,
    required this.durationSec,
  });

  final String keyId;
  final String title;
  final String subtitle;
  final Color artBg;
  final int durationSec;

  @override
  List<Object?> get props => [keyId, title, subtitle, artBg, durationSec];
}
