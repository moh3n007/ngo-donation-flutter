import 'package:flutter/material.dart';

import 'app_theme_data.dart';

abstract final class LightTheme {
  static ThemeData get data {
    final colorScheme = ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: const Color(0xFF1565C0),
    );
    return AppThemeData.build(
      brightness: Brightness.light,
      colorScheme: colorScheme,
    );
  }
}
