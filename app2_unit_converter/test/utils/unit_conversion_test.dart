import 'package:app2_unit_converter/models/measurement_unit.dart';
import 'package:app2_unit_converter/models/unit_category.dart';
import 'package:app2_unit_converter/utils/unit_conversion.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UnitConversion.convert — temperature', () {
    test('25 °C converts to 77 °F', () {
      final double result = UnitConversion.convert(
        value: 25,
        from: MeasurementUnit.celsius,
        to: MeasurementUnit.fahrenheit,
      );
      expect(result, closeTo(77, 1e-9));
    });

    test('77 °F converts to 25 °C', () {
      final double result = UnitConversion.convert(
        value: 77,
        from: MeasurementUnit.fahrenheit,
        to: MeasurementUnit.celsius,
      );
      expect(result, closeTo(25, 1e-9));
    });

    test('negative temperatures are supported', () {
      final double celsiusToFahrenheit = UnitConversion.convert(
        value: -40,
        from: MeasurementUnit.celsius,
        to: MeasurementUnit.fahrenheit,
      );
      final double fahrenheitToCelsius = UnitConversion.convert(
        value: -40,
        from: MeasurementUnit.fahrenheit,
        to: MeasurementUnit.celsius,
      );

      expect(celsiusToFahrenheit, closeTo(-40, 1e-9));
      expect(fahrenheitToCelsius, closeTo(-40, 1e-9));
    });

    test('water freezing and boiling points convert correctly', () {
      expect(
        UnitConversion.convert(
          value: 0,
          from: MeasurementUnit.celsius,
          to: MeasurementUnit.fahrenheit,
        ),
        closeTo(32, 1e-9),
      );
      expect(
        UnitConversion.convert(
          value: 212,
          from: MeasurementUnit.fahrenheit,
          to: MeasurementUnit.celsius,
        ),
        closeTo(100, 1e-9),
      );
    });
  });

  group('UnitConversion.convert — length', () {
    test('1 m converts to approximately 3.28084 ft', () {
      final double result = UnitConversion.convert(
        value: 1,
        from: MeasurementUnit.metre,
        to: MeasurementUnit.foot,
      );
      expect(result, closeTo(3.28084, 1e-5));
    });

    test('1 ft converts to approximately 0.3048 m', () {
      final double result = UnitConversion.convert(
        value: 1,
        from: MeasurementUnit.foot,
        to: MeasurementUnit.metre,
      );
      expect(result, closeTo(0.3048, 1e-5));
    });

    test('100 cm converts to 1 m', () {
      final double result = UnitConversion.convert(
        value: 100,
        from: MeasurementUnit.centimetre,
        to: MeasurementUnit.metre,
      );
      expect(result, closeTo(1, 1e-9));
    });

    test('1 m converts to 100 cm', () {
      final double result = UnitConversion.convert(
        value: 1,
        from: MeasurementUnit.metre,
        to: MeasurementUnit.centimetre,
      );
      expect(result, closeTo(100, 1e-9));
    });

    test('additional cross-unit conversions are consistent', () {
      expect(
        UnitConversion.convert(
          value: 100,
          from: MeasurementUnit.centimetre,
          to: MeasurementUnit.foot,
        ),
        closeTo(3.28084, 1e-5),
      );
      expect(
        UnitConversion.convert(
          value: 1,
          from: MeasurementUnit.foot,
          to: MeasurementUnit.centimetre,
        ),
        closeTo(30.48, 1e-6),
      );
    });

    test('metres to feet and back round-trips within tolerance', () {
      final double feet = UnitConversion.convert(
        value: 12.5,
        from: MeasurementUnit.metre,
        to: MeasurementUnit.foot,
      );
      final double metres = UnitConversion.convert(
        value: feet,
        from: MeasurementUnit.foot,
        to: MeasurementUnit.metre,
      );
      expect(metres, closeTo(12.5, 1e-5));
    });
  });

  group('UnitConversion.convert — weight', () {
    test('1 kg converts to approximately 2.20462 lb', () {
      final double result = UnitConversion.convert(
        value: 1,
        from: MeasurementUnit.kilogram,
        to: MeasurementUnit.pound,
      );
      expect(result, closeTo(2.20462, 1e-5));
    });

    test('1 lb converts to approximately 0.453592 kg', () {
      final double result = UnitConversion.convert(
        value: 1,
        from: MeasurementUnit.pound,
        to: MeasurementUnit.kilogram,
      );
      expect(result, closeTo(0.453592, 1e-5));
    });

    test('kilograms to pounds and back round-trips within tolerance', () {
      final double pounds = UnitConversion.convert(
        value: 70,
        from: MeasurementUnit.kilogram,
        to: MeasurementUnit.pound,
      );
      final double kilograms = UnitConversion.convert(
        value: pounds,
        from: MeasurementUnit.pound,
        to: MeasurementUnit.kilogram,
      );
      // The brief specifies rounded factors (2.20462 and 0.453592), so a
      // large round-trip has a tiny rounding drift well below 0.001 kg.
      expect(kilograms, closeTo(70, 1e-3));
    });
  });

  group('UnitConversion.convert — invalid values', () {
    test('rejects conversions across different categories', () {
      expect(
        () => UnitConversion.convert(
          value: 25,
          from: MeasurementUnit.celsius,
          to: MeasurementUnit.metre,
        ),
        throwsA(
          isA<ConversionException>().having(
            (ConversionException e) => e.message,
            'message',
            contains('different quantities'),
          ),
        ),
      );
    });

    test('rejects NaN and infinite inputs', () {
      for (final double value in [
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        expect(
          () => UnitConversion.convert(
            value: value,
            from: MeasurementUnit.metre,
            to: MeasurementUnit.foot,
          ),
          throwsA(isA<ConversionException>()),
        );
      }
    });

    test('rejects negative length and weight values', () {
      expect(
        () => UnitConversion.convert(
          value: -1,
          from: MeasurementUnit.metre,
          to: MeasurementUnit.foot,
        ),
        throwsA(
          isA<ConversionException>().having(
            (ConversionException e) => e.message,
            'message',
            'Length values cannot be negative.',
          ),
        ),
      );
      expect(
        () => UnitConversion.convert(
          value: -1,
          from: MeasurementUnit.kilogram,
          to: MeasurementUnit.pound,
        ),
        throwsA(
          isA<ConversionException>().having(
            (ConversionException e) => e.message,
            'message',
            'Weight values cannot be negative.',
          ),
        ),
      );
    });

    test('rejects results that overflow to infinity', () {
      expect(
        () => UnitConversion.convert(
          value: double.maxFinite,
          from: MeasurementUnit.metre,
          to: MeasurementUnit.centimetre,
        ),
        throwsA(
          isA<ConversionException>().having(
            (ConversionException e) => e.message,
            'message',
            contains('too large'),
          ),
        ),
      );
    });

    test('converting a unit to itself returns the same value', () {
      expect(
        UnitConversion.convert(
          value: 42.5,
          from: MeasurementUnit.kilogram,
          to: MeasurementUnit.kilogram,
        ),
        42.5,
      );
    });
  });

  group('UnitConversion.validateInput', () {
    test('rejects empty and whitespace-only input', () {
      const List<String?> emptyValues = [null, '', '   '];
      for (final String? raw in emptyValues) {
        expect(
          UnitConversion.validateInput(raw, UnitCategory.temperature),
          'Enter a value to convert.',
        );
      }
    });

    test('rejects non-numeric input', () {
      for (final String raw in ['abc', '25kg', '12,5', '25..4', '--5']) {
        expect(
          UnitConversion.validateInput(raw, UnitCategory.temperature),
          contains('valid number'),
          reason: 'Expected "$raw" to be rejected.',
        );
      }
    });

    test('rejects non-finite numeric input', () {
      for (final String raw in ['NaN', 'Infinity', '-Infinity', '1e999']) {
        expect(
          UnitConversion.validateInput(raw, UnitCategory.temperature),
          'Enter a finite number.',
          reason: 'Expected "$raw" to be rejected.',
        );
      }
    });

    test('rejects negative values for length and weight', () {
      expect(
        UnitConversion.validateInput('-5', UnitCategory.length),
        'Length cannot be negative.',
      );
      expect(
        UnitConversion.validateInput('-0.1', UnitCategory.weight),
        'Weight cannot be negative.',
      );
    });

    test('accepts negative temperatures', () {
      expect(
        UnitConversion.validateInput('-40', UnitCategory.temperature),
        isNull,
      );
    });

    test('accepts valid numeric formats', () {
      for (final String raw in ['0', '25', ' 3.5 ', '.5', '1e3', '+7']) {
        expect(
          UnitConversion.validateInput(raw, UnitCategory.length),
          isNull,
          reason: 'Expected "$raw" to be accepted.',
        );
      }
    });

    test('parseValue parses valid input and rejects non-finite input', () {
      expect(UnitConversion.parseValue(' 12.5 '), 12.5);
      expect(
        () => UnitConversion.parseValue('12abc'),
        throwsA(isA<ConversionException>()),
      );
      expect(
        () => UnitConversion.parseValue('1e999'),
        throwsA(isA<ConversionException>()),
      );
    });
  });
}
