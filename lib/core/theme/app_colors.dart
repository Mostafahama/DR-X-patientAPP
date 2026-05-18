import 'package:flutter/material.dart';

/// DocLink / Doctor X — Semantic Color System
/// Extracted from Stitch HTML designs: login_phone_entry, doclink_home_dashboard
abstract class AppColors {
  // ─── Primary Brand ─────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF001835);
  static const Color primaryDark = Color(0xFF000D1A);
  static const Color primaryContainer = Color(0xFF0F2D52);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF7B95C0);
  static const Color inversePrimary = Color(0xFFADC8F5);

  // ─── Secondary (Green / Teal accents from design) ──────────────────────────
  static const Color secondary = Color(0xFF006C4E);
  static const Color secondaryContainer = Color(0xFF7EF5C6);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF007152);

  // ─── Tertiary (Orange/Brown accents from design) ───────────────────────────
  static const Color tertiaryContainer = Color(0xFF472400);
  static const Color onTertiaryContainer = Color(0xFFBF895B);

  // ─── Surface & Background ──────────────────────────────────────────────────
  static const Color background = Color(0xFFFAF9FC);
  static const Color surface = Color(0xFFFAF9FC);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F7);
  static const Color surfaceContainer = Color(0xFFEFEDF1);
  static const Color surfaceContainerHigh = Color(0xFFE9E7EB);
  static const Color surfaceContainerHighest = Color(0xFFE3E2E6);
  static const Color surfaceBright = Color(0xFFFAF9FC);
  static const Color surfaceVariant = Color(0xFFE3E2E6);
  static const Color surfaceDim = Color(0xFFDAD9DD);

  // ─── On Surface ────────────────────────────────────────────────────────────
  static const Color onSurface = Color(0xFF1A1C1E);
  static const Color onSurfaceVariant = Color(0xFF43474E);
  static const Color onBackground = Color(0xFF1A1C1E);

  // ─── Outline ───────────────────────────────────────────────────────────────
  static const Color outline = Color(0xFF74777F);
  static const Color outlineVariant = Color(0xFFC4C6CF);

  // ─── Error ─────────────────────────────────────────────────────────────────
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF93000A);

  // ─── Semantic / Status ─────────────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA500);
  static const Color info = Color(0xFF29B6F6);

  // ─── Fixed Colors (Material 3) ──────────────────────────────────────────────
  static const Color primaryFixed = Color(0xFFD5E3FF);
  static const Color onPrimaryFixed = Color(0xFF001B3B);
  static const Color secondaryFixed = Color(0xFF81F8C9);
  static const Color onSecondaryFixed = Color(0xFF002115);
  static const Color tertiaryFixed = Color(0xFFFFDCC1);
  static const Color onTertiaryFixed = Color(0xFF2E1500);

  // ─── Dark Mode Overrides ───────────────────────────────────────────────────
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color onSurfaceDark = Color(0xFFFFFFFF);
  static const Color surfaceContainerDark = Color(0xFF252527);

  // ─── Gradient Definitions ──────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF001835), Color(0xFF0F2D52)],
  );

  static const LinearGradient tealGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF006C4E), Color(0xFF009D75)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFF4F3F7)],
  );

  // ─── Color Scheme Builders ────────────────────────────────────────────────
  static ColorScheme get lightScheme => const ColorScheme(
        brightness: Brightness.light,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        error: error,
        onError: onError,
        errorContainer: errorContainer,
        onErrorContainer: onErrorContainer,
        surface: surface,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        outlineVariant: outlineVariant,
        inverseSurface: Color(0xFF2F3033),
        onInverseSurface: Color(0xFFF1F0F4),
        inversePrimary: inversePrimary,
        surfaceTint: Color(0xFF455F87),
      );

  static ColorScheme get darkScheme => ColorScheme(
        brightness: Brightness.dark,
        primary: inversePrimary,
        onPrimary: primaryDark,
        primaryContainer: primaryContainer,
        onPrimaryContainer: const Color(0xFFD5E3FF),
        secondary: const Color(0xFF64DCAE),
        onSecondary: const Color(0xFF00382A),
        secondaryContainer: const Color(0xFF00513A),
        onSecondaryContainer: const Color(0xFF81F8C9),
        error: const Color(0xFFFFB4AB),
        onError: const Color(0xFF690005),
        errorContainer: const Color(0xFF93000A),
        onErrorContainer: const Color(0xFFFFDAD6),
        surface: backgroundDark,
        onSurface: onSurfaceDark,
        onSurfaceVariant: const Color(0xFFC4C6CF),
        outline: const Color(0xFF8E9099),
        outlineVariant: const Color(0xFF43474E),
        inverseSurface: const Color(0xFFE4E2E6),
        onInverseSurface: const Color(0xFF1A1C1E),
        inversePrimary: primary,
        surfaceTint: inversePrimary,
      );
}
