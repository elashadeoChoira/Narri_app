import 'package:equatable/equatable.dart';

class StageInfoModel extends Equatable {
  const new({
    required this.stepNumber,
    required this.label,
    required this.subtitle,
    required this.route,
  });

  final int stepNumber;
  final String label;
  final String subtitle;
  final String route;

  @override
  List<Object?> get props => [stepNumber, label, subtitle, route];
}
