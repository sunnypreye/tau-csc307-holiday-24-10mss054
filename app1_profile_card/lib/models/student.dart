/// Immutable description of the student whose digital ID is displayed.
///
/// All student-specific values live here so screens and widgets never
/// duplicate personal information.
class Student {
  const Student({
    required this.fullName,
    required this.matricNumber,
    required this.department,
    required this.institution,
    required this.course,
    required this.biography,
    this.level = notProvided,
    this.email = notProvided,
    this.phone = notProvided,
    this.github = notProvided,
  });

  /// Neutral placeholder shown until a value has been supplied.
  static const String notProvided = 'Not provided';

  /// Details confirmed for this assignment.
  ///
  /// To fill in a remaining contact detail later, replace the corresponding
  /// [notProvided] value in this single object; every screen updates from here.
  static const Student current = Student(
    fullName: 'Sunny Preye Sunny',
    matricNumber: '24/10mss054',
    department: 'Software Engineering',
    institution: 'Thomas Adewumi University',
    course: 'TAU-CSC 307 — Mobile App Development with Flutter',
    level: '300 Level',
    email: 'sunny.sunny@st.tau.edu.ng',
    phone: '08084485190',
    github: notProvided,
    biography:
        'Software Engineering student at Thomas Adewumi University. '
        'Currently studying mobile app development with Flutter in '
        'TAU-CSC 307.',
  );

  /// Full name of the student, including middle names.
  final String fullName;

  /// Matriculation number assigned by the university.
  final String matricNumber;

  /// Academic department the student belongs to.
  final String department;

  /// University the student is enrolled in.
  final String institution;

  /// Course or programme the student is currently taking.
  final String course;

  /// Short student biography shown on the profile card.
  final String biography;

  /// Academic level, e.g. "100 Level". Defaults to [notProvided].
  final String level;

  /// Contact email address. Defaults to [notProvided].
  final String email;

  /// Contact phone number. Defaults to [notProvided].
  final String phone;

  /// GitHub username or profile handle. Defaults to [notProvided].
  final String github;

  /// Whether [level] contains a real value.
  bool get hasLevel => isProvided(level);

  /// Whether [email] contains a real value.
  bool get hasEmail => isProvided(email);

  /// Whether [phone] contains a real value.
  bool get hasPhone => isProvided(phone);

  /// Whether [github] contains a real value.
  bool get hasGithub => isProvided(github);

  /// Returns `true` when [value] is neither empty nor the [notProvided]
  /// placeholder.
  static bool isProvided(String value) {
    final trimmed = value.trim();
    return trimmed.isNotEmpty &&
        trimmed.toLowerCase() != notProvided.toLowerCase();
  }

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
