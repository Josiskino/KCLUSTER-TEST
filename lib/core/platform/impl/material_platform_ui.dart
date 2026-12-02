import 'package:flutter/material.dart';

import '../platform_ui.dart';

final class MaterialPlatformUi implements PlatformUi {
  const MaterialPlatformUi();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      MaterialPage<T>(key: key, child: child);

  @override
  Widget buildPage({required String title, required Widget body}) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: body,
  );
}
