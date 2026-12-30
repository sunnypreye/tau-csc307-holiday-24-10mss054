import 'package:app2_unit_converter/models/measurement_unit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/pump_app.dart';

const Key _valueFieldKey = Key('valueTextField');
const Key _convertButtonKey = Key('convertButton');
const Key _clearButtonKey = Key('clearButton');
const Key _fromFieldKey = Key('fromUnitField');
const Key _toFieldKey = Key('toUnitField');
const Key _swapButtonKey = Key('swapUnitsButton');
const Key _resultPanelKey = Key('conversionResultPanel');
const Key _resultValueKey = Key('resultValueText');
const Key _emptyResultKey = Key('emptyResultPlaceholder');

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _convert(WidgetTester tester, String input) async {
  await tester.enterText(find.byKey(_valueFieldKey), input);
  await tester.pump();
  await _tapVisible(tester, find.byKey(_convertButtonKey));
}

MeasurementUnit _selectedUnit(WidgetTester tester, Key fieldKey) {
  final Finder dropdown = find.descendant(
    of: find.byKey(fieldKey),
    matching: find.byType(DropdownButton<MeasurementUnit>),
  );
  return tester.widget<DropdownButton<MeasurementUnit>>(dropdown).value!;
}

Future<void> _selectUnit(
  WidgetTester tester,
  Key fieldKey,
  String optionLabel,
) async {
  final Finder field = find.byKey(fieldKey);
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.tap(field);
  await tester.pumpAndSettle();
  // Dropdown items are rendered in an overlay above the form.
  await tester.tap(find.text(optionLabel).last);
  await tester.pumpAndSettle();
}

Future<void> _selectCategory(WidgetTester tester, String label) async {
  await _tapVisible(tester, find.text(label));
}

void _expectInsideResult(WidgetTester tester, String text) {
  expect(
    find.descendant(of: find.byKey(_resultPanelKey), matching: find.text(text)),
    findsOneWidget,
    reason: 'Expected "$text" inside the result panel.',
  );
}

void _expectNoResult(WidgetTester tester) {
  expect(find.byKey(_resultPanelKey), findsNothing);
  expect(find.byKey(_resultValueKey), findsNothing);
  expect(find.byKey(_emptyResultKey), findsOneWidget);
}

void main() {
  group('Temperature conversions', () {
    testWidgets('converts 25 °C to 77 °F and shows a detailed result', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '25');

      expect(find.byKey(_resultPanelKey), findsOneWidget);
      expect(find.byKey(_emptyResultKey), findsNothing);
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '77 °F');

      _expectInsideResult(tester, 'Input');
      _expectInsideResult(tester, '25');
      _expectInsideResult(tester, 'From');
      _expectInsideResult(tester, 'Celsius');
      _expectInsideResult(tester, 'To');
      _expectInsideResult(tester, 'Fahrenheit');
      _expectInsideResult(tester, 'Result');
      _expectInsideResult(tester, '77 °F');
    });

    testWidgets('converts 77 °F to 25 °C using both dropdowns', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _selectUnit(tester, _fromFieldKey, 'Fahrenheit (°F)');
      await _selectUnit(tester, _toFieldKey, 'Celsius (°C)');

      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.fahrenheit);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.celsius);

      await _convert(tester, '77');

      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '25 °C');
      _expectInsideResult(tester, '77');
      _expectInsideResult(tester, 'Fahrenheit');
      _expectInsideResult(tester, 'Celsius');
      _expectInsideResult(tester, '25 °C');
    });

    testWidgets('swap reverses the direction and clears the old result', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '25');
      expect(find.byKey(_resultPanelKey), findsOneWidget);

      await _tapVisible(tester, find.byKey(_swapButtonKey));

      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.fahrenheit);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.celsius);
      _expectNoResult(tester);

      // Input is intentionally preserved across a swap.
      expect(
        tester.widget<TextField>(find.byKey(_valueFieldKey)).controller!.text,
        '25',
      );

      // With the reversed units, 77 °F converts back to 25 °C.
      await _convert(tester, '77');
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '25 °C');
      _expectInsideResult(tester, '77');
      _expectInsideResult(tester, 'Fahrenheit');
      _expectInsideResult(tester, 'Celsius');
      _expectInsideResult(tester, '25 °C');
    });

    testWidgets('negative Celsius input converts correctly', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '-40');

      expect(find.byKey(_resultPanelKey), findsOneWidget);
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '-40 °F');
    });
  });

  group('Length conversions', () {
    testWidgets('defaults to metres and feet and converts both directions', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _selectCategory(tester, 'Length');

      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.metre);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.foot);

      await _convert(tester, '1');
      expect(
        tester.widget<Text>(find.byKey(_resultValueKey)).data,
        '3.28084 ft',
      );
      _expectInsideResult(tester, 'Input');
      _expectInsideResult(tester, '1');
      _expectInsideResult(tester, 'From');
      _expectInsideResult(tester, 'Metres');
      _expectInsideResult(tester, 'To');
      _expectInsideResult(tester, 'Feet');

      await _tapVisible(tester, find.byKey(_swapButtonKey));
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.foot);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.metre);
      _expectNoResult(tester);

      await _tapVisible(tester, find.byKey(_convertButtonKey));
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '0.3048 m');
      _expectInsideResult(tester, 'From');
      _expectInsideResult(tester, 'Feet');
      _expectInsideResult(tester, 'To');
      _expectInsideResult(tester, 'Metres');
    });

    testWidgets('supports centimetres and metres in both directions', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _selectCategory(tester, 'Length');

      await _selectUnit(tester, _fromFieldKey, 'Centimetres (cm)');
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.centimetre);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.foot);

      await _selectUnit(tester, _toFieldKey, 'Metres (m)');
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.metre);

      await _convert(tester, '100');
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '1 m');
      _expectInsideResult(tester, '100');
      _expectInsideResult(tester, 'Centimetres');
      _expectInsideResult(tester, 'Metres');

      await _tapVisible(tester, find.byKey(_swapButtonKey));
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.metre);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.centimetre);
      _expectNoResult(tester);

      await _convert(tester, '1');
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '100 cm');
      _expectInsideResult(tester, '1');
      _expectInsideResult(tester, 'Metres');
      _expectInsideResult(tester, 'Centimetres');
    });

    testWidgets('switching category resets input results and units', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '25');
      expect(find.byKey(_resultPanelKey), findsOneWidget);

      await _selectCategory(tester, 'Length');

      expect(
        tester.widget<TextField>(find.byKey(_valueFieldKey)).controller!.text,
        isEmpty,
      );
      _expectNoResult(tester);
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.metre);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.foot);

      await _selectCategory(tester, 'Weight');
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.kilogram);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.pound);
      expect(
        tester.widget<TextField>(find.byKey(_valueFieldKey)).controller!.text,
        isEmpty,
      );
      _expectNoResult(tester);

      await _selectCategory(tester, 'Temperature');
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.celsius);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.fahrenheit);
      _expectNoResult(tester);
    });

    testWidgets('editing the input clears a stale result automatically', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '25');
      expect(find.byKey(_resultPanelKey), findsOneWidget);

      await tester.enterText(find.byKey(_valueFieldKey), '30');
      await tester.pump();

      _expectNoResult(tester);

      await _tapVisible(tester, find.byKey(_convertButtonKey));
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '86 °F');
    });
  });

  group('Weight conversions', () {
    testWidgets('converts kilograms to pounds and pounds to kilograms', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _selectCategory(tester, 'Weight');

      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.kilogram);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.pound);

      await _convert(tester, '1');
      expect(
        tester.widget<Text>(find.byKey(_resultValueKey)).data,
        '2.20462 lb',
      );
      _expectInsideResult(tester, 'Input');
      _expectInsideResult(tester, '1');
      _expectInsideResult(tester, 'From');
      _expectInsideResult(tester, 'Kilograms');
      _expectInsideResult(tester, 'To');
      _expectInsideResult(tester, 'Pounds');

      await _tapVisible(tester, find.byKey(_swapButtonKey));
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.pound);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.kilogram);
      _expectNoResult(tester);

      await _tapVisible(tester, find.byKey(_convertButtonKey));
      expect(
        tester.widget<Text>(find.byKey(_resultValueKey)).data,
        '0.453592 kg',
      );
      _expectInsideResult(tester, 'From');
      _expectInsideResult(tester, 'Pounds');
      _expectInsideResult(tester, 'To');
      _expectInsideResult(tester, 'Kilograms');
    });
  });

  group('Validation and clear actions', () {
    testWidgets('rejects empty input with a helpful message', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _tapVisible(tester, find.byKey(_convertButtonKey));

      expect(find.text('Enter a value to convert.'), findsOneWidget);
      _expectNoResult(tester);
    });

    testWidgets('rejects whitespace-only input', (WidgetTester tester) async {
      await pumpApp(tester);

      await _convert(tester, '   ');

      expect(find.text('Enter a value to convert.'), findsOneWidget);
      _expectNoResult(tester);
    });

    testWidgets('rejects non-numeric input without crashing', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, 'twenty five');

      expect(
        find.text('Enter a valid number (e.g. 25 or -4.5).'),
        findsOneWidget,
      );
      _expectNoResult(tester);
      expect(find.textContaining('NaN'), findsNothing);
      expect(find.textContaining('Infinity'), findsNothing);
    });

    testWidgets('rejects non-finite numeric input without showing Infinity', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '1e999');

      expect(find.text('Enter a finite number.'), findsOneWidget);
      _expectNoResult(tester);
      expect(find.textContaining('Infinity'), findsNothing);
    });

    testWidgets('rejects negative length and weight input', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _selectCategory(tester, 'Length');

      await _convert(tester, '-5');
      expect(find.text('Length cannot be negative.'), findsOneWidget);
      _expectNoResult(tester);

      await _selectCategory(tester, 'Weight');
      await _convert(tester, '-2');
      expect(find.text('Weight cannot be negative.'), findsOneWidget);
      _expectNoResult(tester);
    });

    testWidgets('category switch clears a previous validation error', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _selectCategory(tester, 'Length');

      await _convert(tester, '-5');
      expect(find.text('Length cannot be negative.'), findsOneWidget);

      // -5 is valid for temperature, and the stale error must not remain.
      await _selectCategory(tester, 'Temperature');
      expect(find.text('Length cannot be negative.'), findsNothing);
      _expectNoResult(tester);

      await _convert(tester, '-5');
      expect(find.byKey(_resultPanelKey), findsOneWidget);
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '23 °F');
    });

    testWidgets('re-converting after fixing invalid input succeeds', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, 'abc');
      expect(find.textContaining('valid number'), findsOneWidget);
      _expectNoResult(tester);

      await tester.enterText(find.byKey(_valueFieldKey), '25');
      // pumpAndSettle lets the input decorator finish fading out the old error.
      await tester.pumpAndSettle();

      // Autovalidation removes the message as soon as input becomes valid.
      expect(find.textContaining('valid number'), findsNothing);

      await _tapVisible(tester, find.byKey(_convertButtonKey));
      expect(tester.widget<Text>(find.byKey(_resultValueKey)).data, '77 °F');
    });

    testWidgets('Clear resets input, result and validation errors', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);

      await _convert(tester, '25');
      expect(find.byKey(_resultPanelKey), findsOneWidget);

      await _tapVisible(tester, find.byKey(_clearButtonKey));

      expect(
        tester.widget<TextField>(find.byKey(_valueFieldKey)).controller!.text,
        isEmpty,
      );
      _expectNoResult(tester);
      // Category and units are preserved by Clear.
      expect(_selectedUnit(tester, _fromFieldKey), MeasurementUnit.celsius);
      expect(_selectedUnit(tester, _toFieldKey), MeasurementUnit.fahrenheit);

      // Clearing after an error also removes the inline message.
      await _convert(tester, 'not a number');
      expect(find.textContaining('valid number'), findsOneWidget);

      await _tapVisible(tester, find.byKey(_clearButtonKey));
      expect(find.textContaining('valid number'), findsNothing);
      expect(
        tester.widget<TextField>(find.byKey(_valueFieldKey)).controller!.text,
        isEmpty,
      );
      _expectNoResult(tester);
    });
  });
}
