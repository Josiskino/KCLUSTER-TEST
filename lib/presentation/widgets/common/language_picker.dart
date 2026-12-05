import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';

Future<Locale?> showLanguagePicker(BuildContext context) {
  final currentLocale = Localizations.localeOf(context);

  return showModalBottomSheet<Locale>(
    context: context,
    showDragHandle: true,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).cardColor,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext);
      return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: RadioGroup<String>(
            groupValue: currentLocale.languageCode,
            onChanged: (code) {
              if (code != null) Navigator.of(sheetContext).pop(Locale(code));
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.chooseLanguage,
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                RadioListTile(value: 'fr', title: Text(l10n.languageFrench)),
                RadioListTile(value: 'en', title: Text(l10n.languageEnglish)),
              ],
            ),
          ),
        ),
      );
    },
  );
}
