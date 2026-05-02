import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF534AB7);
  static const Color primaryLight = Color(0xFFEEEDFE);
  static const Color primaryDark = Color(0xFF3C3489);
  static const Color danger = Color(0xFFE24B4A);
  static const Color success = Color(0xFF0F6E56);
  static const Color warning = Color(0xFFBA7517);
  static const Color surface = Color(0xFFF8F7FF);
  static const Color cardBg = Colors.white;

  static const Map<int, Color> chapterColors = {
    1: Color(0xFF0F6E56),
    2: Color(0xFF534AB7),
    21: Color(0xFF534AB7),
    3: Color(0xFF185FA5),
    4: Color(0xFF0F6E56),
    5: Color(0xFFBA7517),
    6: Color(0xFF993C1D),
    7: Color(0xFF185FA5),
    8: Color(0xFFBA7517),
  };

  static Color chapterColor(int chapterNumber) =>
      chapterColors[chapterNumber] ?? primary;

  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
    );
    return base.copyWith(
      textTheme: GoogleFonts.notoSansJpTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: const CardThemeData(
        color: cardBg,
        elevation: 2,
        margin: EdgeInsets.zero,
      ),
    );
  }
}
