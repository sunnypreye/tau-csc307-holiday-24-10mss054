import '../models/course.dart';

/// Error raised when CGPA data cannot be validated or calculated safely.
class GpaException implements Exception {
  const GpaException(this.message);

  /// User-friendly explanation that can be shown in the interface.
  final String message;

  @override
  String toString() => 'GpaException: $message';
}

/// Immutable snapshot of the totals for the entered course list.
///
/// [gpa] is `null` when there are no valid courses (or no credit units), so
/// the interface can show an empty state instead of a misleading `0.00`.
class GpaSummary {
  const GpaSummary({
    required this.totalCourses,
    required this.totalCreditUnits,
    required this.totalQualityPoints,
    required this.gpa,
  });

  /// Empty summary used before any course has been added.
  static const GpaSummary empty = GpaSummary(
    totalCourses: 0,
    totalCreditUnits: 0,
    totalQualityPoints: 0,
    gpa: null,
  );

  final int totalCourses;
  final double totalCreditUnits;
  final double totalQualityPoints;
  final double? gpa;

  /// Whether there is at least one course to show results for.
  bool get hasCourses => totalCourses > 0;

  /// GPA formatted to two decimal places, or `null` when not calculable.
  String? get formattedGpa => gpa?.toStringAsFixed(2);
}

/// Pure GPA calculation and validation logic for the CGPA calculator.
///
/// The class contains no Flutter widgets, which keeps the academic
/// calculations easy to test independently of the user interface.
abstract final class GpaCalculator {
  /// Upper safety limit for a single course's credit unit.
  ///
  /// Real courses carry a handful of units; rejecting unrealistically large
  /// values keeps totals finite and avoids a misleading GPA.
  static const double maxCreditUnitsPerCourse = 100;

  /// Highest possible GPA on the five-point scale.
  static const double maximumGpa = 5.0;

  /// Validates the course code or name field.
  ///
  /// Returns `null` when valid, otherwise an understandable message.
  static String? validateCourseName(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return 'Enter a course code or course name.';
    }
    return null;
  }

  /// Validates the credit unit field.
  ///
  /// Credit units must be numeric, finite and greater than zero. Negative
  /// values, zero, `NaN`, `Infinity` and unrealistically large values are
  /// rejected. Returns `null` when valid.
  static String? validateCreditUnit(String? raw) {
    final String text = raw?.trim() ?? '';
    if (text.isEmpty) {
      return 'Enter a credit unit.';
    }

    final double? value = double.tryParse(text);
    if (value == null) {
      return 'Enter a valid number for the credit unit.';
    }
    return _validateCreditValue(value);
  }

  /// Parses validated credit unit text into a finite, positive [double].
  ///
  /// Throws a [GpaException] if the value is missing, non-numeric, non-finite,
  /// zero, negative or above [maxCreditUnitsPerCourse].
  static double parseCreditUnit(String raw) {
    final String text = raw.trim();
    final double? value = double.tryParse(text);
    if (value == null) {
      throw const GpaException('Enter a valid number for the credit unit.');
    }
    final String? error = _validateCreditValue(value);
    if (error != null) {
      throw GpaException(error);
    }
    return value;
  }

  static String? _validateCreditValue(double value) {
    if (!value.isFinite) {
      return 'Enter a finite credit unit.';
    }
    if (value < 0) {
      return 'Credit unit cannot be negative.';
    }
    if (value == 0) {
      return 'Credit unit must be greater than zero.';
    }
    if (value > maxCreditUnitsPerCourse) {
      return 'Credit unit is too large (maximum 100).';
    }
    return null;
  }

  /// Calculates totals and GPA for [courses].
  ///
  /// Formula:
  /// - Quality Points = Credit Unit × Grade Point
  /// - GPA = Total Quality Points ÷ Total Credit Units
  ///
  /// Returns [GpaSummary.empty] (with a `null` GPA) when [courses] is empty
  /// or has no credit units. Each course is validated defensively so invalid
  /// data can never produce a misleading result.
  static GpaSummary summarize(Iterable<Course> courses) {
    int totalCourses = 0;
    double totalCreditUnits = 0;
    double totalQualityPoints = 0;

    for (final Course course in courses) {
      if (validateCourseName(course.courseName) != null) {
        throw const GpaException('Course name cannot be empty.');
      }
      final String? creditError = _validateCreditValue(course.creditUnit);
      if (creditError != null) {
        throw GpaException(creditError);
      }

      totalCourses++;
      totalCreditUnits += course.creditUnit;
      totalQualityPoints += course.qualityPoints;
    }

    if (totalCourses == 0 || totalCreditUnits <= 0) {
      return GpaSummary.empty;
    }

    final double gpa = totalQualityPoints / totalCreditUnits;
    if (!totalCreditUnits.isFinite ||
        !totalQualityPoints.isFinite ||
        !gpa.isFinite) {
      throw const GpaException('The totals are too large to calculate safely.');
    }

    return GpaSummary(
      totalCourses: totalCourses,
      totalCreditUnits: totalCreditUnits,
      totalQualityPoints: totalQualityPoints,
      gpa: gpa,
    );
  }

  /// Convenience helper returning only the GPA, or `null` when not calculable.
  static double? calculateGpa(Iterable<Course> courses) {
    return summarize(courses).gpa;
  }
}
