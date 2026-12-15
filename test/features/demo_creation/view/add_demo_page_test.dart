import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/demo_creation/bloc/recording_bloc.dart';
import 'package:my_new_app/features/demo_creation/view/add_demo_page.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';

void main() {
  testWidgets('add-demo content scrolls at large text sizes', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final projectBloc = ProjectBloc(repository: const ProjectRepository());
    final recordingBloc = RecordingBloc();
    addTearDown(projectBloc.close);
    addTearDown(recordingBloc.close);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<ProjectBloc>.value(value: projectBloc),
          BlocProvider<RecordingBloc>.value(value: recordingBloc),
        ],
        child: const MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: Size(360, 800),
              textScaler: TextScaler.linear(1.4),
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(height: 720, child: AddDemoPage()),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final scrollView = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(AddDemoPage),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollView.position.maxScrollExtent, greaterThan(0));
    expect(tester.takeException(), isNull);
  });
}
