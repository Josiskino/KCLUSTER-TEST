import 'package:flutter/material.dart';

abstract final class AppTypography {
  static TextStyle heading(
    double size, {
    FontWeight weight = FontWeight.w600,
  }) => TextStyle(
    fontFamily: 'Bricolage Grotesque',
    fontSize: size,
    fontWeight: weight,
    fontVariations: [
      FontVariation('opsz', size),
      FontVariation.weight(weight.value.toDouble()),
    ],
  );

  static TextTheme applyHeadings(TextTheme base) => base.copyWith(
    displaySmall: base.displaySmall?.merge(
      heading(36, weight: FontWeight.w700),
    ),
    headlineLarge: base.headlineLarge?.merge(
      heading(32, weight: FontWeight.w700),
    ),
    headlineMedium: base.headlineMedium?.merge(heading(24)),
    headlineSmall: base.headlineSmall?.merge(heading(18)),
    titleLarge: base.titleLarge?.merge(heading(16)),
    titleMedium: base.titleMedium?.merge(heading(16)),
  );
}
