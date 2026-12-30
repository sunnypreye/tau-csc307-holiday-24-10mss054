import 'package:material_ui/material_ui.dart';

/// Central colour palette for the Smart Unit & CGPA Calculator.
///
/// Keeping colours in one place keeps the blue/white visual language
/// consistent across every screen and widget.
abstract final class AppColors {
  static const Color primary = Color(0xFF1A56DB);
  static const Color primaryDark = Color(0xFF0F3EA8);
  static const Color primarySoft = Color(0xFFEAF1FF);

  static const Color background = Color(0xFFF4F7FB);
  static const Color surface = Colors.white;
  static const Color fieldFill = Color(0xFFF8FAFC);
  static const Color tabTrack = Color(0xFFEEF3FA);

  static const Color ink = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color muted = Color(0xFF64748B);
  static const Color hint = Color(0xFF94A3B8);
  static const Color border = Color(0xFFDCE4F0);

  static const Color error = Color(0xFFDC2626);
  static const Color errorSoft = Color(0xFFFEF2F2);

  static const Color noticeInk = Color(0xFF92400E);
  static const Color noticeSoft = Color(0xFFFFF8E7);
  static const Color noticeBorder = Color(0xFFFDE68A);

  static const Color shadow = Color(0x140F172A);
}
