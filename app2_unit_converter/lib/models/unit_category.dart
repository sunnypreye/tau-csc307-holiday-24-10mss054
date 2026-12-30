/// The measurement categories supported by Session 1 of the calculator.
enum UnitCategory { temperature, length, weight }

extension UnitCategoryDetails on UnitCategory {
  /// Human-readable category name shown in the interface.
  String get label => switch (this) {
    UnitCategory.temperature => 'Temperature',
    UnitCategory.length => 'Length',
    UnitCategory.weight => 'Weight',
  };

  /// Short guidance shown beneath the numeric input field.
  String get inputHelper => switch (this) {
    UnitCategory.temperature => 'Negative values are allowed (e.g. -40).',
    UnitCategory.length => 'Use zero or a positive number.',
    UnitCategory.weight => 'Use zero or a positive number.',
  };
}
