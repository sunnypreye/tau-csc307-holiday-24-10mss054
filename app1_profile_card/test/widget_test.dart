import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/screens/profile_screen.dart';
import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:app1_profile_card/theme/app_theme.dart';
import 'package:app1_profile_card/theme/theme_controller.dart';
import 'package:app1_profile_card/widgets/theme_switcher.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Theme currently applied to the profile screen.
Brightness currentBrightness(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(ProfileScreen))).brightness;

/// Theme mode handed to [MaterialApp].
ThemeMode? appThemeMode(WidgetTester tester) =>
    tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;

/// Gradient painted behind the profile content.
LinearGradient backgroundGradient(WidgetTester tester) {
  final background = tester.widget<Container>(
    find.byKey(ProfileScreen.backgroundKey),
  );
  final decoration = background.decoration! as BoxDecoration;
  return decoration.gradient! as LinearGradient;
}

/// Colour of the first card (the Student Identity Card) after theming.
Color? firstCardColor(WidgetTester tester) {
  final material = tester.widget<Material>(
    find
        .descendant(
          of: find.byType(Card).first,
          matching: find.byType(Material),
        )
        .first,
  );
  return material.color;
}

/// Asserts that the whole interface is actually painted with the light theme.
///
/// [expectedMode] lets the initial system-driven frame be checked as well;
/// once the switch is used the mode must be the explicit [ThemeMode.light].
void expectLightAppearance(
  WidgetTester tester, {
  ThemeMode expectedMode = ThemeMode.light,
}) {
  expect(currentBrightness(tester), Brightness.light);
  expect(appThemeMode(tester), expectedMode);
  expect(backgroundGradient(tester).colors, [
    AppColors.lightBackground,
    AppColors.lightBackgroundAlt,
  ]);
  expect(firstCardColor(tester), AppColors.lightSurface);
  expect(
    tester.widget<AppBar>(find.byType(AppBar)).backgroundColor,
    AppColors.lightBackground,
  );
  expect(
    tester.widget<Text>(find.text('Sunny Preye Sunny')).style?.color,
    AppColors.textPrimary,
  );
  expect(
    tester.widget<Text>(find.text('Not provided').last).style?.color,
    AppColors.textSecondary,
  );

  final toggle = tester.widget<Switch>(find.byKey(ThemeSwitcher.switchKey));
  expect(toggle.value, isFalse);
  expect(find.text('Light mode'), findsOneWidget);
  expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
}

/// Asserts that the whole interface is actually painted with the dark theme.
void expectDarkAppearance(WidgetTester tester) {
  expect(currentBrightness(tester), Brightness.dark);
  expect(appThemeMode(tester), ThemeMode.dark);
  expect(backgroundGradient(tester).colors, [
    AppColors.darkBackground,
    AppColors.darkBackgroundAlt,
  ]);
  expect(firstCardColor(tester), AppColors.darkSurface);
  expect(
    tester.widget<AppBar>(find.byType(AppBar)).backgroundColor,
    AppColors.darkBackground,
  );
  expect(
    tester.widget<Text>(find.text('Sunny Preye Sunny')).style?.color,
    AppColors.darkTextPrimary,
  );
  expect(
    tester.widget<Text>(find.text('Not provided').last).style?.color,
    AppColors.darkTextSecondary,
  );

  final toggle = tester.widget<Switch>(find.byKey(ThemeSwitcher.switchKey));
  expect(toggle.value, isTrue);
  expect(find.text('Dark mode'), findsOneWidget);
  expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
}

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
      expect(student.level, '300 Level');
      expect(student.email, 'sunny.sunny@st.tau.edu.ng');
      expect(student.phone, '08084485190');
      expect(student.hasLevel, isTrue);
      expect(student.hasEmail, isTrue);
      expect(student.hasPhone, isTrue);
      expect(student.biography, isNotEmpty);
    });

    test(
      'remaining unconfirmed fields fall back to the neutral placeholder',
      () {
        const student = Student.current;

        expect(student.github, Student.notProvided);
        expect(student.hasGithub, isFalse);
      },
    );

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

  group('ThemeController', () {
    test('starts on system mode and only notifies on real changes', () {
      final controller = ThemeController();
      addTearDown(controller.dispose);

      expect(controller.themeMode, ThemeMode.system);
      expect(controller.hasManualPreference, isFalse);

      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.setDarkMode(true);
      expect(controller.themeMode, ThemeMode.dark);
      expect(controller.hasManualPreference, isTrue);
      expect(notifications, 1);

      controller.setDarkMode(true);
      expect(notifications, 1);

      controller.setDarkMode(false);
      expect(controller.themeMode, ThemeMode.light);
      expect(notifications, 2);

      controller.setThemeMode(ThemeMode.system);
      expect(controller.themeMode, ThemeMode.system);
      expect(controller.hasManualPreference, isFalse);
      expect(notifications, 3);
    });
  });

  group('StudentIdApp', () {
    testWidgets('initially loads the complete profile interface', (
      tester,
    ) async {
      await tester.pumpWidget(const StudentIdApp());
      await tester.pumpAndSettle();

      // Header and branding.
      expect(find.text('Student Digital ID'), findsOneWidget);
      expect(find.text('THOMAS ADEWUMI UNIVERSITY'), findsOneWidget);
      expect(find.text('TAU'), findsWidgets);

      // Identity card.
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
      expect(find.text('300 Level'), findsOneWidget);
      expect(
        find.text('TAU-CSC 307 — Mobile App Development with Flutter'),
        findsOneWidget,
      );

      // Biography.
      expect(find.text('About'), findsOneWidget);
      expect(
        find.textContaining(
          'Currently studying mobile app development with Flutter',
        ),
        findsOneWidget,
      );

      // Contact section.
      expect(find.text('Contact Information'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Phone'), findsOneWidget);
      expect(find.text('GitHub'), findsOneWidget);
      expect(find.text('sunny.sunny@st.tau.edu.ng'), findsOneWidget);
      expect(find.text('08084485190'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(3));
      expect(find.text(Student.notProvided), findsOneWidget);

      // Appearance control and initial (system -> light) theme.
      expect(find.byType(Switch), findsOneWidget);
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('Light mode'), findsOneWidget);
      expect(appThemeMode(tester), ThemeMode.system);
      expectLightAppearance(tester, expectedMode: ThemeMode.system);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'tapping the switch activates Dark Mode and repaints the interface',
      (tester) async {
        await tester.pumpWidget(const StudentIdApp());
        await tester.pumpAndSettle();
        expectLightAppearance(tester, expectedMode: ThemeMode.system);

        await tester.tap(find.byKey(ThemeSwitcher.switchKey));
        await tester.pumpAndSettle();

        expectDarkAppearance(tester);
        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(find.text('Matric No · 24/10mss054'), findsOneWidget);
        expect(find.text('Software Engineering'), findsOneWidget);
        expect(find.text('300 Level'), findsOneWidget);
        expect(find.text('sunny.sunny@st.tau.edu.ng'), findsOneWidget);
        expect(find.text('08084485190'), findsOneWidget);
        expect(find.text(Student.notProvided), findsOneWidget);
        expect(find.byType(ListTile), findsNWidgets(3));
        expect(tester.takeException(), isNull);

        await tester.tap(find.byKey(ThemeSwitcher.switchKey));
        await tester.pumpAndSettle();

        expectLightAppearance(tester);
        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'starts in Dark Mode when the device is dark and switch activates Light Mode',
      (tester) async {
        tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

        await tester.pumpWidget(const StudentIdApp());
        await tester.pumpAndSettle();

        expect(appThemeMode(tester), ThemeMode.system);
        expect(currentBrightness(tester), Brightness.dark);
        expect(find.text('Dark mode'), findsOneWidget);
        expect(
          tester.widget<Switch>(find.byKey(ThemeSwitcher.switchKey)).value,
          isTrue,
        );

        await tester.tap(find.byKey(ThemeSwitcher.switchKey));
        await tester.pumpAndSettle();

        // The manual choice overrides the still-dark device preference.
        expect(tester.platformDispatcher.platformBrightness, Brightness.dark);
        expectLightAppearance(tester);
        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(find.text('300 Level'), findsOneWidget);
        expect(find.text('sunny.sunny@st.tau.edu.ng'), findsOneWidget);
        expect(find.text('08084485190'), findsOneWidget);
        expect(find.text('Not provided'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('renders supplied contact details in both themes', (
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

      await tester.pumpWidget(const StudentIdApp(student: student));
      await tester.pumpAndSettle();

      void expectSuppliedDetails() {
        expect(find.text('Test Student'), findsOneWidget);
        expect(find.text('200 Level'), findsOneWidget);
        expect(find.text('student@example.edu'), findsOneWidget);
        expect(find.text('+234 800 000 0000'), findsOneWidget);
        expect(find.text('example-student'), findsOneWidget);
        expect(find.text(Student.notProvided), findsNothing);
      }

      expectSuppliedDetails();

      await tester.tap(find.byKey(ThemeSwitcher.switchKey));
      await tester.pumpAndSettle();

      // The real contact values replace placeholders, so check the dark
      // appearance directly rather than through the placeholder helper.
      expect(currentBrightness(tester), Brightness.dark);
      expect(appThemeMode(tester), ThemeMode.dark);
      expect(backgroundGradient(tester).colors, [
        AppColors.darkBackground,
        AppColors.darkBackgroundAlt,
      ]);
      expect(firstCardColor(tester), AppColors.darkSurface);
      expect(
        tester.widget<Text>(find.text('Test Student')).style?.color,
        AppColors.darkTextPrimary,
      );
      expect(
        tester.widget<Text>(find.text('student@example.edu')).style?.color,
        AppColors.darkTextPrimary,
      );
      expect(
        tester.widget<Switch>(find.byKey(ThemeSwitcher.switchKey)).value,
        isTrue,
      );
      expect(find.text('Dark mode'), findsOneWidget);
      expectSuppliedDetails();
      expect(tester.takeException(), isNull);
    });

    testWidgets('theme switch exposes an accessible tap action', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final controller = ThemeController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(StudentIdApp(themeController: controller));
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Dark mode switch'), findsOneWidget);
      final switchNode = find.semantics.byLabel('Dark mode switch');
      final nodes = switchNode.evaluate().toList();
      expect(nodes, hasLength(1));
      expect(nodes.single.label, 'Dark mode switch');

      tester.semantics.tap(switchNode);
      await tester.pumpAndSettle();

      expect(controller.themeMode, ThemeMode.dark);
      expectDarkAppearance(tester);
      expect(tester.takeException(), isNull);
      semantics.dispose();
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
      'phone (375x812)': const Size(375, 812),
      'large phone (412x915)': const Size(412, 915),
      'tablet portrait (834x1112)': const Size(834, 1112),
      'wide tablet / desktop (1280x900)': const Size(1280, 900),
    }.entries) {
      testWidgets('switches themes without overflow on ${entry.key}', (
        tester,
      ) async {
        await setScreenSize(tester, entry.value);
        await tester.pumpWidget(const StudentIdApp());
        await tester.pumpAndSettle();

        final switchFinder = find.byKey(ThemeSwitcher.switchKey);

        // Light mode: switch is on-screen, tappable and profile is intact.
        expect(switchFinder.hitTestable(), findsOneWidget);
        expect(
          tester.getRect(switchFinder).bottom,
          lessThanOrEqualTo(entry.value.height),
        );
        expect(currentBrightness(tester), Brightness.light);
        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(find.text('Student Identity Card'), findsOneWidget);
        expect(find.text('GitHub'), findsOneWidget);
        expect(find.byType(ListTile), findsNWidgets(3));
        expect(tester.takeException(), isNull);

        // Dark mode: same layout, dark appearance, switch still usable.
        await tester.tap(switchFinder);
        await tester.pumpAndSettle();

        expect(currentBrightness(tester), Brightness.dark);
        expect(tester.widget<Switch>(switchFinder).value, isTrue);
        expect(switchFinder.hitTestable(), findsOneWidget);
        expect(
          tester.getRect(switchFinder).bottom,
          lessThanOrEqualTo(entry.value.height),
        );
        expect(firstCardColor(tester), AppColors.darkSurface);
        expect(find.text('Sunny Preye Sunny'), findsOneWidget);
        expect(find.text('Matric No · 24/10mss054'), findsOneWidget);
        expect(find.text('300 Level'), findsOneWidget);
        expect(find.text('sunny.sunny@st.tau.edu.ng'), findsOneWidget);
        expect(find.text('08084485190'), findsOneWidget);
        expect(find.text('GitHub'), findsOneWidget);
        expect(find.byType(ListTile), findsNWidgets(3));
        expect(find.text(Student.notProvided), findsOneWidget);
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

    testWidgets(
      'scrolls to contact details on a small phone and keeps the theme switch usable',
      (tester) async {
        await setScreenSize(tester, const Size(320, 568));
        await tester.pumpWidget(const StudentIdApp());
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('GitHub'));
        await tester.pumpAndSettle();

        final github = tester.getRect(find.text('GitHub'));
        expect(github.top, greaterThanOrEqualTo(0));
        expect(github.bottom, lessThanOrEqualTo(568));
        expect(find.text('300 Level'), findsOneWidget);
        expect(find.text('sunny.sunny@st.tau.edu.ng'), findsOneWidget);
        expect(find.text('08084485190'), findsOneWidget);
        expect(find.text('Not provided'), findsOneWidget);

        // The appearance bar stays pinned while the profile scrolls.
        final switchFinder = find.byKey(ThemeSwitcher.switchKey);
        expect(switchFinder.hitTestable(), findsOneWidget);
        await tester.tap(switchFinder);
        await tester.pumpAndSettle();

        expect(currentBrightness(tester), Brightness.dark);
        expect(find.text('GitHub'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
