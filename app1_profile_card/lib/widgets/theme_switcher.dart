import 'package:app1_profile_card/theme/theme_controller.dart';
import 'package:app1_profile_card/widgets/icon_badge.dart';
import 'package:material_ui/material_ui.dart';

/// Appearance control that switches the whole application between the light
/// and dark themes.
///
/// The [Switch] reflects the theme that is currently visible, so it also stays
/// accurate while the app is still following the device brightness. Sun and
/// moon icons on either side of the switch show which way toggling moves the
/// theme, and the active mode is written out as text.
class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  /// Key on the [Switch] so tests and tooling can locate the control.
  static const Key switchKey = Key('theme-mode-switch');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final controller = ThemeControllerScope.of(context);

    final secondary = theme.textTheme.bodyMedium?.color;
    final activeIconColor = colors.primary;
    final inactiveIconColor = secondary;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 9, 10, 9),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          IconBadge(
            icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
            size: 36,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Appearance', style: theme.textTheme.labelMedium),
                const SizedBox(height: 1),
                Text(
                  isDark ? 'Dark mode' : 'Light mode',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.light_mode_outlined,
            size: 18,
            color: isDark ? inactiveIconColor : activeIconColor,
          ),
          Semantics(
            label: 'Dark mode switch',
            toggled: isDark,
            enabled: true,
            onTap: () => controller.setDarkMode(!isDark),
            child: ExcludeSemantics(
              child: Switch(
                key: switchKey,
                value: isDark,
                onChanged: controller.setDarkMode,
              ),
            ),
          ),
          Icon(
            Icons.dark_mode_outlined,
            size: 18,
            color: isDark ? activeIconColor : inactiveIconColor,
          ),
        ],
      ),
    );
  }
}
