import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';


class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0F172A),
      colorScheme: const ColorScheme.dark(
        brightness: Brightness.dark,
        primary: Color(0xFF4EDEA3),
        onPrimary: Color(0xFF003824),
        primaryContainer: Color(0xFF10B981),
        onPrimaryContainer: Colors.white,
        secondary: Color(0xFF4FDBC8),
        onSecondary: Color(0xFF003731),
        tertiary: Color(0xFF4AE176),
        surface: Color(0xFF0F172A),
        surfaceContainer: Color(0xFF1E293B),
        surfaceContainerHighest: Color(0xFF243244),
        onSurface: Color(0xFFDAE2FD),
        onSurfaceVariant: Color(0xFFBBCABF),
        outline: Color(0xFF86948A),
        outlineVariant: Color(0xFF3C4A42),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
      ),
      // Applying the Fluid-Fixed Typography Hierarchy
      textTheme: GoogleFonts.beVietnamProTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.beVietnamPro(fontSize: 48, fontWeight: FontWeight.w700, letterSpacing: -0.96), // headline-xl
        displayMedium: GoogleFonts.beVietnamPro(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.32), // headline-lg
        headlineMedium: GoogleFonts.beVietnamPro(fontSize: 24, fontWeight: FontWeight.w600), // headline-md
        bodyLarge: GoogleFonts.beVietnamPro(fontSize: 18, fontWeight: FontWeight.w500), // body-lg
        bodyMedium: GoogleFonts.beVietnamPro(fontSize: 16, fontWeight: FontWeight.w500), // body-md
        labelLarge: GoogleFonts.beVietnamPro(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.28), // label-md
        labelSmall: GoogleFonts.beVietnamPro(fontSize: 12, fontWeight: FontWeight.w500), // label-sm
      ),
      // Default styling for all primary buttons
      cardTheme: CardThemeData(
        color: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFF3C4A42), width: 1),
        ),
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryContainer,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
        ),
      ),
    );
  }

  static ColorScheme get lightColorScheme => const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF006B47),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF00875A),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF006B5F),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFF93F4E3),
    onSecondaryContainer: Color(0xFF007165),
    tertiary: Color(0xFF006B49),
    onTertiary: Color(0xFFFFFFFF),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    background: Color(0xFFF2FCF6),
    onBackground: Color(0xFF141D1A),
    surface: Color(0xFFF2FCF6),
    onSurface: Color(0xFF141D1A),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceContainerHighest: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFDBE5E0),
    onSurfaceVariant: Color(0xFF3E4942),
    outline: Color(0xFF6E7A71),
    outlineVariant: Color(0xFFD5DFDA),
  );

  static ThemeData get lightTheme {
    final colorScheme = lightColorScheme;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.background,

      // Adapted to use GoogleFonts just like your darkTheme
      textTheme: GoogleFonts.beVietnamProTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge: GoogleFonts.beVietnamPro(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.02, color: const Color(0xFF17201D)),
        displayMedium: GoogleFonts.beVietnamPro(fontSize: 28, fontWeight: FontWeight.w700, color: const Color(0xFF17201D)),
        headlineMedium: GoogleFonts.beVietnamPro(fontSize: 28, fontWeight: FontWeight.w600, height: 1.3, color: const Color(0xFF17201D)),
        titleLarge: GoogleFonts.beVietnamPro(fontSize: 24, fontWeight: FontWeight.w600, height: 1.4, color: const Color(0xFF17201D)),
        bodyLarge: GoogleFonts.beVietnamPro(fontSize: 18, fontWeight: FontWeight.w400, height: 1.6, color: const Color(0xFF17201D)),
        bodyMedium: GoogleFonts.beVietnamPro(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6, color: const Color(0xFF17201D)),
        labelLarge: GoogleFonts.beVietnamPro(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, letterSpacing: 0.01),
        labelSmall: GoogleFonts.beVietnamPro(fontSize: 12, fontWeight: FontWeight.w600, height: 1.2, letterSpacing: 0.03),
      ),

      cardTheme: CardThemeData(
        color: const Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFD5DFDA), width: 1),
        ),
        elevation: 8,
        shadowColor: const Color(0x120F3C2B),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary, // Used primary color instead of primaryContainer
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF1F5F3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF00875A), width: 1),
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFF1F5F3),
        selectedColor: const Color(0xFF00875A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide.none,
        ),
      ),
    );
  }

}