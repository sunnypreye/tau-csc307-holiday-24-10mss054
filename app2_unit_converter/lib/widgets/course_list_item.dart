import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../theme/app_colors.dart';
import '../utils/number_formatter.dart';

/// One row in the CGPA course list.
///
/// Shows the course name, credit unit, grade, grade point and quality points,
/// plus a remove action for that specific course.
class CourseListItem extends StatelessWidget {
  const CourseListItem({
    super.key,
    required this.course,
    required this.onRemove,
    this.removeButtonKey,
  });

  final Course course;
  final VoidCallback onRemove;

  /// Optional key for the remove button so tests can target it reliably.
  final Key? removeButtonKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    course.courseName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      height: 1.25,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                key: removeButtonKey,
                tooltip: 'Remove ${course.courseName}',
                onPressed: onRemove,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.errorSoft,
                  foregroundColor: AppColors.error,
                  minimumSize: const Size(40, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.delete_outline_rounded, size: 21),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Wrap(
              spacing: 18,
              runSpacing: 8,
              children: [
                _CourseStat(
                  label: 'Credit unit',
                  value: formatNumber(course.creditUnit),
                ),
                _CourseStat(label: 'Grade', value: course.grade.label),
                _CourseStat(
                  label: 'Grade point',
                  value: formatNumber(course.gradePoint),
                ),
                _CourseStat(
                  label: 'Quality points',
                  value: formatNumber(course.qualityPoints),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseStat extends StatelessWidget {
  const _CourseStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}
