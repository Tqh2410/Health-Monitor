import 'package:flutter/material.dart';

enum ThemeModeOption { system, light, dark }

class ThemeController extends ChangeNotifier {
  ThemeModeOption _mode = ThemeModeOption.system;

  ThemeModeOption get mode => _mode;

  ThemeMode get themeMode {
    switch (_mode) {
      case ThemeModeOption.light:
        return ThemeMode.light;
      case ThemeModeOption.dark:
        return ThemeMode.dark;
      case ThemeModeOption.system:
      default:
        return ThemeMode.system;
    }
  }

  void setMode(ThemeModeOption mode) {
    _mode = mode;
    notifyListeners();
  }
}
