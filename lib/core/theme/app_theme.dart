import 'package:flutter/material.dart';

ThemeData buildRaahdanTheme(TextTheme baseTextTheme) {
  // 🎨 FINAL COLORS (Men + Women Friendly)
  const primaryDark = Color(0xFF1B263B);   // Main primary (buttons, highlights)
  const deepDark = Color(0xFF0D1B2A);      // AppBar / navbar
  const accentGold = Color(0xFFC5A059);    // Premium accent
  const background = Color(0xFFE0E1DD);    // Soft background
  const textPrimary = Color(0xFF0D1B2A);   // Main text
  const textSecondary = Color(0xFF778DA9); // Sub text

  final textTheme = baseTextTheme.apply(
    bodyColor: textPrimary,
    displayColor: textPrimary,
  );

  return ThemeData(
    useMaterial3: true,

    // 🌍 GLOBAL BACKGROUND
    scaffoldBackgroundColor: background,

    // 🎯 COLOR SYSTEM
    colorScheme: const ColorScheme.light(
      primary: primaryDark,
      secondary: accentGold,
      surface: Colors.white,
    ),

    textTheme: textTheme,

    // 🔝 APP BAR
    appBarTheme: const AppBarTheme(
      backgroundColor: deepDark,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    // 🔘 BUTTONS (PRIMARY ACTION)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    // 📦 CARDS
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    // 🔽 NAVBAR
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryDark,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
    ),

    // 🔤 INPUT FIELDS
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      hintStyle: TextStyle(color: textSecondary),
    ),

    // ⭐ ICON THEME (Accent usage)
    iconTheme: const IconThemeData(
      color: primaryDark,
    ),

    // ✨ CHIP / TAG STYLE (use in categories later)
    chipTheme: ChipThemeData(
      backgroundColor: accentGold.withOpacity(0.15),
      labelStyle: const TextStyle(color: textPrimary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}