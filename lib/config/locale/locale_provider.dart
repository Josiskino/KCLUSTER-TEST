import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/preferences/shared_preferences_provider.dart';

part 'locale_provider.g.dart';

@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  static const _preferenceKey = 'app_locale';

  @override
  Locale? build() => _supportedLocale(
    ref.watch(sharedPreferencesProvider).getString(_preferenceKey),
  );

  Future<void> select(Locale locale) async {
    final supported = _supportedLocale(locale.languageCode);
    if (supported == null) return;

    state = supported;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_preferenceKey, supported.languageCode);
  }

  static Locale? _supportedLocale(String? languageCode) => AppLocalizations
      .supportedLocales
      .where((locale) => locale.languageCode == languageCode)
      .firstOrNull;
}
