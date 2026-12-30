import 'package:app2_unit_converter/models/measurement_unit.dart';
import 'package:app2_unit_converter/screens/cgpa_calculator_screen.dart';
import 'package:app2_unit_converter/screens/home_screen.dart';
import 'package:app2_unit_converter/widgets/app_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/pump_app.dart';

Finder _selectedUnit(WidgetTester tester, String fieldKey) {
  return find.descendant(
    of: find.byKey(Key(fieldKey)),
    matching: find.byType(DropdownButton<MeasurementUnit>),
  );
}

void main() {
  group('App shell and navigation', () {
    testWidgets('shows the app header, two tabs and the converter by default', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Smart Unit & CGPA Calculator'), findsOneWidget);
      expect(find.byType(TabBar), findsOneWidget);
      expect(find.byType(TabBarView), findsOneWidget);
      expect(find.byKey(const Key('convertButton')), findsOneWidget);
      expect(find.byKey(const Key('emptyResultPlaceholder')), findsOneWidget);

      // Default temperature selection: Celsius -> Fahrenheit.
      expect(
        tester
            .widget<DropdownButton<MeasurementUnit>>(
              _selectedUnit(tester, 'fromUnitField'),
            )
            .value,
        MeasurementUnit.celsius,
      );
      expect(
        tester
            .widget<DropdownButton<MeasurementUnit>>(
              _selectedUnit(tester, 'toUnitField'),
            )
            .value,
        MeasurementUnit.fahrenheit,
      );

      // The CGPA calculator is on the second tab, not the default tab.
      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsNothing,
      );
      expect(find.byType(CgpaCalculatorScreen), findsNothing);
    });

    testWidgets('switches to the working CGPA calculator tab and back', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await tester.tap(find.text('Quick CGPA Calculator').first);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsOneWidget,
      );
      expect(find.byType(CgpaCalculatorScreen), findsOneWidget);
      expect(find.text('Course entry'), findsOneWidget);
      expect(find.byKey(const Key('courseNameField')), findsOneWidget);
      expect(find.byKey(const Key('creditUnitField')), findsOneWidget);
      expect(find.byKey(const Key('gradeDropdownField')), findsOneWidget);
      expect(find.byKey(const Key('addCourseButton')), findsOneWidget);
      expect(find.byKey(const Key('courseListEmptyState')), findsOneWidget);
      expect(find.byKey(const Key('cgpaSummaryEmptyState')), findsOneWidget);

      // No Session 1 placeholder text or controls remain.
      expect(find.byKey(const Key('cgpaPlaceholderCard')), findsNothing);
      expect(find.textContaining('PLACEHOLDER'), findsNothing);
      expect(find.textContaining('Coming in Session 2'), findsNothing);
      expect(find.byKey(const Key('categorySelector')), findsNothing);

      await tester.tap(find.text('Unit Converter').first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('convertButton')), findsOneWidget);
      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsNothing,
      );
    });

    testWidgets('renders without overflow on a narrow 320 x 568 phone', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(320, 568));
      expect(tester.takeException(), isNull);

      // Switch category and convert to lay out validation and result content.
      await tester.ensureVisible(find.text('Length'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Length'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.enterText(find.byKey(const Key('valueTextField')), '100');
      await tester.pump();
      await tester.ensureVisible(find.byKey(const Key('convertButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('convertButton')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('conversionResultPanel')), findsOneWidget);

      // The CGPA calculator tab must also fit the narrow viewport.
      await tester.ensureVisible(find.text('Quick CGPA Calculator').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quick CGPA Calculator').first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('addCourseButton')), findsOneWidget);
      expect(find.byKey(const Key('cgpaSummaryEmptyState')), findsOneWidget);
      expect(find.byKey(const Key('courseListEmptyState')), findsOneWidget);
    });

    testWidgets('uses the side-by-side unit layout on a wide screen', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(900, 1000));

      expect(tester.takeException(), isNull);

      final Offset fromCenter = tester.getCenter(
        find.byKey(const Key('fromUnitField')),
      );
      final Offset toCenter = tester.getCenter(
        find.byKey(const Key('toUnitField')),
      );
      // Side-by-side layout puts From and To on the same horizontal line.
      expect((fromCenter.dy - toCenter.dy).abs(), lessThan(1));
      expect(fromCenter.dx, lessThan(toCenter.dx));

      // Both tabs work at this width.
      await tester.tap(find.text('Quick CGPA Calculator').first);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('addCourseButton')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('keeps the CGPA screen content reachable in a short viewport', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(360, 640));
      await tester.tap(find.text('Quick CGPA Calculator').first);
      await tester.pumpAndSettle();

      // The screen is scrollable so all content remains reachable.
      await tester.drag(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(AppCard), findsWidgets);
      expect(find.byKey(const Key('courseListEmptyState')), findsOneWidget);
      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsOneWidget,
      );
    });
  });
}
