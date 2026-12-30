import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Rounded "TAU" monogram that anchors the app's university branding.
class TauBrandMark extends StatelessWidget {
  const TauBrandMark({super.key, this.size = 64, this.onBrand = false});

  /// Width and height of the mark in logical pixels.
  final double size;

  /// Renders a light, translucent version for use on blue brand surfaces.
  final bool onBrand;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(size * 0.3)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: onBrand
              ? [
                  Colors.white.withValues(alpha: 0.30),
                  Colors.white.withValues(alpha: 0.10),
                ]
              : isDark
              ? const [AppColors.primaryBright, AppColors.primary]
              : const [AppColors.primary, AppColors.primaryDark],
        ),
        border: onBrand
            ? Border.all(color: Colors.white.withValues(alpha: 0.35))
            : null,
        boxShadow: onBrand
            ? null
            : [
                BoxShadow(
                  color: AppColors.primary.withValues(
                    alpha: isDark ? 0.45 : 0.28,
                  ),
                  blurRadius: size * 0.35,
                  offset: Offset(0, size * 0.12),
                ),
              ],
      ),
      child: Text(
        'TAU',
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.3,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
