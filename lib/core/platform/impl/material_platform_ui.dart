import 'package:flutter/material.dart';

import '../../../presentation/widgets/common/android_bottom_tab_bar.dart';
import '../../../presentation/widgets/common/android_segmented_tabs.dart';
import '../../../presentation/widgets/common/platform_page_title.dart';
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
    PlatformPageAction? action,
  }) => Scaffold(
    appBar: AppBar(
      title: PlatformPageTitle(title),
      actions: [
        if (action != null)
          IconButton(
            tooltip: action.label,
            icon: Icon(action.icon),
            onPressed: action.onPressed,
          ),
      ],
    ),
    body: body,
    bottomNavigationBar: navigation == null
        ? null
        : AndroidBottomTabBar(navigation: navigation),
  );
}

final class MaterialControls implements PlatformControls {
  const MaterialControls();

  @override
  Widget segmentedControl({
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onSelected,
  }) => AndroidSegmentedTabs(
    labels: labels,
    selectedIndex: selectedIndex,
    onSelected: onSelected,
  );
}

final class MaterialMotion implements PlatformMotion {
  const MaterialMotion();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      MaterialPage<T>(key: key, child: child);
}
