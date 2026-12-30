import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Student', () {
    test('current student holds the registered details', () {
      const student = Student.current;

      expect(student.fullName, 'Sunny Preye Sunny');
      expect(student.matricNumber, '24/10mss054');
      expect(student.department, 'Software Engineering');
      expect(student.institution, 'Thomas Adewumi University');
    });

    test('initials use the first and last name', () {
      expect(Student.current.initials, 'SS');
    });
  });

  group('AppTheme', () {
    test('exposes matching light and dark themes', () {
      expect(AppTheme.light().brightness, Brightness.light);
      expect(AppTheme.dark().brightness, Brightness.dark);
    });
  });

  group('StudentIdApp', () {
    testWidgets('launches on the foundation screen with student identity', (
      tester,
    ) async {
      await tester.pumpWidget(const StudentIdApp());

      expect(find.text('Student Digital ID'), findsOneWidget);
      expect(find.text('Foundation ready'), findsOneWidget);
      expect(find.text('Sunny Preye Sunny'), findsOneWidget);
      expect(find.text('Matric No · 24/10mss054'), findsOneWidget);
      expect(find.text('Software Engineering'), findsOneWidget);
      expect(find.text('Thomas Adewumi University'), findsOneWidget);
    });

    testWidgets('follows the device brightness in dark mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(const StudentIdApp());

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.themeMode, ThemeMode.system);
      expect(materialApp.darkTheme, isNotNull);
      expect(find.text('Foundation ready'), findsOneWidget);
    });
  });
}
