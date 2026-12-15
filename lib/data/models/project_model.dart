import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_model.freezed.dart';

@freezed
abstract class ProjectModel with _$ProjectModel {
  const factory({
    required String id,
    required String title,
    required String meta,
    required int stage,
    required Color artBg,
    required int versions,
    @Default(false) bool isActiveProject,
  }) = _ProjectModel;
}
