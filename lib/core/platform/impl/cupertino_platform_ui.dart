import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart';

import '../platform_ui.dart';

final class CupertinoPlatformUi implements PlatformUi {
  const CupertinoPlatformUi();

  @override
  PlatformShell get shell => const CupertinoShell();

  @override
  PlatformMotion get motion => const CupertinoMotion();
}

final class CupertinoShell implements PlatformShell {
  const CupertinoShell();

  @override
  Widget buildPage({required String title, required Widget body}) {
    if (PlatformInfo.isIOS26OrHigher()) {
      return AdaptiveScaffold(
        appBar: AdaptiveAppBar(title: title, useNativeToolbar: true),
        body: body,
      );
    }

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(title)),
      child: body,
    );
  }
}

final class CupertinoMotion implements PlatformMotion {
  const CupertinoMotion();

  @override
  Page<T> page<T>({required LocalKey key, required Widget child}) =>
      CupertinoPage<T>(key: key, child: child);
}
