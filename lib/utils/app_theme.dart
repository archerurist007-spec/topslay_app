// app_theme.dart
import 'package:flutter/material.dart';

ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0078E7),
    ),
    cardTheme: const CardTheme(),
    dialogTheme: const DialogTheme(),
    // Исправим использование устаревших свойств
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(
          Colors.blue,
        ),
      ),
    ),
  );
}
