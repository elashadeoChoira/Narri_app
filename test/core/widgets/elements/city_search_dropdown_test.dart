import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/widgets/elements/city_search_dropdown.dart';

void main() {
  Future<void> pumpCitySearch(
    WidgetTester tester, {
    ValueChanged<String>? onChanged,
    ValueChanged<CitySearchResult>? onSelected,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              CitySearchDropdown(
                value: '',
                onChanged: onChanged ?? (_) {},
                onSelected: onSelected ?? (_) {},
              ),
              const Text('Outside the dropdown'),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('filters sample cities and returns their sample coordinates', (
    tester,
  ) async {
    CitySearchResult? selection;
    await pumpCitySearch(tester, onSelected: (city) => selection = city);

    await tester.enterText(find.byType(TextField), 'mum');
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Offline demo · sample cities'), findsOneWidget);
    expect(find.text('Mumbai'), findsOneWidget);
    expect(find.text('Delhi'), findsNothing);

    await tester.tap(find.text('Mumbai'));
    await tester.pumpAndSettle();

    expect(selection?.cityName, 'Mumbai');
    expect(selection?.latitude, 19.0760);
    expect(selection?.longitude, 72.8777);
    expect(find.text('Offline demo · sample cities'), findsNothing);
  });

  testWidgets('includes Indore with representative sample coordinates', (
    tester,
  ) async {
    CitySearchResult? selection;
    await pumpCitySearch(tester, onSelected: (city) => selection = city);

    await tester.enterText(find.byType(TextField), 'ind');
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Indore'), findsOneWidget);
    await tester.tap(find.text('Indore'));
    await tester.pumpAndSettle();

    expect(selection?.cityName, 'Indore');
    expect(selection?.latitude, 22.7196);
    expect(selection?.longitude, 75.8577);
  });

  testWidgets('shows an empty state and clears the query', (tester) async {
    await pumpCitySearch(tester);

    await tester.enterText(find.byType(TextField), 'Atlantis');
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('No sample cities found'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear city search'));
    await tester.pump();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );
    expect(find.text('Offline demo · sample cities'), findsNothing);
  });

  testWidgets('dismisses suggestions when tapping outside', (tester) async {
    await pumpCitySearch(tester);

    await tester.enterText(find.byType(TextField), 'del');
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Delhi'), findsOneWidget);

    await tester.tapAt(const Offset(790, 550));
    await tester.pumpAndSettle();

    expect(find.text('Offline demo · sample cities'), findsNothing);
  });
}
