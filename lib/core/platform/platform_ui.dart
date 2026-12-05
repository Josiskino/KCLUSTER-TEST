import 'package:flutter/widgets.dart';

abstract interface class PlatformShell {
  Widget buildPage({required String title, required Widget body});
}

abstract interface class PlatformMotion {
  Page<T> page<T>({required LocalKey key, required Widget child});
}

abstract interface class PlatformUi {
  PlatformShell get shell;
  PlatformMotion get motion;
}
