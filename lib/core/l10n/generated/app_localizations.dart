import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @technician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get technician;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get manager;

  /// No description provided for @listTab.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get listTab;

  /// No description provided for @mapTab.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapTab;

  /// No description provided for @mapAttribution.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get mapAttribution;

  /// No description provided for @overviewTab.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTab;

  /// No description provided for @interventions.
  ///
  /// In en, this message translates to:
  /// **'Interventions'**
  String get interventions;

  /// No description provided for @intervention.
  ///
  /// In en, this message translates to:
  /// **'Intervention'**
  String get intervention;

  /// No description provided for @site.
  ///
  /// In en, this message translates to:
  /// **'Site'**
  String get site;

  /// No description provided for @scheduledDate.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledDate;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @statusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get statusScheduled;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @pendingSync.
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get pendingSync;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailed;

  /// No description provided for @syncErrors.
  ///
  /// In en, this message translates to:
  /// **'Sync errors'**
  String get syncErrors;

  /// No description provided for @cachedInterventions.
  ///
  /// In en, this message translates to:
  /// **'Showing cached interventions'**
  String get cachedInterventions;

  /// No description provided for @unableToLoadInterventions.
  ///
  /// In en, this message translates to:
  /// **'Unable to load interventions'**
  String get unableToLoadInterventions;

  /// No description provided for @firebaseConfigurationRequired.
  ///
  /// In en, this message translates to:
  /// **'Configure Firebase for this build or start the local demo.'**
  String get firebaseConfigurationRequired;

  /// No description provided for @checkConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get checkConnection;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noInterventions.
  ///
  /// In en, this message translates to:
  /// **'No interventions yet'**
  String get noInterventions;

  /// No description provided for @connectToLoadInterventions.
  ///
  /// In en, this message translates to:
  /// **'Connect to load the interventions for this workspace.'**
  String get connectToLoadInterventions;

  /// No description provided for @interventionsAppearWhenScheduled.
  ///
  /// In en, this message translates to:
  /// **'Interventions will appear here when they are scheduled.'**
  String get interventionsAppearWhenScheduled;

  /// No description provided for @interventionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Intervention unavailable'**
  String get interventionUnavailable;

  /// No description provided for @returnToWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Return to the workspace and try again.'**
  String get returnToWorkspace;

  /// No description provided for @interventionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Intervention not found'**
  String get interventionNotFound;

  /// No description provided for @interventionMissingFromWorkspace.
  ///
  /// In en, this message translates to:
  /// **'This intervention is unavailable in the workspace.'**
  String get interventionMissingFromWorkspace;

  /// No description provided for @queuedValidation.
  ///
  /// In en, this message translates to:
  /// **'Validation is queued and will sync when the connection returns.'**
  String get queuedValidation;

  /// No description provided for @failedValidation.
  ///
  /// In en, this message translates to:
  /// **'The validation did not sync. Try sending it again.'**
  String get failedValidation;

  /// No description provided for @retryValidation.
  ///
  /// In en, this message translates to:
  /// **'Retry validation'**
  String get retryValidation;

  /// No description provided for @validateIntervention.
  ///
  /// In en, this message translates to:
  /// **'Validate intervention'**
  String get validateIntervention;

  /// No description provided for @operationsOverview.
  ///
  /// In en, this message translates to:
  /// **'Operations overview'**
  String get operationsOverview;

  /// No description provided for @confirmedCompletion.
  ///
  /// In en, this message translates to:
  /// **'Confirmed completion'**
  String get confirmedCompletion;

  /// No description provided for @confirmedInterventions.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, one{{confirmed} of {total} intervention confirmed} other{{confirmed} of {total} interventions confirmed}}'**
  String confirmedInterventions(int confirmed, int total);

  /// No description provided for @deviceSyncIndicators.
  ///
  /// In en, this message translates to:
  /// **'Sync indicators reflect this device.'**
  String get deviceSyncIndicators;

  /// No description provided for @statusBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Status breakdown'**
  String get statusBreakdown;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
