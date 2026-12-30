import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/utils/gpa_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Nigerian five-point grading scale', () {
    test('maps all six grades to the correct grade points', () {
      const Map<Grade, (String, int)> expected = {
        Grade.a: ('A', 5),
        Grade.b: ('B', 4),
        Grade.c: ('C', 3),
        Grade.d: ('D', 2),
        Grade.e: ('E', 1),
        Grade.f: ('F', 0),
      };

      expect(Grade.values.length, 6);
      for (final MapEntry<Grade, (String, int)> entry in expected.entries) {
        expect(entry.key.label, entry.value.$1);
        expect(entry.key.gradePoint, entry.value.$2);
      }
    });

    test('parses every valid grade label', () {
      for (final Grade grade in Grade.values) {
        expect(Grade.tryParse(grade.label), grade);
        expect(Grade.parse(grade.label), grade);
      }
      // Parsing is forgiving about case and surrounding whitespace.
      expect(Grade.tryParse(' a '), Grade.a);
      expect(Grade.tryParse('f'), Grade.f);
    });

    test('rejects invalid grade labels', () {
      for (final String invalid in ['', 'G', 'A+', 'B-', '6', 'AB', 'Pass']) {
        expect(
          Grade.tryParse(invalid),
          isNull,
          reason: 'Expected "$invalid" to be rejected.',
        );
        expect(
          () => Grade.parse(invalid),
          throwsFormatException,
          reason: 'Expected "$invalid" to throw.',
        );
      }
    });
  });

  group('Course derived values', () {
    test('3 credit units with grade A gives 5 grade points and 15 quality', () {
      const Course course = Course(
        courseName: 'CSC301',
        creditUnit: 3,
        grade: Grade.a,
      );

      expect(course.gradePoint, 5.0);
      expect(course.qualityPoints, closeTo(15, 1e-12));
    });

    test('2 credit units with grade B gives 4 grade points and 8 quality', () {
      const Course course = Course(
        courseName: 'MTH302',
        creditUnit: 2,
        grade: Grade.b,
      );

      expect(course.gradePoint, 4.0);
      expect(course.qualityPoints, closeTo(8, 1e-12));
    });

    test('every grade uses its own grade point in quality points', () {
      const Map<Grade, double> expectedPoints = {
        Grade.a: 5,
        Grade.b: 4,
        Grade.c: 3,
        Grade.d: 2,
        Grade.e: 1,
        Grade.f: 0,
      };

      for (final MapEntry<Grade, double> entry in expectedPoints.entries) {
        final Course course = Course(
          courseName: 'TEST101',
          creditUnit: 3,
          grade: entry.key,
        );
        expect(course.gradePoint, entry.value);
        expect(course.qualityPoints, closeTo(3 * entry.value, 1e-12));
      }
    });
  });

  group('GpaCalculator.summarize / calculateGpa', () {
    test('combined 3-unit A and 2-unit B gives 5 units, 23 points, 4.60', () {
      const List<Course> courses = [
        Course(courseName: 'CSC301', creditUnit: 3, grade: Grade.a),
        Course(courseName: 'MTH302', creditUnit: 2, grade: Grade.b),
      ];

      final GpaSummary summary = GpaCalculator.summarize(courses);

      expect(summary.totalCourses, 2);
      expect(summary.totalCreditUnits, closeTo(5, 1e-12));
      expect(summary.totalQualityPoints, closeTo(23, 1e-12));
      expect(summary.gpa, isNotNull);
      expect(summary.gpa!, closeTo(23 / 5, 1e-12));
      expect(summary.gpa!, closeTo(4.60, 1e-9));
      expect(summary.formattedGpa, '4.60');
      expect(summary.hasCourses, isTrue);
      expect(GpaCalculator.calculateGpa(courses), closeTo(4.60, 1e-9));
    });

    test('3 credit units with grade F gives 0 quality points and 0.00 GPA', () {
      const List<Course> courses = [
        Course(courseName: 'PHY101', creditUnit: 3, grade: Grade.f),
      ];

      final GpaSummary summary = GpaCalculator.summarize(courses);

      expect(courses.single.qualityPoints, 0.0);
      expect(summary.totalCourses, 1);
      expect(summary.totalCreditUnits, closeTo(3, 1e-12));
      expect(summary.totalQualityPoints, 0.0);
      expect(summary.gpa, isNotNull);
      expect(summary.gpa, 0.0);
      expect(summary.formattedGpa, '0.00');
    });

    test('empty course list has no GPA instead of a misleading 0.00', () {
      final GpaSummary summary = GpaCalculator.summarize(const <Course>[]);

      expect(summary.totalCourses, 0);
      expect(summary.totalCreditUnits, 0);
      expect(summary.totalQualityPoints, 0);
      expect(summary.gpa, isNull);
      expect(summary.formattedGpa, isNull);
      expect(summary.hasCourses, isFalse);
      expect(GpaCalculator.calculateGpa(const <Course>[]), isNull);
      expect(GpaSummary.empty.totalCourses, 0);
      expect(GpaSummary.empty.gpa, isNull);
    });

    test('all A grades produce a perfect 5.00 GPA rounded to two decimals', () {
      const List<Course> courses = [
        Course(courseName: 'CSC301', creditUnit: 3, grade: Grade.a),
        Course(courseName: 'CSC302', creditUnit: 2, grade: Grade.a),
      ];

      final GpaSummary summary = GpaCalculator.summarize(courses);

      expect(summary.gpa, closeTo(GpaCalculator.maximumGpa, 1e-12));
      expect(summary.formattedGpa, '5.00');
    });

    test('supports decimal credit units with double precision', () {
      const List<Course> courses = [
        Course(courseName: 'SEM101', creditUnit: 1.5, grade: Grade.b),
        Course(courseName: 'LAB102', creditUnit: 2.5, grade: Grade.c),
      ];

      final GpaSummary summary = GpaCalculator.summarize(courses);

      expect(summary.totalCreditUnits, closeTo(4, 1e-12));
      expect(summary.totalQualityPoints, closeTo(6 + 7.5, 1e-12));
      expect(summary.gpa!, closeTo(13.5 / 4, 1e-12));
      expect(summary.formattedGpa, '3.38');
    });

    test('GPA updates after adding courses', () {
      final List<Course> courses = <Course>[
        const Course(courseName: 'CSC301', creditUnit: 3, grade: Grade.a),
      ];
      expect(GpaCalculator.calculateGpa(courses)!, closeTo(5.0, 1e-12));

      courses.add(
        const Course(courseName: 'MTH302', creditUnit: 2, grade: Grade.b),
      );
      final GpaSummary afterSecond = GpaCalculator.summarize(courses);
      expect(afterSecond.totalCourses, 2);
      expect(afterSecond.totalCreditUnits, closeTo(5, 1e-12));
      expect(afterSecond.totalQualityPoints, closeTo(23, 1e-12));
      expect(afterSecond.gpa!, closeTo(4.60, 1e-9));

      courses.add(
        const Course(courseName: 'GST101', creditUnit: 1, grade: Grade.c),
      );
      final GpaSummary afterThird = GpaCalculator.summarize(courses);
      expect(afterThird.totalCourses, 3);
      expect(afterThird.totalCreditUnits, closeTo(6, 1e-12));
      expect(afterThird.totalQualityPoints, closeTo(26, 1e-12));
      expect(afterThird.gpa!, closeTo(26 / 6, 1e-12));
      expect(afterThird.formattedGpa, '4.33');
    });

    test(
      'GPA updates after removing courses and clears when all are removed',
      () {
        final List<Course> courses = <Course>[
          const Course(courseName: 'CSC301', creditUnit: 3, grade: Grade.a),
          const Course(courseName: 'MTH302', creditUnit: 2, grade: Grade.b),
        ];
        expect(GpaCalculator.calculateGpa(courses)!, closeTo(4.60, 1e-9));

        // Remove only the selected MTH302 course.
        courses.removeAt(1);
        final GpaSummary afterRemove = GpaCalculator.summarize(courses);
        expect(afterRemove.totalCourses, 1);
        expect(afterRemove.totalCreditUnits, closeTo(3, 1e-12));
        expect(afterRemove.totalQualityPoints, closeTo(15, 1e-12));
        expect(afterRemove.gpa!, closeTo(5.0, 1e-12));
        expect(afterRemove.formattedGpa, '5.00');

        courses.removeAt(0);
        final GpaSummary empty = GpaCalculator.summarize(courses);
        expect(empty.totalCourses, 0);
        expect(empty.totalCreditUnits, 0);
        expect(empty.totalQualityPoints, 0);
        expect(empty.gpa, isNull);
      },
    );
  });

  group('Credit unit validation and rejection', () {
    test('rejects empty and non-numeric credit units', () {
      for (final String? raw in [null, '', '   ']) {
        expect(GpaCalculator.validateCreditUnit(raw), 'Enter a credit unit.');
      }
      for (final String raw in ['abc', '3 units', '1,5', '--2']) {
        expect(
          GpaCalculator.validateCreditUnit(raw),
          'Enter a valid number for the credit unit.',
          reason: 'Expected "$raw" to be rejected.',
        );
      }
    });

    test('rejects zero and negative credit units', () {
      for (final String raw in ['0', '0.0', '-0.0']) {
        expect(
          GpaCalculator.validateCreditUnit(raw),
          'Credit unit must be greater than zero.',
        );
      }
      for (final String raw in ['-1', '-0.5', '-100']) {
        expect(
          GpaCalculator.validateCreditUnit(raw),
          'Credit unit cannot be negative.',
        );
      }
    });

    test('rejects NaN, Infinity and overflowing credit units', () {
      for (final String raw in ['NaN', 'Infinity', '-Infinity', '1e999']) {
        expect(
          GpaCalculator.validateCreditUnit(raw),
          'Enter a finite credit unit.',
          reason: 'Expected "$raw" to be rejected.',
        );
      }
    });

    test('rejects unrealistically large credit units safely', () {
      for (final String raw in ['100.5', '101', '1e6']) {
        expect(
          GpaCalculator.validateCreditUnit(raw),
          'Credit unit is too large (maximum 100).',
        );
      }
    });

    test('accepts positive finite credit units within the safety limit', () {
      for (final String raw in ['1', '2', '3', '4', '5', '2.5', '100']) {
        expect(
          GpaCalculator.validateCreditUnit(' $raw '),
          isNull,
          reason: 'Expected "$raw" to be accepted.',
        );
      }
      expect(GpaCalculator.parseCreditUnit(' 3 '), 3.0);
      expect(GpaCalculator.parseCreditUnit('2.5'), 2.5);
    });

    test('parseCreditUnit throws GpaException for invalid values', () {
      expect(
        () => GpaCalculator.parseCreditUnit(''),
        throwsA(isA<GpaException>()),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('abc'),
        throwsA(isA<GpaException>()),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('-3'),
        throwsA(
          isA<GpaException>().having(
            (GpaException e) => e.message,
            'message',
            'Credit unit cannot be negative.',
          ),
        ),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('0'),
        throwsA(
          isA<GpaException>().having(
            (GpaException e) => e.message,
            'message',
            'Credit unit must be greater than zero.',
          ),
        ),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('NaN'),
        throwsA(isA<GpaException>()),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('Infinity'),
        throwsA(isA<GpaException>()),
      );
      expect(
        () => GpaCalculator.parseCreditUnit('1000'),
        throwsA(isA<GpaException>()),
      );
    });

    test('summarize rejects invalid or negative course credit units', () {
      for (final double invalid in [-3, 0, double.nan, double.infinity]) {
        expect(
          () => GpaCalculator.summarize([
            Course(courseName: 'CSC301', creditUnit: invalid, grade: Grade.a),
          ]),
          throwsA(isA<GpaException>()),
          reason: 'Expected credit $invalid to be rejected.',
        );
      }
      expect(
        () => GpaCalculator.summarize([
          const Course(courseName: 'CSC301', creditUnit: 101, grade: Grade.a),
        ]),
        throwsA(
          isA<GpaException>().having(
            (GpaException e) => e.message,
            'message',
            contains('too large'),
          ),
        ),
      );
    });
  });

  group('Course name validation and rejection', () {
    test('rejects empty and whitespace-only course names', () {
      for (final String? raw in [null, '', '   ', '\t\n']) {
        expect(
          GpaCalculator.validateCourseName(raw),
          'Enter a course code or course name.',
        );
      }
    });

    test('accepts course codes and names with text', () {
      for (final String raw in ['CSC301', 'MTH302', 'Software Engineering']) {
        expect(GpaCalculator.validateCourseName(raw), isNull);
      }
    });

    test('summarize rejects a course with an empty name', () {
      expect(
        () => GpaCalculator.summarize([
          const Course(courseName: '   ', creditUnit: 3, grade: Grade.a),
        ]),
        throwsA(
          isA<GpaException>().having(
            (GpaException e) => e.message,
            'message',
            'Course name cannot be empty.',
          ),
        ),
      );
    });
  });
}
