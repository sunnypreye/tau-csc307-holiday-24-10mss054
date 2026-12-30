import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/screens/profile_screen.dart';
import 'package:app1_profile_card/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Student', () {
    test('current student holds the confirmed details', () {
      const student = Student.current;

      expect(student.fullName, 'Sunny Preye Sunny');
      expect(student.matricNumber, '24/10mss054');
      expect(student.department, 'Software Engineering');
      expect(student.institution, 'Thomas Adewumi University');
      expect(
        student.course,
        'TAU-CSC 307 — Mobile App Development with Flutter',
      );
      expect(student.biography, isNotEmpty);
    });

    test('unconfirmed fields fall back to the neutral placeholder', () {
      const student = Student.current;

      expect(student.level, Student.notProvided);
      expect(student.email, Student.notProvided);
      expect(student.phone, Student.notProvided);
      expect(student.github, Student.notProvided);
      expect(student.hasLevel, isFalse);
      expect(student.hasEmail, isFalse);
      expect(student.hasPhone, isFalse);
      expect(student.hasGithub, isFalse);
    });

    test(
      'provided values are detected and initials use first and last name',
      () {
        const student = Student(
          fullName: 'Ada Lovelace Byron',
          matricNumber: '24/10mss001',
          department: 'Computer Science',
          institution: 'Thomas Adewumi University',
          course: 'TAU-CSC 307',
          biography: 'Test biography.',
          level: '200 Level',
          email: 'ada@example.edu',
          phone: '+234 800 000 0000',
          github: 'ada',
        );

        expect(student.initials, 'AB');
        expect(student.hasLevel, isTrue);
        expect(student.hasEmail, isTrue);
        expect(student.hasPhone, isTrue);
        expect(student.hasGithub, isTrue);
        expect(Student.isProvided('  '), isFalse);
        expect(Student.isProvided('not provided'), isFalse);
        expect(Student.isProvided('400 Level'), isTrue);
      },
    );
  });

  group('AppTheme', () {
    test('exposes matching light and dark themes', () {
      expect(AppTheme.light().brightness, Brightness.light);
      expect(AppTheme.dark().brightness, Brightness.dark);
      expect(AppTheme.light().textTheme.bodyLarge?.fontFamily, 'Roboto');
      expect(AppTheme.dark().textTheme.bodyLarge?.fontFamily, 'Roboto');
    });
  });

  group('StudentIdApp', () {
    testWidgets('shows the complete profile interface from the model', (
      tester,
    ) async {
      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      expect(find.text('Student Digital ID'), findsOneWidget);
      expect(find.text('THOMAS ADEWUMI UNIVERSITY'), findsOneWidget);
      expect(find.text('Student Identity Card'), findsOneWidget);
      expect(find.text('SS'), findsOneWidget);
      expect(find.byType(CircleAvatar), findsOneWidget);

      expect(find.text('Sunny Preye Sunny'), findsOneWidget);
      expect(find.text('Matric No · 24/10mss054'), findsOneWidget);
      expect(find.text('Department'), findsOneWidget);
      expect(find.text('Software Engineering'), findsOneWidget);
      expect(find.text('Institution'), findsOneWidget);
      expect(find.text('Thomas Adewumi University'), findsOneWidget);
      expect(find.text('Academic Level'), findsOneWidget);
      expect(
        find.text('TAU-CSC 307 — Mobile App Development with Flutter'),
        findsOneWidget,
      );

      expect(find.text('About'), findsOneWidget);
      expect(
        find.textContaining(
          'Currently studying mobile app development with Flutter',
        ),
        findsOneWidget,
      );

      expect(find.text('Contact Information'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Phone'), findsOneWidget);
      expect(find.text('GitHub'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(3));
      expect(find.text(Student.notProvided), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders supplied contact details instead of placeholders', (
      tester,
    ) async {
      const student = Student(
        fullName: 'Test Student',
        matricNumber: '24/10test001',
        department: 'Computer Science',
        institution: 'Thomas Adewumi University',
        course: 'TAU-CSC 307 Test Course',
        biography: 'Test biography for widget verification.',
        level: '200 Level',
        email: 'student@example.edu',
        phone: '+234 800 000 0000',
        github: 'example-student',
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const ProfileScreen(student: student),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Test Student'), findsOneWidget);
      expect(find.text('200 Level'), findsOneWidget);
      expect(find.text('student@example.edu'), findsOneWidget);
      expect(find.text('+234 800 000 0000'), findsOneWidget);
      expect(find.text('example-student'), findsOneWidget);
      expect(find.text(Student.notProvided), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('follows the device brightness in dark mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.themeMode, ThemeMode.system);
      expect(materialApp.darkTheme, isNotNull);

      final context = tester.element(find.byType(ProfileScreen));
      expect(Theme.of(context).brightness, Brightness.dark);
      expect(find.text('Student Identity Card'), findsOneWidget);
      expect(find.text('Sunny Preye Sunny'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('ProfileScreen responsiveness', () {
    Future<void> setScreenSize(WidgetTester tester, Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
    }

    for (final entry in <String, Size>{
      'small phone (320x568)': const Size(320, 568),
      'large phone (412x915)': const Size(412, 915),
      'tablet portrait (834x1112)': const Size(834, 1112),
      'wide tablet / desktop (1280x900)': const Size(1280, 900),
    }.entries) {
      testWidgets('lays out without overflow on ${entry.key}', (tester) async {
        await setScreenSize(tester, entry.value);
        await tester.pumpWidget(const StudentIdApp());
        await tester.pumpAndSettle();

        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(find.text('Student Identity Card'), findsOneWidget);
        expect(find.text('GitHub'), findsOneWidget);
        expect(find.byType(ListTile), findsNWidgets(3));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('stacks sections on phones and uses two columns when wide', (
      tester,
    ) async {
      await setScreenSize(tester, const Size(360, 740));
      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      var name = tester.getTopLeft(find.text('Sunny Preye Sunny'));
      var about = tester.getTopLeft(find.text('About'));
      var contact = tester.getTopLeft(find.text('Contact Information'));
      expect(about.dy, greaterThan(name.dy));
      expect(contact.dy, greaterThan(about.dy));
      expect(about.dx, closeTo(contact.dx, 0.01));

      await setScreenSize(tester, const Size(1280, 900));
      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      name = tester.getTopLeft(find.text('Sunny Preye Sunny'));
      about = tester.getTopLeft(find.text('About'));
      contact = tester.getTopLeft(find.text('Contact Information'));
      expect(about.dx, greaterThan(name.dx));
      expect(contact.dx, closeTo(about.dx, 0.01));
      expect(contact.dy, greaterThan(about.dy));
      expect(tester.takeException(), isNull);
    });

    testWidgets('scrolls to reveal contact details on a small phone', (
      tester,
    ) async {
      await setScreenSize(tester, const Size(320, 568));
      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('GitHub'));
      await tester.pumpAndSettle();

      final github = tester.getRect(find.text('GitHub'));
      expect(github.top, greaterThanOrEqualTo(0));
      expect(github.bottom, lessThanOrEqualTo(568));
      expect(find.text('Not provided'), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });
  });
}
