import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color backgroundStart = Color(0xFF0B1220);
  static const Color backgroundEnd = Color(0xFF112A32);
  static const Color glassSurface = Color(0x14FFFFFF); // 8% opacity
  static const Color glassBorder = Color(0x2EFFFFFF); // 18% opacity
  static const Color primaryTeal = Color(0xFF00D4B4);
  static const Color primaryCyan = Color(0xFF00A8E8);
  static const Color accentAmber = Color(0xFFFFB84D);
  static const Color successGreen = Color(0xFF22C55E);
  static const Color errorRed = Color(0xFFFF5C5C);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textHint = Color(0xFF64748B);
  static const Color inputBackground = Color(0x0FFFFFFFFF); // 6% opacity
  static const Color darkSurface = Color(0xFF071318);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryTeal, primaryCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [backgroundStart, Color(0xFF0F2027), backgroundEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: backgroundStart,
      colorScheme: base.colorScheme.copyWith(
        primary: primaryTeal,
        secondary: primaryCyan,
        surface: glassSurface,
        onPrimary: darkSurface,
        onSecondary: darkSurface,
        onSurface: textPrimary,
        error: errorRed,
        onError: textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: primaryTeal,
        unselectedItemColor: textHint,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputBackground,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryTeal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: errorRed, width: 2),
        ),
        hintStyle: const TextStyle(color: textHint, fontSize: 16),
        labelStyle: const TextStyle(color: textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
      ),
      cardTheme: CardThemeData(
        color: glassSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: glassBorder),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: glassSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: glassBorder),
        ),
        titleTextStyle: const TextStyle(color: textPrimary, fontSize: 20, fontWeight: FontWeight.w600),
        contentTextStyle: const TextStyle(color: textSecondary, fontSize: 16),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: glassSurface,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: glassBorder),
        ),
        contentTextStyle: const TextStyle(color: textPrimary),
        actionTextColor: primaryTeal,
      ),
    );
  }

  static ThemeData get darkTheme => lightTheme;
}

class AppGradients {
  static const LinearGradient background = AppTheme.backgroundGradient;
  static const LinearGradient primary = AppTheme.primaryGradient;
  static const LinearGradient glassCard = LinearGradient(
    colors: [Color(0x14FFFFFF), Color(0x0AFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient glowTeal = LinearGradient(
    colors: [Color(0xFF00D4B4), Color(0xFF00A8E8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const RadialGradient ambientGlow = RadialGradient(
    colors: [
      Color(0x1A00D4B4),
      Color(0x0A00A8E8),
      Colors.transparent,
    ],
    stops: [0.0, 0.5, 1.0],
    radius: 1.5,
  );
}