import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Theme;

final class AndroidSegmentedTabs extends StatelessWidget {
  const AndroidSegmentedTabs({
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SizedBox(
      width: double.infinity,
      child: CupertinoSlidingSegmentedControl<int>(
        groupValue: selectedIndex,
        padding: const EdgeInsets.all(4),
        backgroundColor: colors.onSurface.withValues(
          alpha: colors.brightness == Brightness.dark ? 0.12 : 0.07,
        ),
        thumbColor: colors.primary,
        onValueChanged: (index) {
          if (index != null) onSelected(index);
        },
        children: {
          for (final (index, label) in labels.indexed)
            index: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 36),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Center(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selectedIndex == index
                          ? colors.onPrimary
                          : colors.onSurface,
                    ),
                  ),
                ),
              ),
            ),
        },
      ),
    );
  }
}
