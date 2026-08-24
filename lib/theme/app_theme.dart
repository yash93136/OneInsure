import 'package:flutter/material.dart';

/// OneInsure app themes.
/// Dark theme -> Amber/Orange accent
/// Light theme -> Indigo/Purple accent (matches product screenshots)
class AppTheme {
  AppTheme._();

  // ---- Dark theme colors ----
  static const Color darkBg = Color(0xFF0B0F1E);
  static const Color darkCard = Color(0xFF16192B);
  static const Color darkCardBorder = Color(0xFF2A2F45);
  static const Color darkAccent = Color(0xFFF5A623); // orange
  static const Color darkAccentDim = Color(0xFF8A6A1F);
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFF9AA0B4);
  static const Color darkChipBg = Color(0xFF1E2236);

  // ---- Light theme colors ----
  static const Color lightBg = Color(0xFFF3F3FB);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardBorder = Color(0xFFE1E0F0);
  static const Color lightAccent = Color(0xFF6C63F0); // indigo/purple
  static const Color lightAccentDim = Color(0xFFEDEBFC);
  static const Color lightTextPrimary = Color(0xFF161A2E);
  static const Color lightTextSecondary = Color(0xFF6E7180);
  static const Color lightChipBg = Color(0xFFECEBF7);

  static const Color success = Color(0xFF22C55E);
  static const Color successBg = Color(0xFFE3FBEA);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBg = Color(0xFFFCEFDC);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerBg = Color(0xFFFDE9E9);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      fontFamily: 'Poppins',
      colorScheme: const ColorScheme.dark(
        primary: darkAccent,
        surface: darkCard,
        onSurface: darkTextPrimary,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: darkTextPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 30,
        ),
        bodyMedium: TextStyle(color: darkTextSecondary, fontSize: 15),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBg,
      fontFamily: 'Poppins',
      colorScheme: const ColorScheme.light(
        primary: lightAccent,
        surface: lightCard,
        onSurface: lightTextPrimary,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: lightTextPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 30,
        ),
        bodyMedium: TextStyle(color: lightTextSecondary, fontSize: 15),
      ),
    );
  }
}

extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get bg => isDark ? AppTheme.darkBg : AppTheme.lightBg;
  Color get card => isDark ? AppTheme.darkCard : AppTheme.lightCard;
  Color get cardBorder =>
      isDark ? AppTheme.darkCardBorder : AppTheme.lightCardBorder;
  Color get accent => isDark ? AppTheme.darkAccent : AppTheme.lightAccent;
  Color get accentDim =>
      isDark ? AppTheme.darkAccentDim : AppTheme.lightAccentDim;
  Color get chipBg => isDark ? AppTheme.darkChipBg : AppTheme.lightChipBg;
  Color get textPrimary =>
      isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary;
  Color get textSecondary =>
      isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary;

  /// Text/icon color that sits well on top of [accent].
  Color get onAccent => isDark ? Colors.black : Colors.white;
}