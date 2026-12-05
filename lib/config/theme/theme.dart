import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

abstract final class KclusterTheme {
  static final lightTheme = _withTypography(
    ThemeData(
      scaffoldBackgroundColor: AppColors.lightBackground,
      cardColor: AppColors.lightCard,
      appBarTheme: const AppBarThemeData(
        backgroundColor: AppColors.lightCard,
        foregroundColor: AppColors.primary,
        scrolledUnderElevation: 0,
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.lightText,
        tertiary: AppColors.secondary,
        onTertiary: AppColors.lightText,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightOnSurface,
        onSurfaceVariant: AppColors.lightSubtext,
        surfaceContainerLowest: AppColors.lightCard,
        surfaceContainerLow: AppColors.lightBackground,
        surfaceContainer: AppColors.lightSurface,
        surfaceContainerHigh: AppColors.lightSurface,
        surfaceContainerHighest: AppColors.lightContainer,
        outline: AppColors.lightOutline,
        outlineVariant: AppColors.lightContainer,
      ),
    ),
  );

  static final _darkColors = ColorScheme.fromSeed(
    seedColor: AppColors.darkSeed,
    brightness: Brightness.dark,
  );

  static final darkTheme = _withTypography(
    ThemeData(
      scaffoldBackgroundColor: _darkColors.surfaceContainerLowest,
      cardColor: _darkColors.surface,
      colorScheme: _darkColors,
    ),
  );

  static ThemeData _withTypography(ThemeData theme) =>
      theme.copyWith(textTheme: AppTypography.applyHeadings(theme.textTheme));
}
