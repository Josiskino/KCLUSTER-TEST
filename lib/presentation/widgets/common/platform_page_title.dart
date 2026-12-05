import 'package:flutter/material.dart';

import '../../../config/theme/app_typography.dart';

final class PlatformPageTitle extends StatelessWidget {
  const PlatformPageTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) => Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.heading(
          constraints.maxWidth < 360 ? 16 : 17,
        ).copyWith(color: isDark ? Colors.white : Colors.black, height: 1.15),
      ),
    );
  }
}
