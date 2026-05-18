import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_tokens.dart';
import 'app_typography.dart';

/// Root ThemeData builder — light & dark modes
abstract class AppTheme {
  static ThemeData light() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: AppColors.lightScheme,
        textTheme: AppTypography.textTheme,
        extensions: const [AppTokens.light],
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: _appBarTheme(Brightness.light),
        navigationBarTheme: _navigationBarTheme(Brightness.light),
        cardTheme: _cardTheme(),
        inputDecorationTheme: _inputTheme(Brightness.light),
        filledButtonTheme: _filledButtonTheme(),
        outlinedButtonTheme: _outlinedButtonTheme(),
        textButtonTheme: _textButtonTheme(),
        dividerTheme: const DividerThemeData(
          color: AppColors.outlineVariant,
          thickness: 1,
          space: 0,
        ),
        chipTheme: _chipTheme(Brightness.light),
        bottomSheetTheme: _bottomSheetTheme(),
        dialogTheme: _dialogTheme(),
        snackBarTheme: _snackBarTheme(),
        pageTransitionsTheme: _pageTransitions(),
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: AppColors.darkScheme,
        textTheme: AppTypography.textTheme,
        extensions: const [AppTokens.dark],
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: _appBarTheme(Brightness.dark),
        navigationBarTheme: _navigationBarTheme(Brightness.dark),
        cardTheme: _cardTheme(),
        inputDecorationTheme: _inputTheme(Brightness.dark),
        filledButtonTheme: _filledButtonTheme(),
        outlinedButtonTheme: _outlinedButtonTheme(),
        textButtonTheme: _textButtonTheme(),
        dividerTheme: const DividerThemeData(
          color: AppColors.onSurfaceVariant,
          thickness: 1,
          space: 0,
        ),
        chipTheme: _chipTheme(Brightness.dark),
        bottomSheetTheme: _bottomSheetTheme(),
        dialogTheme: _dialogTheme(),
        snackBarTheme: _snackBarTheme(),
        pageTransitionsTheme: _pageTransitions(),
      );

  // ─── App Bar ─────────────────────────────────────────────────────────────
  static AppBarTheme _appBarTheme(Brightness brightness) => AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: brightness == Brightness.light
            ? AppColors.background.withOpacity(0.9)
            : AppColors.backgroundDark.withOpacity(0.9),
        foregroundColor: brightness == Brightness.light
            ? AppColors.onSurface
            : AppColors.onSurfaceDark,
        titleTextStyle: AppTypography.textTheme.titleLarge,
        systemOverlayStyle: brightness == Brightness.light
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
        centerTitle: false,
      );

  // ─── Navigation Bar ──────────────────────────────────────────────────────
  static NavigationBarThemeData _navigationBarTheme(Brightness brightness) =>
      NavigationBarThemeData(
        elevation: 0,
        height: 72,
        backgroundColor: brightness == Brightness.light
            ? AppColors.surfaceContainerLowest.withOpacity(0.9)
            : AppColors.surfaceContainerDark.withOpacity(0.9),
        indicatorColor: AppColors.secondaryContainer.withOpacity(0.4),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTypography.textTheme.labelMedium?.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w700,
            );
          }
          return AppTypography.textTheme.labelMedium?.copyWith(
            color: AppColors.outline,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.secondary, size: 24);
          }
          return const IconThemeData(color: AppColors.outline, size: 24);
        }),
      );

  // ─── Card ────────────────────────────────────────────────────────────────
  static CardTheme _cardTheme() => CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusXl),
        ),
        color: AppColors.surfaceContainerLowest,
        margin: EdgeInsets.zero,
      );

  // ─── Input ───────────────────────────────────────────────────────────────
  static InputDecorationTheme _inputTheme(Brightness brightness) =>
      InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.light
            ? AppColors.surfaceContainerLow
            : AppColors.surfaceContainerDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusLg),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusLg),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusLg),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusLg),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.outline,
        ),
      );

  // ─── Filled Button ───────────────────────────────────────────────────────
  static FilledButtonThemeData _filledButtonTheme() => FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.light.radiusMd),
          ),
          textStyle: AppTypography.textTheme.labelLarge,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
        ),
      );

  // ─── Outlined Button ─────────────────────────────────────────────────────
  static OutlinedButtonThemeData _outlinedButtonTheme() =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.light.radiusMd),
          ),
          textStyle: AppTypography.textTheme.labelLarge,
          side: const BorderSide(color: AppColors.outlineVariant),
          foregroundColor: AppColors.primary,
        ),
      );

  // ─── Text Button ─────────────────────────────────────────────────────────
  static TextButtonThemeData _textButtonTheme() => TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: AppTypography.textTheme.labelLarge,
          foregroundColor: AppColors.secondary,
        ),
      );

  // ─── Chip ────────────────────────────────────────────────────────────────
  static ChipThemeData _chipTheme(Brightness brightness) => ChipThemeData(
        backgroundColor: brightness == Brightness.light
            ? AppColors.surfaceContainerLow
            : AppColors.surfaceContainerDark,
        selectedColor: AppColors.secondaryContainer,
        labelStyle: AppTypography.textTheme.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusFull),
        ),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      );

  // ─── Bottom Sheet ────────────────────────────────────────────────────────
  static BottomSheetThemeData _bottomSheetTheme() => BottomSheetThemeData(
        backgroundColor: AppColors.surfaceContainerLowest,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        elevation: 0,
        showDragHandle: true,
      );

  // ─── Dialog ──────────────────────────────────────────────────────────────
  static DialogTheme _dialogTheme() => DialogTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusXl),
        ),
        backgroundColor: AppColors.surfaceContainerLowest,
        elevation: 0,
        titleTextStyle: AppTypography.textTheme.headlineSmall,
        contentTextStyle: AppTypography.textTheme.bodyMedium,
      );

  // ─── Snack Bar ───────────────────────────────────────────────────────────
  static SnackBarThemeData _snackBarTheme() => SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.light.radiusMd),
        ),
        backgroundColor: AppColors.primary,
        contentTextStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.onPrimary,
        ),
      );

  // ─── Page Transitions ────────────────────────────────────────────────────
  static PageTransitionsTheme _pageTransitions() => const PageTransitionsTheme(
        builders: {
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        },
      );
}
