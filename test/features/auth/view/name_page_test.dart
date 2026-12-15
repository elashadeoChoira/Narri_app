import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/view/name_page.dart';

void main() {
  testWidgets('keeps the name field focused when the keyboard opens', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(home: NamePage()),
      ),
    );
    await tester.pumpAndSettle();

    final nameField = find.byType(TextField).first;
    await tester.tap(nameField);
    await tester.pump();

    final focusNode = tester.widget<TextField>(nameField).focusNode!;
    expect(focusNode.hasFocus, isTrue);

    await tester.enterText(nameField, 'Asha');
    await tester.pump();
    expect(authBloc.state.name, 'Asha');

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pump();

    expect(focusNode.hasFocus, isTrue);
    expect(authBloc.state.name, 'Asha');
    expect(tester.takeException(), isNull);
  });
}
