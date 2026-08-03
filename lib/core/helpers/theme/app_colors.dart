import 'package:flutter/material.dart';

class AppColors {

  // Backgrounds & Surfaces
  static const Color surfaceContainerLowest = Color(0xFF060E20);
  static const Color surfaceContainerLow = Color(0xFF131B2E);
  static const Color background = Color(0xFF0B1326);
  static const Color surface = Color(0xFF0B1326);
  static const Color surfaceContainer = Color(0xFF171F33);
  static const Color surfaceContainerHigh = Color(0xFF222A3D);
  static const Color surfaceContainerHighest = Color(0xFF2D3449);

  // Brand Accents
  static const Color primary = Color(0xFF4EDEA3);
  static const Color onPrimary = Color(0xFF003824);
  static const Color primaryContainer = Color(0xFF10B981);
  static const Color secondary = Color(0xFF4FDBC8);

  // Text & UI Elements
  static const Color onSurface = Color(0xFFDAE2FD);
  static const Color onSurfaceVariant = Color(0xFFBBCABF);
  static const Color outline = Color(0xFF86948A);
  static const Color outlineVariant = Color(0xFF3C4A42);

  // Reusable Gradients for Buttons and Progress Rings
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryContainer, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );




  
}