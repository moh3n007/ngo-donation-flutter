import 'package:flutter/material.dart';

import 'app_theme_data.dart';

abstract final class DarkTheme {
  static ThemeData get data {
    final colorScheme = ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color(0xFF90CAF9),
    );
    return AppThemeData.build(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
    );
  }
}
