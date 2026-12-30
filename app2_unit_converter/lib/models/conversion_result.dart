import 'measurement_unit.dart';

/// Immutable snapshot of one successful conversion.
///
/// Storing the units alongside the numbers guarantees the result card always
/// describes the exact conversion that produced it.
class ConversionResult {
  ConversionResult({
    required this.inputValue,
    required this.outputValue,
    required this.fromUnit,
    required this.toUnit,
  }) : assert(
         fromUnit.category == toUnit.category,
         'Both units must belong to the same category.',
       );

  final double inputValue;
  final double outputValue;
  final MeasurementUnit fromUnit;
  final MeasurementUnit toUnit;
}
