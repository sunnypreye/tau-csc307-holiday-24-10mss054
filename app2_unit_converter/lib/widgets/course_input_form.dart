import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../theme/app_colors.dart';
import '../utils/gpa_calculator.dart';

/// Form card content for entering one course and adding it to the list.
///
/// The widget owns its [TextEditingController]s and form state, and reports a
/// validated [Course] through [onCourseAdded]. The screen owns the course
/// list so the GPA summary and list update together.
class CourseInputForm extends StatefulWidget {
  const CourseInputForm({super.key, required this.onCourseAdded});

  /// Called after the form validates and a [Course] has been created.
  final ValueChanged<Course> onCourseAdded;

  @override
  State<CourseInputForm> createState() => _CourseInputFormState();
}

class _CourseInputFormState extends State<CourseInputForm> {
  // Replaced after each successful add so the fields start from a genuinely
  // fresh state. Calling FormState.reset() on controlled TextFormFields would
  // restore the text captured when they were last built into the field value,
  // which would validate stale text after the controllers are cleared.
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Created once with the State and disposed below; never recreated on rebuild.
  final TextEditingController _courseNameController = TextEditingController();
  final TextEditingController _creditUnitController = TextEditingController();

  Grade? _selectedGrade;

  // Validation starts only after the first Add Course attempt so untouched
  // fields are not flagged while the user is still filling the form. Once an
  // attempt has been made, errors update live as the user corrects them.
  bool _hasAttemptedSubmit = false;

  @override
  void dispose() {
    _courseNameController.dispose();
    _creditUnitController.dispose();
    super.dispose();
  }

  void _handleAddCourse() {
    FocusManager.instance.primaryFocus?.unfocus();

    if (!_hasAttemptedSubmit) {
      setState(() => _hasAttemptedSubmit = true);
    }
    final bool isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    final Grade? grade = _selectedGrade;
    if (grade == null) {
      // The grade dropdown validator already reports this; guard defensively.
      return;
    }

    final Course course;
    try {
      course = Course(
        courseName: _courseNameController.text.trim(),
        creditUnit: GpaCalculator.parseCreditUnit(_creditUnitController.text),
        grade: grade,
      );
    } on GpaException catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error.message)));
      return;
    }

    widget.onCourseAdded(course);

    // Reset the form for the next entry. The controllers are cleared rather
    // than recreated, the grade returns to its unselected state, and a new
    // form key discards the old field state.
    _courseNameController.clear();
    _creditUnitController.clear();
    setState(() {
      _selectedGrade = null;
      _hasAttemptedSubmit = false;
      _formKey = GlobalKey<FormState>();
    });
  }

  void _handleGradeChanged(Grade? grade) {
    setState(() => _selectedGrade = grade);
  }

  @override
  Widget build(BuildContext context) {
    final TextStyle inputStyle = const TextStyle(
      fontSize: 15.5,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    );

    final Widget nameField = TextFormField(
      key: const Key('courseNameField'),
      controller: _courseNameController,
      textCapitalization: TextCapitalization.characters,
      textInputAction: TextInputAction.next,
      validator: GpaCalculator.validateCourseName,
      style: inputStyle,
      decoration: const InputDecoration(
        labelText: 'Course code or name',
        hintText: 'e.g. CSC301',
        prefixIcon: Icon(Icons.menu_book_outlined, size: 20),
      ),
    );

    final Widget creditField = TextFormField(
      key: const Key('creditUnitField'),
      controller: _creditUnitController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.done,
      validator: GpaCalculator.validateCreditUnit,
      onFieldSubmitted: (_) => _handleAddCourse(),
      style: inputStyle,
      decoration: const InputDecoration(
        labelText: 'Credit unit',
        hintText: 'e.g. 3',
        prefixIcon: Icon(Icons.layers_outlined, size: 20),
      ),
    );

    final Widget gradeField = DropdownButtonFormField<Grade>(
      key: const Key('gradeDropdownField'),
      initialValue: _selectedGrade,
      isExpanded: true,
      icon: const Icon(Icons.expand_more_rounded),
      borderRadius: BorderRadius.circular(14),
      dropdownColor: Colors.white,
      style: inputStyle,
      // No hint: without one the field reports itself as empty until a grade is
      // chosen, so the label rests inline like the neighbouring text fields
      // instead of floating above an empty box.
      decoration: const InputDecoration(
        labelText: 'Grade',
        prefixIcon: Icon(Icons.workspace_premium_outlined, size: 20),
      ),
      validator: (Grade? value) {
        return value == null ? 'Select a grade.' : null;
      },
      items: [
        for (final Grade grade in Grade.values)
          DropdownMenuItem<Grade>(
            value: grade,
            child: Text(
              grade.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: _handleGradeChanged,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FormHeading(),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          autovalidateMode: _hasAttemptedSubmit
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              nameField,
              const SizedBox(height: 14),
              LayoutBuilder(
                builder:
                    (BuildContext context, BoxConstraints fieldConstraints) {
                      final bool sideBySide = fieldConstraints.maxWidth >= 340;
                      if (sideBySide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: creditField),
                            const SizedBox(width: 12),
                            Expanded(child: gradeField),
                          ],
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          creditField,
                          const SizedBox(height: 14),
                          gradeField,
                        ],
                      );
                    },
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'A = 5   B = 4   C = 3   D = 2   E = 1   F = 0',
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                key: const Key('addCourseButton'),
                onPressed: _handleAddCourse,
                icon: const Icon(Icons.add_circle_outline_rounded, size: 19),
                label: const Text('Add Course'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FormHeading extends StatelessWidget {
  const _FormHeading();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            Icons.post_add_rounded,
            color: AppColors.primary,
            size: 19,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Course entry',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 2),
              Text(
                'Enter a course, its credit unit and grade.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
