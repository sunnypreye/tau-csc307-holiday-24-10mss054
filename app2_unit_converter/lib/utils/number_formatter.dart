/// Formats a finite conversion value for display.
///
/// Values are rounded to at most six decimal places and trailing zeros are
/// removed, so `77.0` becomes `77` while `3.28084` is preserved. Very large
/// values use compact scientific notation to keep the result card readable.
/// Non-finite values are rejected instead of being displayed as `NaN` or
/// `Infinity`.
String formatNumber(double value) {
  if (!value.isFinite) {
    throw ArgumentError.value(
      value,
      'value',
      'Only finite numbers can be formatted.',
    );
  }

  // Normalise negative zero so the interface never shows "-0".
  final double normalized = value == 0 ? 0 : value;

  if (normalized.abs() >= 1e12) {
    return normalized
        .toStringAsExponential(4)
        .replaceFirst(RegExp(r'\.?0+e'), 'e');
  }

  final String fixed = normalized.toStringAsFixed(6);
  final String trimmed = fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  return trimmed == '-0' ? '0' : trimmed;
}
