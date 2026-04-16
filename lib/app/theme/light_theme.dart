import 'package:flutter/material.dart';

abstract final class LightTheme {
  static ThemeData get data => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.light,
          seedColor: const Color(0xFF1565C0),
        ),
      );
}
