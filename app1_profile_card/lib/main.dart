import 'package:app1_profile_card/screens/foundation_screen.dart';
import 'package:app1_profile_card/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Entry point of the Student Digital ID & Profile Card application.
void main() {
  runApp(const StudentIdApp());
}

/// Root widget that configures application naming and theming.
///
/// Both light and dark themes are wired in from the start; Session 3 only
/// needs to add the user control that chooses between them.
class StudentIdApp extends StatelessWidget {
  const StudentIdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Digital ID',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const FoundationScreen(),
    );
  }
}
