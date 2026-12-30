import '../models/measurement_unit.dart';
import '../models/unit_category.dart';

/// Error raised when a value cannot be converted or is not valid input.
class ConversionException implements Exception {
  const ConversionException(this.message);

  /// User-friendly explanation that can be shown directly in the interface.
  final String message;

  @override
  String toString() => 'ConversionException: $message';
}

/// Pure conversion and validation logic for the Unit Converter.
///
/// This class contains no Flutter widgets, which keeps the mathematics easy to
/// test independently of the user interface.
abstract final class UnitConversion {
  // Conversion factors supplied in the TAU-CSC 307 assignment brief.
  static const double feetPerMetre = 3.28084;
  static const double metresPerFoot = 0.3048;
  static const double centimetresPerMetre = 100.0;
  static const double poundsPerKilogram = 2.20462;
  static const double kilogramsPerPound = 0.453592;

  /// Converts [value] from [from] to [to].
  ///
  /// Temperature accepts negative values. Length and weight must be zero or
  /// greater. Cross-category conversions, non-finite inputs and results that
  /// overflow are rejected with a [ConversionException].
  static double convert({
    required double value,
    required MeasurementUnit from,
    required MeasurementUnit to,
  }) {
    if (from.category != to.category) {
      throw ConversionException(
        'Cannot convert ${from.label} to ${to.label}: '
        'they measure different quantities.',
      );
    }
    if (!value.isFinite) {
      throw const ConversionException('Enter a finite number to convert.');
    }
    if (value < 0 && from.category != UnitCategory.temperature) {
      throw ConversionException(
        '${from.category.label} values cannot be negative.',
      );
    }

    final double result;
    if (from == to) {
      result = value;
    } else {
      result = switch (from) {
        MeasurementUnit.celsius => _celsiusTo(value, to),
        MeasurementUnit.fahrenheit => _fahrenheitTo(value, to),
        MeasurementUnit.metre => _metresTo(value, to),
        MeasurementUnit.foot => _feetTo(value, to),
        MeasurementUnit.centimetre => _centimetresTo(value, to),
        MeasurementUnit.kilogram => _kilogramsTo(value, to),
        MeasurementUnit.pound => _poundsTo(value, to),
      };
    }

    // Guard against overflow such as converting a huge finite number to a
    // smaller unit, which would otherwise produce Infinity.
    if (!result.isFinite) {
      throw const ConversionException(
        'The value is too large to convert. Try a smaller number.',
      );
    }
    return result;
  }

  /// Validates raw text from the numeric input field.
  ///
  /// Returns `null` when [raw] is valid, otherwise an understandable message.
  static String? validateInput(String? raw, UnitCategory category) {
    final String text = raw?.trim() ?? '';
    if (text.isEmpty) {
      return 'Enter a value to convert.';
    }

    final double? value = double.tryParse(text);
    if (value == null) {
      return 'Enter a valid number (e.g. 25 or -4.5).';
    }
    if (!value.isFinite) {
      return 'Enter a finite number.';
    }
    if (value < 0 && category != UnitCategory.temperature) {
      return '${category.label} cannot be negative.';
    }
    return null;
  }

  /// Parses validated input text into a finite [double].
  ///
  /// Throws a [ConversionException] if the text is not a finite number.
  static double parseValue(String raw) {
    final double? value = double.tryParse(raw.trim());
    if (value == null || !value.isFinite) {
      throw const ConversionException('Enter a valid, finite number.');
    }
    return value;
  }

  // Temperature: F = (C × 9/5) + 32 and C = (F − 32) × 5/9.
  static double _celsiusTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.fahrenheit => (value * 9 / 5) + 32,
      _ => throw ConversionException(
        'Unsupported conversion from Celsius to ${to.label}.',
      ),
    };
  }

  static double _fahrenheitTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.celsius => (value - 32) * 5 / 9,
      _ => throw ConversionException(
        'Unsupported conversion from Fahrenheit to ${to.label}.',
      ),
    };
  }

  // Length: 1 m = 3.28084 ft, 1 ft = 0.3048 m, 100 cm = 1 m.
  static double _metresTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.foot => value * feetPerMetre,
      MeasurementUnit.centimetre => value * centimetresPerMetre,
      _ => throw ConversionException(
        'Unsupported conversion from Metres to ${to.label}.',
      ),
    };
  }

  static double _feetTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.metre => value * metresPerFoot,
      MeasurementUnit.centimetre => value * metresPerFoot * centimetresPerMetre,
      _ => throw ConversionException(
        'Unsupported conversion from Feet to ${to.label}.',
      ),
    };
  }

  static double _centimetresTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.metre => value / centimetresPerMetre,
      MeasurementUnit.foot => (value / centimetresPerMetre) * feetPerMetre,
      _ => throw ConversionException(
        'Unsupported conversion from Centimetres to ${to.label}.',
      ),
    };
  }

  // Weight: 1 kg = 2.20462 lb and 1 lb = 0.453592 kg.
  static double _kilogramsTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.pound => value * poundsPerKilogram,
      _ => throw ConversionException(
        'Unsupported conversion from Kilograms to ${to.label}.',
      ),
    };
  }

  static double _poundsTo(double value, MeasurementUnit to) {
    return switch (to) {
      MeasurementUnit.kilogram => value * kilogramsPerPound,
      _ => throw ConversionException(
        'Unsupported conversion from Pounds to ${to.label}.',
      ),
    };
  }
}
