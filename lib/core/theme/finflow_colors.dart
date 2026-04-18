import 'package:flutter/material.dart';

/// Fiscal Atelier palette — matches stitch FinFlow Tailwind tokens.
abstract final class FinflowColors {
  static const Color surface = Color(0xFFFBFBE2);
  static const Color onSurface = Color(0xFF1B1D0E);
  static const Color onSurfaceVariant = Color(0xFF43483D);
  static const Color secondary = Color(0xFF51606B);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF486730);
  static const Color primaryContainer = Color(0xFF87A96B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF213D0B);
  static const Color tertiary = Color(0xFF854C6F);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F5DC);
  static const Color surfaceContainer = Color(0xFFEFEFD7);
  static const Color surfaceContainerHigh = Color(0xFFEAEAD1);
  static const Color surfaceContainerHighest = Color(0xFFE4E4CC);
  static const Color surfaceVariant = Color(0xFFE4E4CC);
  static const Color surfaceDim = Color(0xFFDBDCC3);
  static const Color outlineVariant = Color(0xFFC4C8BA);
  static const Color outline = Color(0xFF74796C);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  /// Tinted ambient shadow (secondary @ 6% opacity).
  static Color ambientShadow = secondary.withValues(alpha: 0.06);

  static Color ambientShadowStrong = secondary.withValues(alpha: 0.1);

  static Color primaryGlow = primary.withValues(alpha: 0.2);
}
