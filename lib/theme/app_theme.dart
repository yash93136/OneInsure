import 'package:flutter/material.dart';
import 'package:oneinsure/widgets/appcolor.dart';

class AppTheme {
  AppTheme._();

  // DARK THEME

  static const Color darkBg = Color(0xFF0B0F1E);
  static const Color darkCard = Color(0xFF16192B);
  static const Color darkCardBorder = Color(0xFF2A2F45);

  static const Color darkAccent = Color(0xFFF5A623);
  static const Color darkAccentDim = Color(0xFF8A6A1F);

  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFF9AA0B4);

  static const Color darkChipBg = Color(0xFF1E2236);

  // LIGHT THEME

  static const Color lightBg = Color(0xFFF3F3FB);
  static const Color lightCard = Colors.white;
  static const Color lightCardBorder = Color(0xFFE1E0F0);

  static const Color lightAccent = Color(0xFF6C63F0);
  static const Color lightAccentDim = Color(0xFFEDEBFC);

  static const Color lightTextPrimary = Color(0xFF161A2E);
  static const Color lightTextSecondary = Color(0xFF6E7180);

  static const Color lightChipBg = Color(0xFFECEBF7);

  // COMMON COLORS

  static const Color success = Color(0xFF22C55E);
  static const Color successBg = Color(0xFFE3FBEA);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBg = Color(0xFFFCEFDC);

  static const Color danger = Color(0xFFEF4444);
  static const Color dangerBg = Color(0xFFFDE9E9);

  // DARK THEME

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      scaffoldBackgroundColor: darkBg,

      fontFamily: 'Poppins',

      colorScheme: const ColorScheme.dark(
        primary: darkAccent,
        onPrimary: Colors.black,

        secondary: darkAccent,
        onSecondary: Colors.black,

        surface: darkCard,
        onSurface: darkTextPrimary,

        error: danger,
        onError: Colors.white,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: darkTextPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: darkCardBorder, width: 1),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkCard,
        hintStyle: const TextStyle(color: darkTextSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: darkCardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: darkCardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: darkAccent, width: 1.5),
        ),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: darkTextPrimary,
          fontWeight: FontWeight.w800,
        ),
        headlineMedium: TextStyle(
          color: darkTextPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 30,
        ),
        titleLarge: TextStyle(
          color: darkTextPrimary,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: darkTextPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: darkTextPrimary),
        bodyMedium: TextStyle(color: darkTextSecondary, fontSize: 15),
        bodySmall: TextStyle(color: darkTextSecondary),
      ),
    );
  }

  // LIGHT THEME

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      scaffoldBackgroundColor: lightBg,

      fontFamily: 'Poppins',

      colorScheme: const ColorScheme.light(
        primary: lightAccent,
        onPrimary: Colors.white,

        secondary: lightAccent,
        onSecondary: Colors.white,

        surface: lightCard,
        onSurface: lightTextPrimary,

        error: danger,
        onError: Colors.white,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: lightBg,
        foregroundColor: lightTextPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: lightCardBorder, width: 1),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightCard,
        hintStyle: const TextStyle(color: lightTextSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightCardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightCardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightAccent, width: 1.5),
        ),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: lightTextPrimary,
          fontWeight: FontWeight.w800,
        ),
        headlineMedium: TextStyle(
          color: lightTextPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 30,
        ),
        titleLarge: TextStyle(
          color: lightTextPrimary,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: lightTextPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: lightTextPrimary),
        bodyMedium: TextStyle(color: lightTextSecondary, fontSize: 15),
        bodySmall: TextStyle(color: lightTextSecondary),
      ),
    );
  }
}

// CONTEXT EXTENSIONS

extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get bg => isDark ? AppTheme.darkBg : AppTheme.lightBg;

  Color get card => isDark ? AppTheme.darkCard : AppTheme.lightCard;

  Color get cardBorder =>
      isDark ? AppTheme.darkCardBorder : AppTheme.lightCardBorder;

  Color get accent => isDark ? AppTheme.darkAccent : AppTheme.darkAccent;

  Color get accentDim =>
      isDark ? AppTheme.darkAccentDim : AppTheme.lightAccentDim;

  Color get chipBg => isDark ? AppTheme.darkChipBg : AppTheme.lightChipBg;

  Color get textPrimary =>
      isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary;

  Color get textSecondary =>
      isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary;

  Color get onAccent => isDark ? AppColors.white : AppColors.black;

  Color get success => AppTheme.success;

  Color get successBg => AppTheme.successBg;

  Color get warning => AppTheme.warning;

  Color get warningBg => AppTheme.warningBg;

  Color get danger => AppTheme.danger;

  Color get dangerBg => AppTheme.dangerBg;
}
