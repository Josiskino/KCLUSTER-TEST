import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Tooltip;

import '../../../presentation/widgets/common/platform_page_title.dart';
import '../platform_ui.dart';

final class CupertinoPlatformUi implements PlatformUi {
  const CupertinoPlatformUi();

  @override
  PlatformShell get shell => const CupertinoShell();

  @override
  PlatformControls get controls => const CupertinoControls();

  @override
  PlatformMotion get motion => const CupertinoMotion();
}

final class CupertinoShell implements PlatformShell {
  const CupertinoShell();

  // The UIKit tab bar overlays the body. SafeArea already accounts for the
  // home indicator, so reserve the remaining space for the tab controls.
  static const _nativeTabBarContentHeight = 58.0;

  @override
  Widget buildPage({
    required String title,
    required Widget body,
    PlatformNavigation? navigation,
    PlatformPageAction? action,
  }) {
    if (PlatformInfo.isIOS26OrHigher()) {
      return AdaptiveScaffold(
        appBar: AdaptiveAppBar(
          useNativeToolbar: true,
          actions: [
            if (action != null)
              AdaptiveAppBarAction(
                iosSymbol: action.sfSymbol,
                label: action.label,
                onPressed: action.onPressed,
              ),
          ],
          titleWidget: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 64),
            child: PlatformPageTitle(title),
          ),
        ),
        minimizeBehavior: TabBarMinimizeBehavior.never,
        body: navigation == null
            ? body
            : Padding(
                padding: const EdgeInsets.only(
                  bottom: _nativeTabBarContentHeight,
                ),
                child: body,
              ),
        bottomNavigationBar: navigation == null
            ? null
            : AdaptiveBottomNavigationBar(
                useNativeBottomBar: true,
                selectedIndex: navigation.selectedIndex,
                onTap: navigation.onSelected,
                items: [
                  for (final destination in navigation.destinations)
                    AdaptiveNavigationDestination(
                      icon: destination.sfSymbol,
                      label: destination.label,
                    ),
                ],
              ),
      );
    }

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: PlatformPageTitle(title),
        trailing: action == null
            ? null
            : Tooltip(
                message: action.label,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: action.onPressed,
                  child: Icon(action.icon),
                ),
              ),
      ),
      child: navigation == null
          ? body
          : Column(
              children: [
                Expanded(
                  child: Builder(
                    builder: (context) => MediaQuery.removePadding(
                      context: context,
                      removeBottom: true,
                      child: body,
                    ),
                  ),
                ),
                CupertinoTabBar(
                  currentIndex: navigation.selectedIndex,
                  onTap: navigation.onSelected,
                  items: [
                    for (final destination in navigation.destinations)
                      BottomNavigationBarItem(
                        icon: Icon(destination.cupertinoIcon),
                        label: destination.label,
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

final class CupertinoControls implements PlatformControls {
  const CupertinoControls();

  @override
  Widget segmentedControl({
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onSelected,
  }) {
    if (PlatformInfo.isIOS26OrHigher()) {
      return AdaptiveSegmentedControl(
        labels: labels,
        selectedIndex: selectedIndex,
        onValueChanged: onSelected,
        height: 44,
      );
    }

    return CupertinoSlidingSegmentedControl<int>(
      groupValue: selectedIndex,
      children: {
        for (final (index, label) in labels.indexed)
          index: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(label),
          ),
      },
      onValueChanged: (index) {
        if (index != null) onSelected(index);
      },
    );
  }
}

final class CupertinoMotion implements PlatformMotion {
  const CupertinoMotion();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      CupertinoPage<T>(key: key, child: child);
}
