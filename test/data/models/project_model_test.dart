import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:my_new_app/data/models/project_model.dart';

void main() {
  const project = ProjectModel(
    id: 'p1',
    title: 'Raat Rani',
    meta: 'D minor · 90 BPM',
    stage: 1,
    artBg: Color(0xFFB8112B),
    versions: 1,
  );

  test('supports value equality and generated defaults', () {
    expect(
      project,
      const ProjectModel(
        id: 'p1',
        title: 'Raat Rani',
        meta: 'D minor · 90 BPM',
        stage: 1,
        artBg: Color(0xFFB8112B),
        versions: 1,
      ),
    );
    expect(project.isActiveProject, isFalse);
  });

  test('copyWith creates an updated immutable value', () {
    final renamed = project.copyWith(title: 'Naya Safar');

    expect(renamed.title, 'Naya Safar');
    expect(project.title, 'Raat Rani');
  });
}
