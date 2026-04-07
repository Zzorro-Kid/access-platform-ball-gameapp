import 'dart:ui' show Color;
import 'package:flutter/material.dart';

class AppTheme {
  static const int gameDuration = 60;
  static const double ballSpawnInterval = 1.5;
  static const int maxBalls = 5;
  static const double ballRadius = 20.0;
  static const double playerHeight = 20.0;
  static const double playerBottomOffset = 60.0;
  static const double minPlayerWidth = 60.0;
  static const double maxPlayerWidth = 150.0;
  static const double playerWidthRatio = 0.25;

  static const double timerTopOffset = 40.0;
  static const double timerFontSize = 24.0;
  static const Color timerColor = Colors.white;

  static const double playerCornerRadius = 10.0;
  static const Color playerColor = Colors.blueAccent;
  static const double scoreFontSize = 14.0;

  static const Color backgroundDark = Color(0xFF0D0D1A);
  static const Color backgroundLight = Color(0xFF1A1A2E);

  static const List<Color> ballColors = [
    Color(0xFFE53935),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFB8C00),
    Color(0xFF8E24AA),
    Color(0xFF00ACC1),
    Color(0xFFFFB300),
    Color(0xFF6D4C41),
  ];

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0D0D1A),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF6C63FF),
      secondary: Color(0xFF03DAC6),
      surface: Color(0xFF1A1A2E),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
