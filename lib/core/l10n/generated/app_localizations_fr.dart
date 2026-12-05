// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get language => 'Langue';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get technician => 'Technicien';

  @override
  String get manager => 'Responsable';

  @override
  String get listTab => 'Liste';

  @override
  String get mapTab => 'Carte';

  @override
  String get mapAttribution => '© Contributeurs d’OpenStreetMap';

  @override
  String get overviewTab => 'Synthèse';

  @override
  String get interventions => 'Interventions';

  @override
  String get intervention => 'Intervention';

  @override
  String get site => 'Site';

  @override
  String get scheduledDate => 'Date prévue';

  @override
  String get instructions => 'Consignes';

  @override
  String get statusScheduled => 'Planifiée';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusCompleted => 'Terminée';

  @override
  String get pendingSync => 'En attente de synchronisation';

  @override
  String get syncFailed => 'Échec de synchronisation';

  @override
  String get syncErrors => 'Erreurs de synchronisation';

  @override
  String get cachedInterventions =>
      'Affichage des interventions enregistrées sur cet appareil';

  @override
  String get unableToLoadInterventions =>
      'Impossible de charger les interventions';

  @override
  String get firebaseConfigurationRequired =>
      'Configurez Firebase pour cette version ou lancez la démo locale.';

  @override
  String get checkConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get noInterventions => 'Aucune intervention pour le moment';

  @override
  String get connectToLoadInterventions =>
      'Connectez-vous à Internet pour charger les interventions de cet espace.';

  @override
  String get interventionsAppearWhenScheduled =>
      'Les interventions apparaîtront ici une fois planifiées.';

  @override
  String get interventionUnavailable => 'Intervention indisponible';

  @override
  String get returnToWorkspace =>
      'Revenez à votre espace de travail et réessayez.';

  @override
  String get interventionNotFound => 'Intervention introuvable';

  @override
  String get interventionMissingFromWorkspace =>
      'Cette intervention est indisponible dans cet espace de travail.';

  @override
  String get queuedValidation =>
      'La validation est enregistrée et sera synchronisée dès le retour de la connexion.';

  @override
  String get failedValidation =>
      'La validation n’a pas été synchronisée. Réessayez de l’envoyer.';

  @override
  String get retryValidation => 'Réessayer la validation';

  @override
  String get validateIntervention => 'Valider l’intervention';

  @override
  String get operationsOverview => 'Synthèse des opérations';

  @override
  String get confirmedCompletion => 'Taux de réalisation confirmé';

  @override
  String confirmedInterventions(int confirmed, int total) {
    final intl.NumberFormat confirmedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String confirmedString = confirmedNumberFormat.format(confirmed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      confirmed,
      locale: localeName,
      other: '$confirmedString interventions confirmées sur $totalString',
      one: '$confirmedString intervention confirmée sur $totalString',
      zero: 'Aucune intervention confirmée sur $totalString',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$_temp0',
      zero: 'Aucune intervention',
    );
    return '$_temp1';
  }

  @override
  String get deviceSyncIndicators =>
      'Les indicateurs de synchronisation concernent cet appareil.';

  @override
  String get statusBreakdown => 'Répartition par statut';

  @override
  String get pageNotFound => 'Page introuvable';
}
