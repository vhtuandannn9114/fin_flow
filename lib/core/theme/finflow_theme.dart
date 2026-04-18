import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'finflow_colors.dart';

/// Material 3 theme aligned with [DESIGN.md] — Noto Serif + Manrope, tonal surfaces.
abstract final class FinflowTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: FinflowColors.primary,
      onPrimary: FinflowColors.onPrimary,
      primaryContainer: FinflowColors.primaryContainer,
      onPrimaryContainer: FinflowColors.onPrimaryContainer,
      secondary: FinflowColors.secondary,
      onSecondary: FinflowColors.onSecondary,
      tertiary: FinflowColors.tertiary,
      onTertiary: FinflowColors.onTertiary,
      error: FinflowColors.error,
      onError: FinflowColors.onError,
      surface: FinflowColors.surface,
      onSurface: FinflowColors.onSurface,
      onSurfaceVariant: FinflowColors.onSurfaceVariant,
      outline: FinflowColors.outline,
      outlineVariant: FinflowColors.outlineVariant,
      surfaceContainerHighest: FinflowColors.surfaceContainerHighest,
      surfaceContainerHigh: FinflowColors.surfaceContainerHigh,
      surfaceContainer: FinflowColors.surfaceContainer,
      surfaceContainerLow: FinflowColors.surfaceContainerLow,
      surfaceContainerLowest: FinflowColors.surfaceContainerLowest,
    );

    final manrope = GoogleFonts.manropeTextTheme();
    final serif = GoogleFonts.notoSerifTextTheme();

    final textTheme = manrope.copyWith(
      displayLarge: serif.displayLarge?.copyWith(
        fontSize: 56,
        height: 1.05,
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
        letterSpacing: -0.5,
      ),
      displayMedium: serif.displayMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
      ),
      headlineLarge: serif.headlineLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
      ),
      headlineMedium: serif.headlineMedium?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
      ),
      headlineSmall: serif.headlineSmall?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
      ),
      titleLarge: manrope.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: FinflowColors.onSurface,
      ),
      titleMedium: manrope.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: FinflowColors.secondary,
      ),
      titleSmall: manrope.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 1.4,
        fontSize: 11,
        color: FinflowColors.secondary,
      ),
      bodyLarge: manrope.bodyLarge?.copyWith(
        color: FinflowColors.onSurface,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: manrope.bodyMedium?.copyWith(
        color: FinflowColors.onSurface,
      ),
      bodySmall: manrope.bodySmall?.copyWith(
        color: FinflowColors.secondary,
        fontSize: 12,
      ),
      labelLarge: manrope.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 1.6,
        color: FinflowColors.onPrimary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: FinflowColors.surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: FinflowColors.surface,
        foregroundColor: FinflowColors.onSurface,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoSerif(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          fontStyle: FontStyle.italic,
          color: FinflowColors.onSurface,
          letterSpacing: -0.3,
        ),
      ),
      iconTheme: const IconThemeData(
        color: FinflowColors.primary,
        size: 24,
      ),
      dividerTheme: DividerThemeData(
        color: FinflowColors.outlineVariant.withValues(alpha: 0.2),
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
