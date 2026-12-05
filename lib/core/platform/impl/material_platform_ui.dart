import 'package:flutter/material.dart';

import '../platform_ui.dart';

final class MaterialPlatformUi implements PlatformUi {
  const MaterialPlatformUi();

  @override
  PlatformShell get shell => const MaterialShell();

  @override
  PlatformControls get controls => const MaterialControls();

  @override
  PlatformMotion get motion => const MaterialMotion();
}

final class MaterialShell implements PlatformShell {
  const MaterialShell();

  @override
  Widget buildPage({
    required String title,
    required Widget body,
    PlatformNavigation? navigation,
  }) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: body,
    bottomNavigationBar: navigation == null
        ? null
        : NavigationBar(
            selectedIndex: navigation.selectedIndex,
            onDestinationSelected: navigation.onSelected,
            destinations: [
              for (final destination in navigation.destinations)
                NavigationDestination(
                  icon: Icon(destination.icon),
                  label: destination.label,
                ),
            ],
          ),
  );
}

final class MaterialControls implements PlatformControls {
  const MaterialControls();

  @override
  Widget segmentedControl({
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onSelected,
  }) => SegmentedButton<int>(
    expandedInsets: EdgeInsets.zero,
    showSelectedIcon: false,
    segments: [
      for (final (index, label) in labels.indexed)
        ButtonSegment(value: index, label: Text(label)),
    ],
    selected: {selectedIndex},
    onSelectionChanged: (selection) => onSelected(selection.single),
  );
}

final class MaterialMotion implements PlatformMotion {
  const MaterialMotion();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      MaterialPage<T>(key: key, child: child);
}
