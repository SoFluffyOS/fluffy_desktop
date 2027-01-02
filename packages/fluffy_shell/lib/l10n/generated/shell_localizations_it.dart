// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ShellLocalizationsIt extends ShellLocalizations {
  ShellLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get switcherCancel => 'Annulla cambio finestra';

  @override
  String get notifications => 'Notifiche';

  @override
  String get notificationsClose => 'Chiudi notifiche';

  @override
  String get notificationsClearAll => 'Cancella tutto';

  @override
  String get notificationsOpenHere =>
      'Scegli una notifica per aprire qui la sua app';

  @override
  String get notificationsEmpty => 'Nessuna notifica';

  @override
  String get notificationsEmptyHint => 'Le nuove compaiono qui.';

  @override
  String get notificationDismiss => 'Ignora';

  @override
  String notificationReplyTo(String app) {
    return 'Rispondi in $app';
  }

  @override
  String get notificationSend => 'Invia';

  @override
  String get doNotDisturb => 'Non disturbare';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Silenzia $device';
  }

  @override
  String get doNotDisturbOn => 'Attivo';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Disattivato su $device';
  }

  @override
  String get doNotDisturbOff => 'Disattivato';

  @override
  String get battery => 'Batteria';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'A batteria';

  @override
  String get batteryCharging => 'In carica';

  @override
  String get batteryChargingUsb => 'In carica via USB';

  @override
  String get batteryChargingWireless => 'In carica wireless';

  @override
  String get notificationAgeNow => 'ora';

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
  String get notificationAgeYesterday => 'Ieri';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count g',
      one: '1 g',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => 'Impossibile inviare. Riprova.';

  @override
  String get launcherSearch => 'Cerca app';

  @override
  String get launcherPinned => 'Fissata nel Dock';

  @override
  String get launcherNotPinned => 'Non fissata';

  @override
  String get launcherOpenWindows => 'Finestre aperte';

  @override
  String get launcherRecent => 'Recenti';

  @override
  String get launcherNoApps => 'Nessuna app disponibile';

  @override
  String get launcherNoMatches => 'Nessuna app corrispondente';

  @override
  String get launcherAllApps => 'Tutte le app';

  @override
  String get launcherResults => 'Risultati della ricerca';

  @override
  String get launcherKeys => 'Invio per aprire   ·   Esc per chiudere';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count app',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Apri';

  @override
  String appOpenNamed(String app) {
    return 'Apri $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Attiva';

  @override
  String get windowRestore => 'Ripristina';

  @override
  String get windowMinimize => 'Riduci a icona';

  @override
  String get dockLauncher => 'Avvio app';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Nascondi il Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifiche, $count nuove',
      one: 'Notifiche, 1 nuova',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Batteria $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre $count da $app',
      one: 'Un\'altra da $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Mostra meno';

  @override
  String get notificationsOngoing => 'In corso';

  @override
  String get mediaNowPlaying => 'In riproduzione';

  @override
  String get mediaPlay => 'Riproduci';

  @override
  String get mediaPause => 'Pausa';

  @override
  String get mediaNext => 'Successivo';

  @override
  String get mediaPrevious => 'Precedente';

  @override
  String mediaPosition(String position, String duration) {
    return '$position di $duration';
  }

  @override
  String get mediaPositionLabel => 'Posizione';

  @override
  String notificationProgress(int percent) {
    return '$percent% completato';
  }

  @override
  String get notificationInProgress => 'In corso';

  @override
  String get mediaUnknownTitle => 'Titolo sconosciuto';

  @override
  String get takeScreenshot => 'Acquisisci schermata';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Disattiva audio';

  @override
  String get soundChooseOutput => 'Scegli dove riprodurre l’audio';

  @override
  String get soundPlayHere => 'Riproduci l’audio qui';

  @override
  String get panelSettings => 'Impostazioni';
}
