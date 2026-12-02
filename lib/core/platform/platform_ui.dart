import 'package:flutter/widgets.dart';

abstract interface class PlatformUi {
  Page<T> page<T>({required LocalKey key, required Widget child});

  Widget buildPage({required String title, required Widget body});
}
