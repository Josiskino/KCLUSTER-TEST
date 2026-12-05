// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get technician => 'Technician';

  @override
  String get manager => 'Manager';

  @override
  String get listTab => 'List';

  @override
  String get mapTab => 'Map';

  @override
  String get mapAttribution => '© OpenStreetMap contributors';

  @override
  String get overviewTab => 'Overview';

  @override
  String get interventions => 'Interventions';

  @override
  String get intervention => 'Intervention';

  @override
  String get site => 'Site';

  @override
  String get scheduledDate => 'Scheduled';

  @override
  String get instructions => 'Instructions';

  @override
  String get statusScheduled => 'Scheduled';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get pendingSync => 'Pending sync';

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get syncErrors => 'Sync errors';

  @override
  String get cachedInterventions => 'Showing cached interventions';

  @override
  String get unableToLoadInterventions => 'Unable to load interventions';

  @override
  String get firebaseConfigurationRequired =>
      'Configure Firebase for this build or start the local demo.';

  @override
  String get checkConnection => 'Check your connection and try again.';

  @override
  String get retry => 'Retry';

  @override
  String get noInterventions => 'No interventions yet';

  @override
  String get connectToLoadInterventions =>
      'Connect to load the interventions for this workspace.';

  @override
  String get interventionsAppearWhenScheduled =>
      'Interventions will appear here when they are scheduled.';

  @override
  String get interventionUnavailable => 'Intervention unavailable';

  @override
  String get returnToWorkspace => 'Return to the workspace and try again.';

  @override
  String get interventionNotFound => 'Intervention not found';

  @override
  String get interventionMissingFromWorkspace =>
      'This intervention is unavailable in the workspace.';

  @override
  String get queuedValidation =>
      'Validation is queued and will sync when the connection returns.';

  @override
  String get failedValidation =>
      'The validation did not sync. Try sending it again.';

  @override
  String get retryValidation => 'Retry validation';

  @override
  String get validateIntervention => 'Validate intervention';

  @override
  String get operationsOverview => 'Operations overview';

  @override
  String get confirmedCompletion => 'Confirmed completion';

  @override
  String confirmedInterventions(int confirmed, int total) {
    final intl.NumberFormat confirmedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String confirmedString = confirmedNumberFormat.format(confirmed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$confirmedString of $totalString interventions confirmed',
      one: '$confirmedString of $totalString intervention confirmed',
    );
    return '$_temp0';
  }

  @override
  String get deviceSyncIndicators => 'Sync indicators reflect this device.';

  @override
  String get statusBreakdown => 'Status breakdown';

  @override
  String get pageNotFound => 'Page not found';
}
