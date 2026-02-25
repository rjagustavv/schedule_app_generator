import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// APP THEME (UPDATED: Modern Blue)
// Color palette:
//   Light: Slate White #F8FAFC bg · Royal Blue #2563EB primary · #1E293B text
//   Dark:  Slate 900 #0F172A bg · Royal Blue #3B82F6 primary · #F8FAFC text
// ─────────────────────────────────────────────────────────────────────────────

class AppTheme {
  // ─── LIGHT MODE PALETTE ────────────────────────────────────────────────────
  static const Color _lightPrimary = Color(0xFF2563EB); // Royal Blue
  static const Color _lightOnPrimary = Colors.white;
  static const Color _lightSurface = Color(0xFFF8FAFC); // Very light grey/white
  static const Color _lightSurfaceVariant = Colors.white; // Card color
  static const Color _lightOnSurface = Color(0xFF1E293B); // Slate 800
  static const Color _lightOnSurfaceVariant = Color(0xFF64748B); // Slate 500
  static const Color _lightOutline = Color(0xFFE2E8F0);
  static const Color _lightError = Color(0xFFEF4444);

  // ─── DARK MODE PALETTE ─────────────────────────────────────────────────────
  static const Color _darkPrimary = Color(
    0xFF3B82F6,
  ); // Lighter Blue for Dark Mode
  static const Color _darkOnPrimary = Colors.white;
  static const Color _darkSurface = Color(0xFF0F172A); // Slate 900
  static const Color _darkSurfaceVariant = Color(
    0xFF1E293B,
  ); // Slate 800 (Card)
  static const Color _darkOnSurface = Color(0xFFF8FAFC); // Slate 50
  static const Color _darkOnSurfaceVariant = Color(0xFF94A3B8); // Slate 400
  static const Color _darkOutline = Color(0xFF334155);
  static const Color _darkError = Color(0xFFF87171);

  // ─── LIGHT THEME CONFIG ────────────────────────────────────────────────────
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _lightSurface,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: _lightPrimary,
        onPrimary: _lightOnPrimary,
        primaryContainer: Color(0xFFEFF6FF), // Light blue container
        onPrimaryContainer: _lightPrimary,
        secondary: Color(0xFF64748B),
        onSecondary: Colors.white,
        secondaryContainer: Color(0xFFF1F5F9),
        onSecondaryContainer: Color(0xFF0F172A),
        tertiary: Color(0xFF0EA5E9), // Sky blue
        onTertiary: Colors.white,
        error: _lightError,
        onError: Colors.white,
        surface: _lightSurface,
        onSurface: _lightOnSurface,
        surfaceContainerHighest: _lightSurfaceVariant, // For Cards
        onSurfaceVariant: _lightOnSurfaceVariant,
        outline: _lightOutline,
        outlineVariant: Color(0xFFCBD5E1),
        shadow: Color(0x1A000000),
        inverseSurface: _darkSurface,
        onInverseSurface: _darkOnSurface,
        inversePrimary: _darkPrimary,
      ),
      fontFamily:
          'SF Pro Display', // Pastikan font ini terdaftar di pubspec.yaml
      textTheme: _buildTextTheme(Brightness.light),

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightSurface,
        foregroundColor: _lightOnSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: _lightOnSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        elevation: 0,
        color: _lightSurfaceVariant,
        shadowColor: const Color(0x0D000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _lightOutline, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          backgroundColor: _lightPrimary,
          foregroundColor: _lightOnPrimary,
          shadowColor: _lightPrimary.withOpacity(0.3),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),

      // Floating Action Button
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: _lightPrimary,
        foregroundColor: _lightOnPrimary,
        elevation: 4,
        shape: const CircleBorder(),
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _lightOnSurface,
        contentTextStyle: const TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Input Decoration (TextField)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _lightOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _lightOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _lightPrimary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        hintStyle: TextStyle(color: _lightOnSurfaceVariant.withOpacity(0.7)),
      ),

      // Bottom Nav Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: _lightPrimary,
        unselectedItemColor: Color(0xFF94A3B8),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),

      dividerTheme: const DividerThemeData(color: _lightOutline, thickness: 1),
    );
  }

  // ─── DARK THEME CONFIG ─────────────────────────────────────────────────────
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _darkSurface,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: _darkPrimary,
        onPrimary: _darkOnPrimary,
        primaryContainer: Color(0xFF1E3A8A),
        onPrimaryContainer: Colors.white,
        secondary: Color(0xFF94A3B8),
        onSecondary: _darkSurface,
        secondaryContainer: Color(0xFF334155),
        onSecondaryContainer: Colors.white,
        tertiary: Color(0xFF0284C7),
        onTertiary: Colors.white,
        error: _darkError,
        onError: _darkSurface,
        surface: _darkSurface,
        onSurface: _darkOnSurface,
        surfaceContainerHighest: _darkSurfaceVariant,
        onSurfaceVariant: _darkOnSurfaceVariant,
        outline: _darkOutline,
        outlineVariant: Color(0xFF475569),
        shadow: Color(0x66000000),
        inverseSurface: _lightSurface,
        onInverseSurface: _lightOnSurface,
        inversePrimary: _lightPrimary,
      ),
      fontFamily: 'SF Pro Display',
      textTheme: _buildTextTheme(Brightness.dark),

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: _darkOnSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: _darkOnSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        elevation: 0,
        color: _darkSurfaceVariant,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: _darkPrimary,
          foregroundColor: _darkOnPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),

      // Floating Action Button
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _darkPrimary,
        foregroundColor: _darkOnPrimary,
        elevation: 4,
        shape: CircleBorder(),
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _darkSurfaceVariant,
        contentTextStyle: const TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _darkPrimary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        hintStyle: TextStyle(color: _darkOnSurfaceVariant.withOpacity(0.6)),
      ),

      // Bottom Nav Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: _darkSurfaceVariant,
        selectedItemColor: _darkPrimary,
        unselectedItemColor: Color(0xFF64748B),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),

      dividerTheme: const DividerThemeData(color: _darkOutline, thickness: 1),
    );
  }

  // ─── TEXT TYPOGRAPHY ──────────────────────────────────────────────────────
  static TextTheme _buildTextTheme(Brightness brightness) {
    final baseColor = brightness == Brightness.light
        ? _lightOnSurface
        : _darkOnSurface;

    final secondaryColor = brightness == Brightness.light
        ? _lightOnSurfaceVariant
        : _darkOnSurfaceVariant;

    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w800,
        letterSpacing: -2,
        color: baseColor,
      ),
      displayMedium: TextStyle(
        fontSize: 45,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.5,
        color: baseColor,
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        color: baseColor,
      ),
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        color: baseColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: baseColor,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: baseColor,
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        color: baseColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: baseColor,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: baseColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: baseColor,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondaryColor, // Slightly lighter for body text
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: secondaryColor,
        height: 1.5,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: baseColor,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: baseColor,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: secondaryColor,
      ),
    );
  }
}
