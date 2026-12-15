import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/home/view/home_page.dart';
import 'package:my_new_app/features/projects/bloc/project_bloc.dart';

void main() {
  testWidgets('home cards remain scrollable at large text sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final authBloc = AuthBloc(repository: const AuthRepository());
    final projectBloc = ProjectBloc(repository: const ProjectRepository());
    addTearDown(authBloc.close);
    addTearDown(projectBloc.close);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>.value(value: authBloc),
          BlocProvider<ProjectBloc>.value(value: projectBloc),
        ],
        child: const MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: Size(360, 800),
              textScaler: TextScaler.linear(1.4),
            ),
            child: HomePage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final scrollView = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(HomePage),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollView.position.maxScrollExtent, greaterThan(0));
    expect(tester.takeException(), isNull);
  });
}
