import 'package:app2_unit_converter/utils/number_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatNumber', () {
    test('removes unnecessary trailing zeros', () {
      expect(formatNumber(77.0), '77');
      expect(formatNumber(25.0), '25');
      expect(formatNumber(100.0), '100');
      expect(formatNumber(1.0), '1');
    });

    test('preserves the required conversion decimals', () {
      expect(formatNumber(3.28084), '3.28084');
      expect(formatNumber(0.3048), '0.3048');
      expect(formatNumber(2.20462), '2.20462');
      expect(formatNumber(0.453592), '0.453592');
    });

    test('rounds to at most six decimal places', () {
      expect(formatNumber(1.23456789), '1.234568');
      expect(formatNumber(0.0000004), '0');
    });

    test('keeps negative values and normalises negative zero', () {
      expect(formatNumber(-40.0), '-40');
      expect(formatNumber(-0.0), '0');
      expect(formatNumber(-0.0000004), '0');
    });

    test('uses compact scientific notation for very large values', () {
      expect(formatNumber(1e12), '1e+12');
      expect(formatNumber(1.5e12), '1.5e+12');
    });

    test('rejects NaN and Infinity instead of formatting them', () {
      expect(() => formatNumber(double.nan), throwsArgumentError);
      expect(() => formatNumber(double.infinity), throwsArgumentError);
      expect(() => formatNumber(double.negativeInfinity), throwsArgumentError);
    });
  });
}
