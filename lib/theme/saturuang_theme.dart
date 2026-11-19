import 'package:flutter/material.dart';

abstract final class SatuColors {
  static const mint = Color(0xFFE3F3F0);
  static const navy = Color(0xFF1D3E5D);
  static const coral = Color(0xFFFF605C);
  static const teal = Color(0xFF35BEB4);
  static const cream = Color(0xFFFFEACC);
  static const ink = Color(0xFF292929);
  static const muted = Color(0xFF707070);
  static const white = Color(0xFFFFFFFF);
  static const line = Color(0xFFD9E4E2);
  static const link = Color(0xFF587DBD);
}

abstract final class SatuRuangTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: SatuColors.mint,
    colorScheme: ColorScheme.fromSeed(
      seedColor: SatuColors.navy,
      primary: SatuColors.navy,
      secondary: SatuColors.teal,
      surface: SatuColors.mint,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: SatuColors.ink, fontSize: 14),
      bodyLarge: TextStyle(color: SatuColors.ink, fontSize: 16),
      titleMedium: TextStyle(
        color: SatuColors.ink,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: SatuColors.navy,
        fontSize: 21,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        color: SatuColors.ink,
        fontSize: 26,
        fontWeight: FontWeight.w600,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: SatuColors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 11,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: SatuColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: SatuColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: SatuColors.teal, width: 1.5),
      ),
    ),
  );
}
