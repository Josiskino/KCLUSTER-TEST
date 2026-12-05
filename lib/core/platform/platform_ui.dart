import 'package:flutter/widgets.dart';

final class PlatformPageAction {
  const PlatformPageAction({
    required this.label,
    required this.icon,
    required this.sfSymbol,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final String sfSymbol;
  final VoidCallback onPressed;
}

final class PlatformDestination {
  const PlatformDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.cupertinoIcon,
    required this.sfSymbol,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final IconData cupertinoIcon;
  final String sfSymbol;
}

final class PlatformNavigation {
  const PlatformNavigation({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<PlatformDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
}

abstract interface class PlatformShell {
  Widget buildPage({
    required String title,
    required Widget body,
    PlatformNavigation? navigation,
    PlatformPageAction? action,
  });
}

abstract interface class PlatformControls {
  Widget segmentedControl({
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onSelected,
  });
}

abstract interface class PlatformMotion {
  Page<T> page<T>({required LocalKey key, required Widget child});
}

abstract interface class PlatformUi {
  PlatformShell get shell;
  PlatformControls get controls;
  PlatformMotion get motion;
}
