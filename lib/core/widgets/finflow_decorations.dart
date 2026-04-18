import 'package:flutter/material.dart';

import '../theme/finflow_colors.dart';

abstract final class FinflowDecorations {
  static const double radiusCard = 24;
  static const double radiusSheet = 16;
  static const double radiusPill = 999;

  /// Primary CTA gradient — 135° from template (`from-primary to-primary-container`).
  static const LinearGradient primaryCtaGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      FinflowColors.primary,
      FinflowColors.primaryContainer,
    ],
  );

  static List<BoxShadow> ambientCardShadow = [
    BoxShadow(
      color: FinflowColors.ambientShadow,
      blurRadius: 32,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> ambientCardShadowSoft = [
    BoxShadow(
      color: FinflowColors.ambientShadow,
      blurRadius: 24,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> primaryButtonShadow = [
    BoxShadow(
      color: FinflowColors.primaryGlow,
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}
