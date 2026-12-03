import 'package:flutter/material.dart';

class SenalVialTheme {
  static const Color navy = Color(0xFF173B63);
  static const Color teal = Color(0xFF19B7A5);
  static const Color amber = Color(0xFFF2A541);
  static const Color background = Color(0xFFEAF1F7);

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: navy,
      primary: navy,
      secondary: teal,
      tertiary: amber,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      filled: true,
      fillColor: Colors.white,
    ),
  );
}
