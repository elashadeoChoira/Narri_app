import 'dart:ui';

import 'package:equatable/equatable.dart';

class ProjectModel extends Equatable {
  const new({
    required this.id,
    required this.title,
    required this.meta,
    required this.stage,
    required this.artBg,
    required this.versions,
    this.isActiveProject = false,
  });

  final String id;
  final String title;
  final String meta;
  final int stage;
  final Color artBg;
  final int versions;
  final bool isActiveProject;

  @override
  List<Object?> get props => [
    id,
    title,
    meta,
    stage,
    artBg,
    versions,
    isActiveProject,
  ];
}
