import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/pump_app.dart';

const Key _nameFieldKey = Key('courseNameField');
const Key _creditFieldKey = Key('creditUnitField');
const Key _gradeFieldKey = Key('gradeDropdownField');
const Key _addButtonKey = Key('addCourseButton');
const Key _summaryPanelKey = Key('cgpaSummaryPanel');
const Key _summaryEmptyKey = Key('cgpaSummaryEmptyState');
const Key _courseListKey = Key('courseList');
const Key _courseListEmptyKey = Key('courseListEmptyState');

Future<void> _openCgpaTab(WidgetTester tester) async {
  await tester.tap(find.text('Quick CGPA Calculator').first);
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _enterText(WidgetTester tester, Key fieldKey, String text) async {
  final Finder field = find.byKey(fieldKey);
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.enterText(field, text);
  await tester.pump();
}

Future<void> _selectGrade(WidgetTester tester, String label) async {
  await _tapVisible(tester, find.byKey(_gradeFieldKey));
  // The dropdown menu is rendered in an overlay above the screen.
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

Future<void> _addCourse(
  WidgetTester tester, {
  required String name,
  required String credit,
  String? grade,
}) async {
  await _enterText(tester, _nameFieldKey, name);
  await _enterText(tester, _creditFieldKey, credit);
  if (grade != null) {
    await _selectGrade(tester, grade);
  }
  await _tapVisible(tester, find.byKey(_addButtonKey));
}

String _textAt(WidgetTester tester, String key) {
  final Finder finder = find.byKey(Key(key));
  expect(finder, findsOneWidget, reason: 'Expected key "$key" to exist.');
  return tester.widget<Text>(finder).data!;
}

DropdownButton<Grade> _gradeDropdown(WidgetTester tester) {
  final Finder dropdown = find.descendant(
    of: find.byKey(_gradeFieldKey),
    matching: find.byType(DropdownButton<Grade>),
  );
  return tester.widget<DropdownButton<Grade>>(dropdown);
}

void _expectEmptyCgpa(WidgetTester tester) {
  expect(find.byKey(_summaryEmptyKey), findsOneWidget);
  expect(find.byKey(_summaryPanelKey), findsNothing);
  expect(find.byKey(const Key('gpaValueText')), findsNothing);
  expect(find.byKey(const Key('totalCoursesText')), findsNothing);
  expect(find.byKey(const Key('totalCreditUnitsText')), findsNothing);
  expect(find.byKey(const Key('totalQualityPointsText')), findsNothing);
  expect(find.byKey(_courseListEmptyKey), findsOneWidget);
  expect(find.byKey(_courseListKey), findsNothing);
}

void _expectSummary(
  WidgetTester tester, {
  required String courses,
  required String credits,
  required String qualityPoints,
  required String gpa,
}) {
  expect(find.byKey(_summaryEmptyKey), findsNothing);
  expect(find.byKey(_summaryPanelKey), findsOneWidget);
  expect(_textAt(tester, 'totalCoursesText'), courses);
  expect(_textAt(tester, 'totalCreditUnitsText'), credits);
  expect(_textAt(tester, 'totalQualityPointsText'), qualityPoints);
  expect(_textAt(tester, 'gpaValueText'), gpa);

  final Finder panel = find.byKey(_summaryPanelKey);
  for (final String label in [
    'GPA',
    'Total Courses',
    'Total Credit Units',
    'Total Quality Points',
  ]) {
    expect(
      find.descendant(of: panel, matching: find.text(label)),
      findsOneWidget,
      reason: 'Expected "$label" in the summary panel.',
    );
  }
}

void _expectCourseItem(
  WidgetTester tester,
  int index, {
  required String name,
  required String credit,
  required String grade,
  required String gradePoint,
  required String qualityPoints,
}) {
  final Finder item = find.byKey(Key('courseItem-$index'));
  expect(item, findsOneWidget);
  for (final String text in [
    name,
    'Credit unit',
    credit,
    'Grade',
    grade,
    'Grade point',
    gradePoint,
    'Quality points',
    qualityPoints,
  ]) {
    expect(
      find.descendant(of: item, matching: find.text(text)),
      findsWidgets,
      reason: 'Expected "$text" in course item $index.',
    );
  }
}

void main() {
  group('CGPA screen and course form', () {
    testWidgets('opens with clear empty states and only A-F grade options', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      expect(
        find.byKey(const PageStorageKey<String>('cgpaCalculatorList')),
        findsOneWidget,
      );
      expect(find.text('Course entry'), findsOneWidget);
      expect(find.byKey(_nameFieldKey), findsOneWidget);
      expect(find.byKey(_creditFieldKey), findsOneWidget);
      expect(find.byKey(_gradeFieldKey), findsOneWidget);
      expect(find.byKey(_addButtonKey), findsOneWidget);

      _expectEmptyCgpa(tester);
      expect(find.text('No GPA calculated yet'), findsOneWidget);
      expect(find.text('No courses added yet'), findsOneWidget);
      // Totals and GPA are not shown as misleading zeroes when empty.
      expect(find.textContaining('0.00'), findsNothing);

      final DropdownButton<Grade> dropdown = _gradeDropdown(tester);
      expect(dropdown.value, isNull);
      expect(
        dropdown.items!.map((DropdownMenuItem<Grade> item) => item.value),
        Grade.values,
      );
      expect(Grade.values.map((Grade grade) => grade.label).toList(), [
        'A',
        'B',
        'C',
        'D',
        'E',
        'F',
      ]);
    });

    testWidgets('adds a course, shows its details and updates the summary', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');

      expect(find.byKey(_courseListEmptyKey), findsNothing);
      expect(find.byKey(_courseListKey), findsOneWidget);
      expect(
        tester.widget<ListView>(find.byKey(_courseListKey)).childrenDelegate,
        isA<SliverChildBuilderDelegate>(),
      );
      _expectCourseItem(
        tester,
        0,
        name: 'CSC301',
        credit: '3',
        grade: 'A',
        gradePoint: '5',
        qualityPoints: '15',
      );
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '15',
        gpa: '5.00 / 5.00',
      );
      expect(find.text('1 course'), findsOneWidget);

      // The form resets after a successful addition without being recreated.
      expect(
        tester
            .widget<TextFormField>(find.byKey(_nameFieldKey))
            .controller!
            .text,
        isEmpty,
      );
      expect(
        tester
            .widget<TextFormField>(find.byKey(_creditFieldKey))
            .controller!
            .text,
        isEmpty,
      );
      expect(_gradeDropdown(tester).value, isNull);
      expect(find.text('Select a grade.'), findsNothing);
      expect(find.text('Enter a course code or course name.'), findsNothing);
      expect(find.text('Enter a credit unit.'), findsNothing);
    });

    testWidgets('CSC301 (3 units, A) + MTH302 (2 units, B) gives 4.60 GPA', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
      await _addCourse(tester, name: 'MTH302', credit: '2', grade: 'B');

      _expectCourseItem(
        tester,
        0,
        name: 'CSC301',
        credit: '3',
        grade: 'A',
        gradePoint: '5',
        qualityPoints: '15',
      );
      _expectCourseItem(
        tester,
        1,
        name: 'MTH302',
        credit: '2',
        grade: 'B',
        gradePoint: '4',
        qualityPoints: '8',
      );
      _expectSummary(
        tester,
        courses: '2',
        credits: '5',
        qualityPoints: '23',
        gpa: '4.60 / 5.00',
      );
      expect(find.text('2 courses'), findsOneWidget);
      expect(_gradeDropdown(tester).value, isNull);
    });

    testWidgets('selects every supported grade A-F and calculates correctly', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(430, 932));
      await _openCgpaTab(tester);

      const List<(String, int)> grades = [
        ('A', 5),
        ('B', 4),
        ('C', 3),
        ('D', 2),
        ('E', 1),
        ('F', 0),
      ];

      for (int index = 0; index < grades.length; index++) {
        final (String grade, int gradePoint) = grades[index];
        await _addCourse(
          tester,
          name: 'CSC30${index + 1}',
          credit: '3',
          grade: grade,
        );
        _expectCourseItem(
          tester,
          index,
          name: 'CSC30${index + 1}',
          credit: '3',
          grade: grade,
          gradePoint: '$gradePoint',
          qualityPoints: '${3 * gradePoint}',
        );
      }

      // 3 units × (5 + 4 + 3 + 2 + 1 + 0) = 45 quality points over 18 units.
      _expectSummary(
        tester,
        courses: '6',
        credits: '18',
        qualityPoints: '45',
        gpa: '2.50 / 5.00',
      );
      expect(find.text('6 courses'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('3 credit units with grade F gives 0.00 GPA', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'PHY101', credit: '3', grade: 'F');

      _expectCourseItem(
        tester,
        0,
        name: 'PHY101',
        credit: '3',
        grade: 'F',
        gradePoint: '0',
        qualityPoints: '0',
      );
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '0',
        gpa: '0.00 / 5.00',
      );
    });

    testWidgets('supports decimal credit units safely', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'SEM101', credit: '1.5', grade: 'B');

      _expectCourseItem(
        tester,
        0,
        name: 'SEM101',
        credit: '1.5',
        grade: 'B',
        gradePoint: '4',
        qualityPoints: '6',
      );
      _expectSummary(
        tester,
        courses: '1',
        credits: '1.5',
        qualityPoints: '6',
        gpa: '4.00 / 5.00',
      );
    });

    testWidgets('removing a course updates the list and GPA immediately', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
      await _addCourse(tester, name: 'MTH302', credit: '2', grade: 'B');
      _expectSummary(
        tester,
        courses: '2',
        credits: '5',
        qualityPoints: '23',
        gpa: '4.60 / 5.00',
      );

      // Remove only CSC301 (index 0); MTH302 must remain.
      await _tapVisible(tester, find.byKey(const Key('removeCourseButton-0')));

      expect(find.text('CSC301'), findsNothing);
      expect(find.text('MTH302'), findsOneWidget);
      _expectCourseItem(
        tester,
        0,
        name: 'MTH302',
        credit: '2',
        grade: 'B',
        gradePoint: '4',
        qualityPoints: '8',
      );
      expect(find.byKey(const Key('courseItem-1')), findsNothing);
      _expectSummary(
        tester,
        courses: '1',
        credits: '2',
        qualityPoints: '8',
        gpa: '4.00 / 5.00',
      );
      expect(find.text('1 course'), findsOneWidget);

      // Removing the final course restores the empty states with no stale GPA.
      await _tapVisible(tester, find.byKey(const Key('removeCourseButton-0')));
      expect(find.text('MTH302'), findsNothing);
      _expectEmptyCgpa(tester);
    });

    testWidgets(
      'keeps courses across tab switches and leaves Unit Converter working',
      (WidgetTester tester) async {
        await pumpApp(tester);
        await _openCgpaTab(tester);

        await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
        _expectSummary(
          tester,
          courses: '1',
          credits: '3',
          qualityPoints: '15',
          gpa: '5.00 / 5.00',
        );

        // Use the existing Session 1 Unit Converter.
        await tester.tap(find.text('Unit Converter').first);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('convertButton')), findsOneWidget);
        await _enterText(tester, const Key('valueTextField'), '25');
        await _tapVisible(tester, find.byKey(const Key('convertButton')));
        expect(
          tester.widget<Text>(find.byKey(const Key('resultValueText'))).data,
          '77 °F',
        );
        expect(find.byKey(const Key('conversionResultPanel')), findsOneWidget);

        // Returning to the CGPA tab restores the course list and summary.
        await _openCgpaTab(tester);
        _expectCourseItem(
          tester,
          0,
          name: 'CSC301',
          credit: '3',
          grade: 'A',
          gradePoint: '5',
          qualityPoints: '15',
        );
        _expectSummary(
          tester,
          courses: '1',
          credits: '3',
          qualityPoints: '15',
          gpa: '5.00 / 5.00',
        );
      },
    );
  });

  group('CGPA form validation', () {
    testWidgets(
      'empty submission shows all validation messages and adds nothing',
      (WidgetTester tester) async {
        await pumpApp(tester);
        await _openCgpaTab(tester);

        await _tapVisible(tester, find.byKey(_addButtonKey));

        expect(
          find.text('Enter a course code or course name.'),
          findsOneWidget,
        );
        expect(find.text('Enter a credit unit.'), findsOneWidget);
        expect(find.text('Select a grade.'), findsOneWidget);
        _expectEmptyCgpa(tester);
      },
    );

    testWidgets('does not flag untouched fields until Add Course is pressed', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      // Filling the form must not show errors for fields still untouched.
      await _enterText(tester, _nameFieldKey, 'CSC301');
      expect(find.text('Enter a credit unit.'), findsNothing);
      expect(find.text('Select a grade.'), findsNothing);

      await _enterText(tester, _creditFieldKey, '3');
      expect(find.text('Select a grade.'), findsNothing);

      // After a failed submission errors appear and clear live as they are
      // corrected.
      await _tapVisible(tester, find.byKey(_addButtonKey));
      expect(find.text('Select a grade.'), findsOneWidget);
      _expectEmptyCgpa(tester);

      await _selectGrade(tester, 'A');
      expect(find.text('Select a grade.'), findsNothing);

      await _tapVisible(tester, find.byKey(_addButtonKey));
      _expectCourseItem(
        tester,
        0,
        name: 'CSC301',
        credit: '3',
        grade: 'A',
        gradePoint: '5',
        qualityPoints: '15',
      );

      // A successful add resets the form to a quiet, genuinely empty state:
      // submitting it immediately must flag every required field rather than
      // validating text left over from the previous entry.
      await _tapVisible(tester, find.byKey(_addButtonKey));
      expect(find.text('Enter a course code or course name.'), findsOneWidget);
      expect(find.text('Enter a credit unit.'), findsOneWidget);
      expect(find.text('Select a grade.'), findsOneWidget);
      // The rejected submission leaves the existing course and totals alone.
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '15',
        gpa: '5.00 / 5.00',
      );

      // Once errors are visible they clear live as each field is corrected.
      await _enterText(tester, _nameFieldKey, 'MTH302');
      expect(find.text('Enter a course code or course name.'), findsNothing);
      expect(find.text('Enter a credit unit.'), findsOneWidget);

      await _enterText(tester, _creditFieldKey, '2');
      expect(find.text('Enter a credit unit.'), findsNothing);
      expect(find.text('Select a grade.'), findsOneWidget);

      await _selectGrade(tester, 'B');
      expect(find.text('Select a grade.'), findsNothing);

      await _tapVisible(tester, find.byKey(_addButtonKey));
      _expectSummary(
        tester,
        courses: '2',
        credits: '5',
        qualityPoints: '23',
        gpa: '4.60 / 5.00',
      );
    });

    testWidgets('whitespace-only course name is rejected', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: '   ', credit: '3', grade: 'A');

      expect(find.text('Enter a course code or course name.'), findsOneWidget);
      expect(find.text('Enter a credit unit.'), findsNothing);
      expect(find.text('Select a grade.'), findsNothing);
      _expectEmptyCgpa(tester);
    });

    testWidgets(
      'invalid, negative, zero, non-finite and huge credit units are rejected',
      (WidgetTester tester) async {
        await pumpApp(tester);
        await _openCgpaTab(tester);

        await _enterText(tester, _nameFieldKey, 'CSC301');
        await _selectGrade(tester, 'A');

        const Map<String, String> invalidCases = {
          '': 'Enter a credit unit.',
          '   ': 'Enter a credit unit.',
          'abc': 'Enter a valid number for the credit unit.',
          '3 units': 'Enter a valid number for the credit unit.',
          '0': 'Credit unit must be greater than zero.',
          '-2': 'Credit unit cannot be negative.',
          'NaN': 'Enter a finite credit unit.',
          'Infinity': 'Enter a finite credit unit.',
          '-Infinity': 'Enter a finite credit unit.',
          '1e999': 'Enter a finite credit unit.',
          '101': 'Credit unit is too large (maximum 100).',
          '1000': 'Credit unit is too large (maximum 100).',
          '99999999999999999999': 'Credit unit is too large (maximum 100).',
        };

        for (final MapEntry<String, String> entry in invalidCases.entries) {
          await _enterText(tester, _creditFieldKey, entry.key);
          await _tapVisible(tester, find.byKey(_addButtonKey));

          expect(
            find.text(entry.value),
            findsOneWidget,
            reason: 'Unexpected message for credit "${entry.key}".',
          );
          _expectEmptyCgpa(tester);
        }

        // Fixing the credit unit allows the course to be added normally.
        await _enterText(tester, _creditFieldKey, '3');
        await _tapVisible(tester, find.byKey(_addButtonKey));
        expect(find.text('CSC301'), findsOneWidget);
        _expectSummary(
          tester,
          courses: '1',
          credits: '3',
          qualityPoints: '15',
          gpa: '5.00 / 5.00',
        );
      },
    );

    testWidgets('a missing grade is rejected until a valid grade is selected', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _enterText(tester, _nameFieldKey, 'CSC301');
      await _enterText(tester, _creditFieldKey, '3');
      await _tapVisible(tester, find.byKey(_addButtonKey));

      expect(find.text('Select a grade.'), findsOneWidget);
      _expectEmptyCgpa(tester);

      await _selectGrade(tester, 'B');
      await _tapVisible(tester, find.byKey(_addButtonKey));

      expect(find.text('Select a grade.'), findsNothing);
      _expectCourseItem(
        tester,
        0,
        name: 'CSC301',
        credit: '3',
        grade: 'B',
        gradePoint: '4',
        qualityPoints: '12',
      );
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '12',
        gpa: '4.00 / 5.00',
      );
    });

    testWidgets('failed validation keeps existing courses and their GPA', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester);
      await _openCgpaTab(tester);

      await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '15',
        gpa: '5.00 / 5.00',
      );

      await _addCourse(tester, name: 'MTH302', credit: '-2', grade: 'B');

      expect(find.text('Credit unit cannot be negative.'), findsOneWidget);
      // The rejected course is not added, even though the form keeps the
      // user's typed text so it can be corrected.
      expect(
        find.descendant(
          of: find.byKey(_courseListKey),
          matching: find.text('MTH302'),
        ),
        findsNothing,
      );
      expect(find.byKey(const Key('courseItem-1')), findsNothing);
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '15',
        gpa: '5.00 / 5.00',
      );
    });
  });

  group('CGPA responsive layout and long list', () {
    testWidgets('uses side-by-side credit and grade fields on wide screens', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(900, 1000));
      await _openCgpaTab(tester);

      final Offset creditCenter = tester.getCenter(find.byKey(_creditFieldKey));
      final Offset gradeCenter = tester.getCenter(find.byKey(_gradeFieldKey));
      expect((creditCenter.dy - gradeCenter.dy).abs(), lessThan(1));
      expect(creditCenter.dx, lessThan(gradeCenter.dx));
      expect(tester.takeException(), isNull);
    });

    testWidgets('stacks fields and renders without overflow on 320 x 568', (
      WidgetTester tester,
    ) async {
      await pumpApp(tester, size: const Size(320, 568));
      await _openCgpaTab(tester);
      expect(tester.takeException(), isNull);

      final Offset creditCenter = tester.getCenter(find.byKey(_creditFieldKey));
      final Offset gradeCenter = tester.getCenter(find.byKey(_gradeFieldKey));
      expect(creditCenter.dy, lessThan(gradeCenter.dy));

      // Validation messages must also fit the narrow viewport.
      await _tapVisible(tester, find.byKey(_addButtonKey));
      expect(tester.takeException(), isNull);
      expect(find.text('Enter a course code or course name.'), findsOneWidget);
      expect(find.text('Enter a credit unit.'), findsOneWidget);
      expect(find.text('Select a grade.'), findsOneWidget);

      await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
      expect(tester.takeException(), isNull);
      _expectSummary(
        tester,
        courses: '1',
        credits: '3',
        qualityPoints: '15',
        gpa: '5.00 / 5.00',
      );
      _expectCourseItem(
        tester,
        0,
        name: 'CSC301',
        credit: '3',
        grade: 'A',
        gradePoint: '5',
        qualityPoints: '15',
      );

      // The bottom informational note is reachable by scrolling.
      final Finder note = find.textContaining('not a historical CGPA');
      await tester.ensureVisible(note);
      await tester.pumpAndSettle();
      expect(note, findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'scrolls through several courses and removes one from the end',
      (WidgetTester tester) async {
        await pumpApp(tester, size: const Size(430, 700));
        await _openCgpaTab(tester);
        expect(tester.takeException(), isNull);

        await _addCourse(tester, name: 'CSC301', credit: '3', grade: 'A');
        await _addCourse(tester, name: 'MTH302', credit: '2', grade: 'B');
        await _addCourse(tester, name: 'PHY101', credit: '4', grade: 'C');
        await _addCourse(tester, name: 'GST101', credit: '1', grade: 'A');
        expect(tester.takeException(), isNull);

        // 15 + 8 + 12 + 5 = 40 quality points over 10 credit units.
        _expectSummary(
          tester,
          courses: '4',
          credits: '10',
          qualityPoints: '40',
          gpa: '4.00 / 5.00',
        );
        _expectCourseItem(
          tester,
          3,
          name: 'GST101',
          credit: '1',
          grade: 'A',
          gradePoint: '5',
          qualityPoints: '5',
        );

        // The page scrolls to reveal the last item and its remove action.
        final Finder lastRemove = find.byKey(const Key('removeCourseButton-3'));
        await tester.ensureVisible(lastRemove);
        await tester.pumpAndSettle();
        await tester.tap(lastRemove);
        await tester.pumpAndSettle();

        expect(find.text('GST101'), findsNothing);
        expect(find.byKey(const Key('courseItem-3')), findsNothing);
        _expectSummary(
          tester,
          courses: '3',
          credits: '9',
          qualityPoints: '35',
          gpa: '3.89 / 5.00',
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
