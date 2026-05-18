import 'package:flutter/material.dart';

/// Design tokens — spacing, radius, elevation.
/// Access via: context.tokens
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.spacingXxs,
    required this.spacingXs,
    required this.spacingSm,
    required this.spacingMd,
    required this.spacingLg,
    required this.spacingXl,
    required this.spacingXxl,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radiusFull,
    required this.elevationSm,
    required this.elevationMd,
    required this.elevationLg,
    required this.cardShadow,
    required this.bottomNavShadow,
  });

  // ─── Spacing ──────────────────────────────────────────────────────────────
  final double spacingXxs; // 2
  final double spacingXs;  // 4
  final double spacingSm;  // 8
  final double spacingMd;  // 16
  final double spacingLg;  // 24
  final double spacingXl;  // 32
  final double spacingXxl; // 48

  // ─── Border Radius ────────────────────────────────────────────────────────
  final double radiusSm;   // 8
  final double radiusMd;   // 12
  final double radiusLg;   // 16
  final double radiusXl;   // 24
  final double radiusFull; // 999

  // ─── Elevation (blur) ─────────────────────────────────────────────────────
  final double elevationSm; // 8
  final double elevationMd; // 16
  final double elevationLg; // 24

  // ─── Pre-built Shadows ────────────────────────────────────────────────────
  final List<BoxShadow> cardShadow;
  final List<BoxShadow> bottomNavShadow;

  // ─── Light defaults ───────────────────────────────────────────────────────
  static const AppTokens light = AppTokens(
    spacingXxs: 2,
    spacingXs: 4,
    spacingSm: 8,
    spacingMd: 16,
    spacingLg: 24,
    spacingXl: 32,
    spacingXxl: 48,
    radiusSm: 8,
    radiusMd: 12,
    radiusLg: 16,
    radiusXl: 24,
    radiusFull: 999,
    elevationSm: 8,
    elevationMd: 16,
    elevationLg: 24,
    cardShadow: [
      BoxShadow(
        color: Color(0x0A000000),
        blurRadius: 20,
        offset: Offset(0, 4),
      ),
    ],
    bottomNavShadow: [
      BoxShadow(
        color: Color(0x0A000000),
        blurRadius: 20,
        offset: Offset(0, -4),
      ),
    ],
  );

  static const AppTokens dark = AppTokens(
    spacingXxs: 2,
    spacingXs: 4,
    spacingSm: 8,
    spacingMd: 16,
    spacingLg: 24,
    spacingXl: 32,
    spacingXxl: 48,
    radiusSm: 8,
    radiusMd: 12,
    radiusLg: 16,
    radiusXl: 24,
    radiusFull: 999,
    elevationSm: 8,
    elevationMd: 16,
    elevationLg: 24,
    cardShadow: [
      BoxShadow(
        color: Color(0x1A000000),
        blurRadius: 20,
        offset: Offset(0, 4),
      ),
    ],
    bottomNavShadow: [
      BoxShadow(
        color: Color(0x1A000000),
        blurRadius: 20,
        offset: Offset(0, -4),
      ),
    ],
  );

  @override
  AppTokens copyWith({
    double? spacingXxs,
    double? spacingXs,
    double? spacingSm,
    double? spacingMd,
    double? spacingLg,
    double? spacingXl,
    double? spacingXxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radiusFull,
    double? elevationSm,
    double? elevationMd,
    double? elevationLg,
    List<BoxShadow>? cardShadow,
    List<BoxShadow>? bottomNavShadow,
  }) =>
      AppTokens(
        spacingXxs: spacingXxs ?? this.spacingXxs,
        spacingXs: spacingXs ?? this.spacingXs,
        spacingSm: spacingSm ?? this.spacingSm,
        spacingMd: spacingMd ?? this.spacingMd,
        spacingLg: spacingLg ?? this.spacingLg,
        spacingXl: spacingXl ?? this.spacingXl,
        spacingXxl: spacingXxl ?? this.spacingXxl,
        radiusSm: radiusSm ?? this.radiusSm,
        radiusMd: radiusMd ?? this.radiusMd,
        radiusLg: radiusLg ?? this.radiusLg,
        radiusXl: radiusXl ?? this.radiusXl,
        radiusFull: radiusFull ?? this.radiusFull,
        elevationSm: elevationSm ?? this.elevationSm,
        elevationMd: elevationMd ?? this.elevationMd,
        elevationLg: elevationLg ?? this.elevationLg,
        cardShadow: cardShadow ?? this.cardShadow,
        bottomNavShadow: bottomNavShadow ?? this.bottomNavShadow,
      );

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      spacingXxs: lerpDouble(spacingXxs, other.spacingXxs, t),
      spacingXs: lerpDouble(spacingXs, other.spacingXs, t),
      spacingSm: lerpDouble(spacingSm, other.spacingSm, t),
      spacingMd: lerpDouble(spacingMd, other.spacingMd, t),
      spacingLg: lerpDouble(spacingLg, other.spacingLg, t),
      spacingXl: lerpDouble(spacingXl, other.spacingXl, t),
      spacingXxl: lerpDouble(spacingXxl, other.spacingXxl, t),
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t),
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t),
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t),
      radiusXl: lerpDouble(radiusXl, other.radiusXl, t),
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t),
      elevationSm: lerpDouble(elevationSm, other.elevationSm, t),
      elevationMd: lerpDouble(elevationMd, other.elevationMd, t),
      elevationLg: lerpDouble(elevationLg, other.elevationLg, t),
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
      bottomNavShadow: t < 0.5 ? bottomNavShadow : other.bottomNavShadow,
    );
  }

  static double lerpDouble(double a, double b, double t) => a + (b - a) * t;
}

/// Extension for easy access
extension ThemeTokens on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}
