import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/demo_creation/view/lyrics_page.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';
import 'package:my_new_app/features/projects/bloc/project_event.dart';

void main() {
  testWidgets('generated lyrics header does not overflow at large text sizes', (
    tester,
  ) async {
    const lyrics = '''
Verse 1
Morning comes in slow and gold.

Chorus
Let it out, let it rise.''';

    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final projectBloc = ProjectBloc(repository: const ProjectRepository())
      ..add(const ProjectLyricsEdited(lyrics));
    addTearDown(projectBloc.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: projectBloc,
        child: const MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: Size(360, 800),
              textScaler: TextScaler.linear(1.4),
            ),
            child: LyricsPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('DRAFT 1 · TAP TO EDIT'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
