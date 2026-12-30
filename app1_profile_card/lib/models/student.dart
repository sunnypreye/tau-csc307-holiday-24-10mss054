/// Immutable description of the student whose digital ID is displayed.
class Student {
  const Student({
    required this.fullName,
    required this.matricNumber,
    required this.department,
    required this.institution,
  });

  /// Details supplied for this assignment.
  static const Student current = Student(
    fullName: 'Sunny Preye Sunny',
    matricNumber: '24/10mss054',
    department: 'Software Engineering',
    institution: 'Thomas Adewumi University',
  );

  /// Full name of the student, including middle names.
  final String fullName;

  /// Matriculation number assigned by the university.
  final String matricNumber;

  /// Academic department the student belongs to.
  final String department;

  /// University the student is enrolled in.
  final String institution;

  /// Initials derived from the first and last names, e.g. "SS".
  ///
  /// Used as a text avatar wherever a profile photo is not available.
  String get initials {
    final names = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((name) => name.isNotEmpty)
        .toList();
    if (names.isEmpty) {
      return '';
    }
    final first = names.first[0];
    final last = names.length > 1 ? names.last[0] : '';
    return '$first$last'.toUpperCase();
  }
}
