import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/home/view/home_page.dart';
import 'package:my_new_app/features/home/view/profile_page.dart';
import 'package:my_new_app/features/home/widgets/home_profile_navigation_bar.dart';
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

    expect(find.text('Indore'), findsOneWidget);
    expect(find.textContaining('My projects ·'), findsNothing);
    final navigationBar = tester.widget<HomeProfileNavigationBar>(
      find.byType(HomeProfileNavigationBar),
    );
    expect(navigationBar.selectedTab, HomeProfileTab.home);

    final scrollView = tester.state<ScrollableState>(
      find.descendant(
        of: find.byType(HomePage),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollView.position.maxScrollExtent, greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile displays the My Projects card and profile tab', (
    tester,
  ) async {
    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(home: ProfilePage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Indore'), findsOneWidget);
    expect(find.textContaining('My projects ·'), findsOneWidget);
    final navigationBar = tester.widget<HomeProfileNavigationBar>(
      find.byType(HomeProfileNavigationBar),
    );
    expect(navigationBar.selectedTab, HomeProfileTab.profile);

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsOneWidget);
    expect(find.text('My Projects'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
