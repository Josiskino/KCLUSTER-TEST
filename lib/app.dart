import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/locale/locale_provider.dart';
import 'config/router/app_router.dart';
import 'config/theme/cupertino_theme.dart';
import 'config/theme/theme.dart';
import 'core/l10n/generated/app_localizations.dart';
import 'core/platform/app_platform.dart';
import 'core/platform/platform_ui_provider.dart';
import 'core/providers/config/flavor_provider.dart';
import 'core/providers/theme/theme_mode_provider.dart';

final class KclusterApp extends ConsumerWidget {
  const KclusterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(flavorConfigProvider);
    final platform = ref.watch(appPlatformProvider);
    final themeMode = ref.watch(appThemeModeProvider);
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(appLocaleProvider);

    if (platform == AppPlatform.ios) {
      final brightness = switch (themeMode) {
        ThemeMode.light => Brightness.light,
        ThemeMode.dark => Brightness.dark,
        ThemeMode.system => MediaQuery.platformBrightnessOf(context),
      };
      final dark = brightness == Brightness.dark;
      return CupertinoApp.router(
        title: config.appName,
        debugShowCheckedModeBanner: false,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (_, child) => Theme(
          data: dark ? KclusterTheme.darkTheme : KclusterTheme.lightTheme,
          child: child!,
        ),
        routerConfig: router,
        theme: dark
            ? KclusterCupertinoTheme.darkTheme
            : KclusterCupertinoTheme.lightTheme,
      );
    }

    return MaterialApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      theme: KclusterTheme.lightTheme,
      darkTheme: KclusterTheme.darkTheme,
      themeMode: themeMode,
    );
  }
}
