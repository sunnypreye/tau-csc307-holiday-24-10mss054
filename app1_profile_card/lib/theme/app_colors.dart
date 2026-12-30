import 'package:material_ui/material_ui.dart';

/// Brand colours for the Student Digital ID application.
///
/// The palette follows Thomas Adewumi University's professional blue-and-white
/// direction. Surfaces for both light and dark mode live here so the theme can
/// switch modes without touching individual screens.
abstract final class AppColors {
  // Brand blues.
  static const Color primary = Color(0xFF0B4DA2);
  static const Color primaryBright = Color(0xFF2E7BE6);
  static const Color primaryDark = Color(0xFF08366F);

  // Light mode surfaces.
  static const Color lightBackground = Color(0xFFF4F8FD);
  static const Color lightBackgroundAlt = Color(0xFFE7F0FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOutline = Color(0xFFDCE6F2);

  // Dark mode surfaces.
  static const Color darkBackground = Color(0xFF0A1424);
  static const Color darkBackgroundAlt = Color(0xFF0E1D33);
  static const Color darkSurface = Color(0xFF121F33);
  static const Color darkOutline = Color(0xFF243650);

  // Text colours.
  static const Color textPrimary = Color(0xFF0F1B2D);
  static const Color textSecondary = Color(0xFF52627A);
  static const Color darkTextPrimary = Color(0xFFF3F7FC);
  static const Color darkTextSecondary = Color(0xFFA9B8CE);
}
