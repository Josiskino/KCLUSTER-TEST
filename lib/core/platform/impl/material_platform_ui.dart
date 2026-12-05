import 'package:flutter/material.dart';

import '../platform_ui.dart';

final class MaterialPlatformUi implements PlatformUi {
  const MaterialPlatformUi();

  @override
  PlatformShell get shell => const MaterialShell();

  @override
  PlatformMotion get motion => const MaterialMotion();
}

final class MaterialShell implements PlatformShell {
  const MaterialShell();

  @override
  Widget buildPage({required String title, required Widget body}) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: body,
  );
}

final class MaterialMotion implements PlatformMotion {
  const MaterialMotion();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      MaterialPage<T>(key: key, child: child);
}
