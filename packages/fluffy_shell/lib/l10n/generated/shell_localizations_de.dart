// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ShellLocalizationsDe extends ShellLocalizations {
  ShellLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get switcherCancel => 'Wechsel abbrechen';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notificationsClose => 'Benachrichtigungen schließen';

  @override
  String get notificationsClearAll => 'Alle löschen';

  @override
  String get notificationsOpenHere =>
      'Wähle eine Benachrichtigung, um ihre App hier zu öffnen';

  @override
  String get notificationsEmpty => 'Keine Benachrichtigungen';

  @override
  String get notificationsEmptyHint => 'Neue erscheinen hier.';

  @override
  String get notificationDismiss => 'Ausblenden';

  @override
  String notificationReplyTo(String app) {
    return 'In $app antworten';
  }

  @override
  String get notificationSend => 'Senden';

  @override
  String get doNotDisturb => 'Bitte nicht stören';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Schaltet $device stumm';
  }

  @override
  String get doNotDisturbOn => 'An';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Aus auf $device';
  }

  @override
  String get doNotDisturbOff => 'Aus';

  @override
  String get battery => 'Akku';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'Akkubetrieb';

  @override
  String get batteryCharging => 'Wird geladen';

  @override
  String get batteryChargingUsb => 'Wird über USB geladen';

  @override
  String get batteryChargingWireless => 'Wird kabellos geladen';

  @override
  String get notificationAgeNow => 'jetzt';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '1 Min.',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Std.',
      one: '1 Std.',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Gestern';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed =>
      'Senden fehlgeschlagen. Versuche es erneut.';

  @override
  String get launcherSearch => 'Apps suchen';

  @override
  String get launcherPinned => 'Im Dock angeheftet';

  @override
  String get launcherNotPinned => 'Nicht angeheftet';

  @override
  String get launcherOpenWindows => 'Geöffnete Fenster';

  @override
  String get launcherRecent => 'Zuletzt verwendet';

  @override
  String get launcherNoApps => 'Keine Apps verfügbar';

  @override
  String get launcherNoMatches => 'Keine passenden Apps';

  @override
  String get launcherAllApps => 'Alle Apps';

  @override
  String get launcherResults => 'Suchergebnisse';

  @override
  String get launcherKeys => 'Enter zum Öffnen   ·   Esc zum Schließen';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Apps',
      one: '1 App',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => 'Öffnen';

  @override
  String appOpenNamed(String app) {
    return '$app öffnen';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Aktivieren';

  @override
  String get windowRestore => 'Wiederherstellen';

  @override
  String get windowMinimize => 'Minimieren';

  @override
  String get dockLauncher => 'App-Starter';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Dock ausblenden';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Benachrichtigungen, $count neue',
      one: 'Benachrichtigungen, 1 neue',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Akku $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere von $app',
      one: '1 weitere von $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Weniger anzeigen';

  @override
  String get notificationsOngoing => 'Laufend';

  @override
  String get mediaNowPlaying => 'Wird gerade abgespielt';

  @override
  String get mediaPlay => 'Abspielen';

  @override
  String get mediaPause => 'Pausieren';

  @override
  String get mediaNext => 'Weiter';

  @override
  String get mediaPrevious => 'Zurück';

  @override
  String mediaPosition(String position, String duration) {
    return '$position von $duration';
  }

  @override
  String get mediaPositionLabel => 'Position';

  @override
  String notificationProgress(int percent) {
    return '$percent % erledigt';
  }

  @override
  String get notificationInProgress => 'Läuft';

  @override
  String get mediaUnknownTitle => 'Unbekannter Titel';

  @override
  String get takeScreenshot => 'Screenshot aufnehmen';

  @override
  String get soundVolume => 'Lautstärke';

  @override
  String get soundMute => 'Stumm';

  @override
  String get soundChooseOutput => 'Auswählen, wo der Ton abgespielt wird';

  @override
  String get soundPlayHere => 'Ton hier abspielen';

  @override
  String get panelSettings => 'Einstellungen';
}
