import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../theme/app_colors.dart';
import '../utils/gpa_calculator.dart';
import '../widgets/app_card.dart';
import '../widgets/cgpa_summary_card.dart';
import '../widgets/course_input_form.dart';
import '../widgets/course_list_item.dart';
import '../widgets/info_note.dart';

/// Session 2 feature: Quick CGPA Calculator.
///
/// The screen owns the added [Course] list. Adding or removing a course
/// updates the list and recalculates the totals and GPA in the same `setState`
/// so the summary is never stale. It only calculates the GPA for the courses
/// entered on this screen.
class CgpaCalculatorScreen extends StatefulWidget {
  const CgpaCalculatorScreen({super.key});

  @override
  State<CgpaCalculatorScreen> createState() => _CgpaCalculatorScreenState();
}

class _CgpaCalculatorScreenState extends State<CgpaCalculatorScreen>
    with AutomaticKeepAliveClientMixin<CgpaCalculatorScreen> {
  final List<Course> _courses = <Course>[];

  // Keep entered courses when the user switches to the Unit Converter tab.
  @override
  bool get wantKeepAlive => true;

  void _handleCourseAdded(Course course) {
    setState(() => _courses.add(course));
  }

  void _handleRemoveCourse(int index) {
    if (index < 0 || index >= _courses.length) {
      return;
    }
    setState(() => _courses.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final GpaSummary summary = GpaCalculator.summarize(_courses);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double horizontalPadding = constraints.maxWidth >= 700 ? 32 : 16;

        return ListView(
          key: const PageStorageKey<String>('cgpaCalculatorList'),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            28,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Quick CGPA Calculator',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Add your courses to calculate your GPA on the 5.00 '
                      'scale.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    AppCard(
                      child: CourseInputForm(onCourseAdded: _handleCourseAdded),
                    ),
                    const SizedBox(height: 16),
                    CgpaSummaryCard(summary: summary),
                    const SizedBox(height: 16),
                    AppCard(
                      key: const Key('courseListCard'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _CourseListHeading(count: _courses.length),
                          const SizedBox(height: 16),
                          if (_courses.isEmpty)
                            const _EmptyCourseList()
                          else
                            _CourseList(
                              courses: _courses,
                              onRemove: _handleRemoveCourse,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    const InfoNote(
                      message:
                          'This is the GPA for the courses entered on this '
                          'screen, not a historical CGPA. Nigerian five-point '
                          'scale: A = 5, B = 4, C = 3, D = 2, E = 1, F = 0.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CourseListHeading extends StatelessWidget {
  const _CourseListHeading({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.format_list_bulleted_rounded,
            color: AppColors.primary,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Course list',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 2),
              Text(
                count == 0
                    ? 'Your added courses will appear here.'
                    : 'Review or remove the courses you entered.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        if (count > 0) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '$count ${count == 1 ? 'course' : 'courses'}',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _EmptyCourseList extends StatelessWidget {
  const _EmptyCourseList();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('courseListEmptyState'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.library_add_check_outlined,
              color: AppColors.muted,
              size: 22,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'No courses added yet',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontSize: 14.5),
          ),
          const SizedBox(height: 4),
          Text(
            'Enter a course above and tap Add Course to build your list.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _CourseList extends StatelessWidget {
  const _CourseList({required this.courses, required this.onRemove});

  final List<Course> courses;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    // The outer screen ListView handles page scrolling; this ListView lays out
    // the course rows and grows with its content.
    return ListView.separated(
      key: const Key('courseList'),
      shrinkWrap: true,
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: courses.length,
      separatorBuilder: (BuildContext context, int index) {
        return const SizedBox(height: 10);
      },
      itemBuilder: (BuildContext context, int index) {
        final Course course = courses[index];
        return CourseListItem(
          key: Key('courseItem-$index'),
          removeButtonKey: Key('removeCourseButton-$index'),
          course: course,
          onRemove: () => onRemove(index),
        );
      },
    );
  }
}
