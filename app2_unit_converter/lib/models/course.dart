/// Nigerian five-point grading scale used by the CGPA calculator.
///
/// The grade points are fixed by the assignment brief and must not be
/// substituted with another university's grading system.
enum Grade {
  a('A', 5),
  b('B', 4),
  c('C', 3),
  d('D', 2),
  e('E', 1),
  f('F', 0);

  const Grade(this.label, this.gradePoint);

  /// Letter shown to the user, for example `A`.
  final String label;

  /// Grade point on the five-point scale, for example `5` for an A.
  final int gradePoint;

  /// Returns the matching grade, or `null` when [value] is not A–F.
  static Grade? tryParse(String value) {
    final String normalized = value.trim().toUpperCase();
    for (final Grade grade in values) {
      if (grade.label == normalized) {
        return grade;
      }
    }
    return null;
  }

  /// Parses [value] strictly, throwing a [FormatException] for invalid grades.
  static Grade parse(String value) {
    final Grade? grade = tryParse(value);
    if (grade == null) {
      throw FormatException(
        'Invalid grade "$value". Expected one of A, B, C, D, E or F.',
      );
    }
    return grade;
  }
}

/// A single course entered in the Quick CGPA Calculator.
///
/// Only the source information is stored; [gradePoint] and [qualityPoints]
/// are derived on demand so they can never drift out of sync.
class Course {
  const Course({
    required this.courseName,
    required this.creditUnit,
    required this.grade,
  });

  /// Course code or course name, for example `CSC301`.
  final String courseName;

  /// Credit unit for the course. Must be a positive finite number.
  final double creditUnit;

  /// Selected grade from the Nigerian five-point scale.
  final Grade grade;

  /// Grade point earned by [grade] (A = 5 … F = 0).
  double get gradePoint => grade.gradePoint.toDouble();

  /// Quality points = credit unit × grade point.
  double get qualityPoints => creditUnit * gradePoint;

  @override
  String toString() =>
      'Course(courseName: $courseName, creditUnit: $creditUnit, '
      'grade: ${grade.label})';
}
