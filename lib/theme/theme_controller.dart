import 'package:flutter/material.dart';

/// App-wide theme controller.
///
/// Any screen can read/change the current [ThemeMode] through this
/// single ValueNotifier — that's what lets the "Appearance" toggle on the
/// Profile screen (or any other screen) actually switch dark/light mode
/// for the WHOLE app, not just repaint its own local UI.
class ThemeController {
  ThemeController._();

  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.dark);

  static void setMode(ThemeMode newMode) {
    mode.value = newMode;
  }

  static void toggle() {
    mode.value = mode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}
