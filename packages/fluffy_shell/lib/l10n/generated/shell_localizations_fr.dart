// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class ShellLocalizationsFr extends ShellLocalizations {
  ShellLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get switcherCancel => 'Annuler le changement';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsClose => 'Fermer les notifications';

  @override
  String get notificationsClearAll => 'Tout effacer';

  @override
  String get notificationsOpenHere =>
      'Choisissez une notification pour ouvrir son app ici';

  @override
  String get notificationsEmpty => 'Aucune notification';

  @override
  String get notificationsEmptyHint => 'Les nouvelles s’affichent ici.';

  @override
  String get notificationDismiss => 'Ignorer';

  @override
  String notificationReplyTo(String app) {
    return 'Répondre dans $app';
  }

  @override
  String get notificationSend => 'Envoyer';

  @override
  String get doNotDisturb => 'Ne pas déranger';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Met $device en silence';
  }

  @override
  String get doNotDisturbOn => 'Activé';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Désactivé sur $device';
  }

  @override
  String get doNotDisturbOff => 'Désactivé';

  @override
  String get battery => 'Batterie';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'Sur batterie';

  @override
  String get batteryCharging => 'En charge';

  @override
  String get batteryChargingUsb => 'En charge via USB';

  @override
  String get batteryChargingWireless => 'En charge sans fil';

  @override
  String get notificationAgeNow => 'à l’instant';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Hier';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count j',
      one: '1 j',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Envoi impossible. Réessayez.';

  @override
  String get launcherSearch => 'Rechercher des apps';

  @override
  String get launcherPinned => 'Épinglée au Dock';

  @override
  String get launcherNotPinned => 'Non épinglée';

  @override
  String get launcherOpenWindows => 'Fenêtres ouvertes';

  @override
  String get launcherRecent => 'Récentes';

  @override
  String get launcherNoApps => 'Aucune app disponible';

  @override
  String get launcherNoMatches => 'Aucune app correspondante';

  @override
  String get launcherAllApps => 'Toutes les apps';

  @override
  String get launcherResults => 'Résultats de recherche';

  @override
  String get launcherKeys => 'Entrée pour ouvrir   ·   Échap pour fermer';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Ouvrir';

  @override
  String appOpenNamed(String app) {
    return 'Ouvrir $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Activer';

  @override
  String get windowRestore => 'Restaurer';

  @override
  String get windowMinimize => 'Réduire';

  @override
  String get dockLauncher => 'Lanceur';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Masquer le Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count nouvelles',
      one: 'Notifications, 1 nouvelle',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Batterie $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres de $app',
      one: '1 autre de $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Afficher moins';

  @override
  String get notificationsOngoing => 'En cours';

  @override
  String get mediaNowPlaying => 'En cours de lecture';

  @override
  String get mediaPlay => 'Lire';

  @override
  String get mediaPause => 'Pause';

  @override
  String get mediaNext => 'Suivant';

  @override
  String get mediaPrevious => 'Précédent';

  @override
  String mediaPosition(String position, String duration) {
    return '$position sur $duration';
  }

  @override
  String get mediaPositionLabel => 'Position';

  @override
  String notificationProgress(int percent) {
    return '$percent % terminé';
  }

  @override
  String get notificationInProgress => 'En cours';

  @override
  String get mediaUnknownTitle => 'Titre inconnu';

  @override
  String get takeScreenshot => 'Faire une capture d’écran';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Couper le son';

  @override
  String get soundChooseOutput => 'Choisir où lire le son';

  @override
  String get soundPlayHere => 'Lire le son ici';

  @override
  String get panelSettings => 'Paramètres';
}
