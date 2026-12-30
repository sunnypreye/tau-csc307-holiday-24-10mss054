import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/screens/profile_screen.dart';
import 'package:app1_profile_card/theme/app_theme.dart';
import 'package:app1_profile_card/theme/theme_controller.dart';
import 'package:material_ui/material_ui.dart';

/// Entry point of the Student Digital ID & Profile Card application.
void main() {
  runApp(const StudentIdApp());
}

/// Root widget that configures application naming, theming and the
/// user-controlled light/dark theme mode.
class StudentIdApp extends StatefulWidget {
  const StudentIdApp({
    super.key,
    this.student = Student.current,
    this.themeController,
  });

  /// Student shown on the profile screen. Defaults to [Student.current].
  final Student student;

  /// Optional external theme controller (useful in tests). When omitted the
  /// app creates and owns its own controller.
  final ThemeController? themeController;

  @override
  State<StudentIdApp> createState() => _StudentIdAppState();
}

class _StudentIdAppState extends State<StudentIdApp> {
  late final ThemeController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.themeController == null;
    _controller = widget.themeController ?? ThemeController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeControllerScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'Student Digital ID',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: _controller.themeMode,
            home: ProfileScreen(student: widget.student),
          );
        },
      ),
    );
  }
}
