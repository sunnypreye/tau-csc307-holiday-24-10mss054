import 'package:material_ui/material_ui.dart';

/// Holds the app's light/dark theme preference.
///
/// The app starts in [ThemeMode.system], so the first frame matches the
/// device appearance. As soon as the user moves the theme switch, the
/// controller stores an explicit [ThemeMode.light] or [ThemeMode.dark] mode
/// and the whole interface rebuilds with that theme.
class ThemeController extends ChangeNotifier {
  ThemeController({ThemeMode initialThemeMode = ThemeMode.system})
    : _themeMode = initialThemeMode;

  ThemeMode _themeMode;

  /// Theme mode currently applied to the application.
  ThemeMode get themeMode => _themeMode;

  /// Whether the user has chosen a theme manually instead of following the
  /// device setting.
  bool get hasManualPreference => _themeMode != ThemeMode.system;

  /// Applies an explicit [ThemeMode] and notifies listeners when it changes.
  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) {
      return;
    }
    _themeMode = mode;
    notifyListeners();
  }

  /// Switches to [ThemeMode.dark] when [isDark] is `true`, otherwise to
  /// [ThemeMode.light].
  void setDarkMode(bool isDark) {
    setThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}

/// Makes a [ThemeController] available to the widgets below it.
class ThemeControllerScope extends InheritedNotifier<ThemeController> {
  const ThemeControllerScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Returns the nearest [ThemeController] and rebuilds the caller when the
  /// theme mode changes.
  static ThemeController of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<ThemeControllerScope>();
    assert(
      scope != null,
      'No ThemeControllerScope found above this widget. '
      'Wrap the app in a ThemeControllerScope.',
    );
    return scope!.notifier!;
  }
}
