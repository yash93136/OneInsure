import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const OneInsureApp());
}

class OneInsureApp extends StatelessWidget {
  const OneInsureApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds the whole MaterialApp whenever ThemeController.mode changes —
    // e.g. when the user flips the Appearance toggle on the Profile screen.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.mode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'OneInsure',
          debugShowCheckedModeBanner: false,
          themeMode: themeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: const WelcomeScreen(),
        );
      },
    );
  }
}
