import 'unit_category.dart';

/// Every unit supported by the Unit Converter, grouped by category.
///
/// The declaration order is the order shown in the unit dropdowns.
enum MeasurementUnit {
  celsius(UnitCategory.temperature, 'Celsius', '°C'),
  fahrenheit(UnitCategory.temperature, 'Fahrenheit', '°F'),
  metre(UnitCategory.length, 'Metres', 'm'),
  foot(UnitCategory.length, 'Feet', 'ft'),
  centimetre(UnitCategory.length, 'Centimetres', 'cm'),
  kilogram(UnitCategory.weight, 'Kilograms', 'kg'),
  pound(UnitCategory.weight, 'Pounds', 'lb');

  const MeasurementUnit(this.category, this.label, this.symbol);

  /// The category this unit belongs to.
  final UnitCategory category;

  /// Full unit name, for example `Celsius`.
  final String label;

  /// Unit symbol, for example `°C`.
  final String symbol;

  /// Label used in dropdown items, for example `Celsius (°C)`.
  String get labelWithSymbol => '$label ($symbol)';

  /// Units that belong to [category], in a stable display order.
  static List<MeasurementUnit> unitsFor(UnitCategory category) {
    return values
        .where((unit) => unit.category == category)
        .toList(growable: false);
  }
}
