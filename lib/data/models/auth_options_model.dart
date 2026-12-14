import 'package:equatable/equatable.dart';

class LanguageOptionModel extends Equatable {
  const new({
    required this.name,
    required this.nativeLabel,
    required this.statusLabel,
    required this.isDisabled,
  });

  final String name;
  final String nativeLabel;
  final String statusLabel;
  final bool isDisabled;

  @override
  List<Object?> get props => [name, nativeLabel, statusLabel, isDisabled];
}

class ExperienceLevelModel extends Equatable {
  const new({required this.label, required this.subtitle});

  final String label;
  final String subtitle;

  @override
  List<Object?> get props => [label, subtitle];
}
