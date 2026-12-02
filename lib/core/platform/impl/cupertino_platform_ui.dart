import 'package:flutter/cupertino.dart';

import '../platform_ui.dart';

final class CupertinoPlatformUi implements PlatformUi {
  const CupertinoPlatformUi();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      CupertinoPage<T>(key: key, child: child);

  @override
  Widget buildPage({required String title, required Widget body}) =>
      CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text(title)),
        child: body,
      );
}
