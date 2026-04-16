import 'package:flutter/material.dart';

abstract final class DarkTheme {
  static ThemeData get data => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: const Color(0xFF90CAF9),
        ),
      );
}
