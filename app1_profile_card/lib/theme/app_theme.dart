import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Theme configuration for the Student Digital ID application.
///
/// Both variants are handed to [MaterialApp]; [ThemeController] decides at
/// runtime whether the app follows the device or uses the mode chosen with the
/// Light/Dark switch.
abstract final class AppTheme {
  /// Corner radius shared by cards across the application.
  static const double cardRadius = 20;

  /// Theme applied in Light Mode.
  static ThemeData light() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          surface: AppColors.lightSurface,
          onSurface: AppColors.textPrimary,
          outlineVariant: AppColors.lightOutline,
        );

    final base = ThemeData(
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: AppColors.lightBackground,
    );

    return base.copyWith(
      textTheme: _textTheme(
        base.textTheme,
        primaryText: AppColors.textPrimary,
        secondaryText: AppColors.textSecondary,
      ),
      appBarTheme: const AppBarThemeData(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shadowColor: AppColors.primaryDark.withValues(alpha: 0.14),
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(cardRadius)),
          side: BorderSide(color: AppColors.lightOutline),
        ),
      ),
    );
  }

  /// Theme applied in Dark Mode.
  static ThemeData dark() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF7FB0FF),
          onPrimary: const Color(0xFF06224A),
          surface: AppColors.darkSurface,
          onSurface: AppColors.darkTextPrimary,
          outlineVariant: AppColors.darkOutline,
        );

    final base = ThemeData(
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: AppColors.darkBackground,
    );

    return base.copyWith(
      textTheme: _textTheme(
        base.textTheme,
        primaryText: AppColors.darkTextPrimary,
        secondaryText: AppColors.darkTextSecondary,
      ),
      appBarTheme: const AppBarThemeData(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(cardRadius)),
          side: BorderSide(color: AppColors.darkOutline),
        ),
      ),
    );
  }

  /// Applies the shared typography scale on top of the platform text theme.
  static TextTheme _textTheme(
    TextTheme base, {
    required Color primaryText,
    required Color secondaryText,
  }) {
    return base.copyWith(
      headlineMedium: base.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: primaryText,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        color: primaryText,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: primaryText,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      bodyLarge: base.bodyLarge?.copyWith(color: primaryText, height: 1.45),
      bodyMedium: base.bodyMedium?.copyWith(color: secondaryText, height: 1.45),
      bodySmall: base.bodySmall?.copyWith(color: secondaryText, height: 1.4),
      labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      labelMedium: base.labelMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: secondaryText,
      ),
    );
  }
}
