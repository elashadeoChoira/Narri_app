import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/features/auth/bloc/auth_bloc.dart';
import 'package:my_new_app/features/auth/view/name_page.dart';

void main() {
  testWidgets('allows editing the phone number', (tester) async {
    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(home: NamePage()),
      ),
    );

    final phoneField = find.byType(TextField).last;
    expect(tester.widget<TextField>(phoneField).readOnly, isFalse);
    expect(
      tester.widget<TextField>(phoneField).keyboardType,
      TextInputType.phone,
    );

    await tester.enterText(phoneField, '+91 98765 43210');
    await tester.pump();

    expect(authBloc.state.phone, '+91 98765 43210');
  });

  testWidgets('stores selected sample city coordinates in auth state', (
    tester,
  ) async {
    final authBloc = AuthBloc(repository: const AuthRepository());
    addTearDown(authBloc.close);

    await tester.pumpWidget(
      BlocProvider.value(
        value: authBloc,
        child: const MaterialApp(home: NamePage()),
      ),
    );

    final cityField = find.byType(TextField).at(1);
    await tester.enterText(cityField, 'mum');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('Mumbai'));
    await tester.pumpAndSettle();

    expect(authBloc.state.city, 'Mumbai');
    expect(authBloc.state.cityLatitude, 19.0760);
    expect(authBloc.state.cityLongitude, 72.8777);
  });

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
