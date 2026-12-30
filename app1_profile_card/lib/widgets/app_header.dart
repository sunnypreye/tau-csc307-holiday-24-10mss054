import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:app1_profile_card/widgets/tau_brand_mark.dart';
import 'package:material_ui/material_ui.dart';

/// Branded top app bar showing the TAU mark, app name and institution.
class StudentAppHeader extends StatelessWidget implements PreferredSizeWidget {
  const StudentAppHeader({super.key, required this.institution});

  /// Institution name shown beneath the app title.
  final String institution;

  static const double _toolbarHeight = 68;
  static const double _accentHeight = 3;

  @override
  Size get preferredSize => const Size.fromHeight(_toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AppBar(
      toolbarHeight: _toolbarHeight,
      backgroundColor: theme.scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 20,
      title: Row(
        children: [
          const TauBrandMark(size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Student Digital ID',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  institution.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.textTheme.bodyMedium?.color,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      flexibleSpace: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: _accentHeight,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryDark,
                AppColors.primary,
                AppColors.primaryBright,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
