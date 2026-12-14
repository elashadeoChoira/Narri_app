import 'dart:ui';

import 'package:equatable/equatable.dart';

class IntroSlideModel extends Equatable {
  const new({
    required this.index,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.bgColor,
    required this.eyebrowColor,
  });

  final int index;
  final String eyebrow;
  final String title;
  final String body;
  final Color bgColor;
  final Color eyebrowColor;

  @override
  List<Object?> get props => [
    index,
    eyebrow,
    title,
    body,
    bgColor,
    eyebrowColor,
  ];
}
