import 'package:equatable/equatable.dart';

class AiModelOption extends Equatable {
  const new({
    required this.id,
    required this.name,
    required this.hint,
    required this.bestFor,
    this.isRecommended = false,
  });

  final String id;
  final String name;
  final String hint;
  final String bestFor;
  final bool isRecommended;

  @override
  List<Object?> get props => [id, name, hint, bestFor, isRecommended];
}
