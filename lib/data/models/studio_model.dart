import 'package:equatable/equatable.dart';

class StudioModel extends Equatable {
  const new({
    required this.id,
    required this.name,
    required this.shortName,
    required this.address,
    required this.distance,
    required this.hourlyRate,
    required this.meta,
    required this.pinXFraction,
    required this.pinYFraction,
  });

  final String id;
  final String name;
  final String shortName;
  final String address;
  final String distance;
  final int hourlyRate;
  final String meta;
  final double pinXFraction;
  final double pinYFraction;

  int get threeHourFullTotal => hourlyRate * 3;

  int get discountedTotal => (hourlyRate * 3) ~/ 2;

  @override
  List<Object?> get props => [
    id,
    name,
    shortName,
    address,
    distance,
    hourlyRate,
    meta,
    pinXFraction,
    pinYFraction,
  ];
}
