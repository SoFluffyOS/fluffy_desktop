// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class ShellLocalizationsNl extends ShellLocalizations {
  ShellLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get switcherCancel => 'Wisselen annuleren';

  @override
  String get notifications => 'Meldingen';

  @override
  String get notificationsClose => 'Meldingen sluiten';

  @override
  String get notificationsClearAll => 'Alles wissen';

  @override
  String get notificationsOpenHere =>
      'Kies een melding om de app ervan hier te openen';

  @override
  String get notificationsEmpty => 'Geen meldingen';

  @override
  String get notificationsEmptyHint => 'Nieuwe verschijnen hier.';

  @override
  String get notificationDismiss => 'Sluiten';

  @override
  String notificationReplyTo(String app) {
    return 'Antwoorden in $app';
  }

  @override
  String get notificationSend => 'Versturen';

  @override
  String get doNotDisturb => 'Niet storen';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Houdt $device stil';
  }

  @override
  String get doNotDisturbOn => 'Aan';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Uit op $device';
  }

  @override
  String get doNotDisturbOff => 'Uit';

  @override
  String get battery => 'Batterij';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'Op batterij';

  @override
  String get batteryCharging => 'Wordt opgeladen';

  @override
  String get batteryChargingUsb => 'Wordt opgeladen via usb';

  @override
  String get batteryChargingWireless => 'Wordt draadloos opgeladen';

  @override
  String get notificationAgeNow => 'nu';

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
      other: '$count u',
      one: '1 u',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Gisteren';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '1 d',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed =>
      'Kon niet versturen. Probeer het opnieuw.';

  @override
  String get launcherSearch => 'Apps zoeken';

  @override
  String get launcherPinned => 'Vastgezet in het Dock';

  @override
  String get launcherNotPinned => 'Niet vastgezet';

  @override
  String get launcherOpenWindows => 'Geopende vensters';

  @override
  String get launcherRecent => 'Recent';

  @override
  String get launcherNoApps => 'Geen apps beschikbaar';

  @override
  String get launcherNoMatches => 'Geen passende apps';

  @override
  String get launcherAllApps => 'Alle apps';

  @override
  String get launcherResults => 'Zoekresultaten';

  @override
  String get launcherKeys => 'Enter om te openen   ·   Esc om te sluiten';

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
  String get appLaunch => 'Openen';

  @override
  String appOpenNamed(String app) {
    return '$app openen';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Activeren';

  @override
  String get windowRestore => 'Herstellen';

  @override
  String get windowMinimize => 'Minimaliseren';

  @override
  String get dockLauncher => 'App-starter';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Dock verbergen';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meldingen, $count nieuwe',
      one: 'Meldingen, 1 nieuwe',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Batterij $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count van $app',
      one: 'Nog 1 van $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Minder tonen';

  @override
  String get notificationsOngoing => 'Actief';

  @override
  String get mediaNowPlaying => 'Speelt nu';

  @override
  String get mediaPlay => 'Afspelen';

  @override
  String get mediaPause => 'Pauzeren';

  @override
  String get mediaNext => 'Volgende';

  @override
  String get mediaPrevious => 'Vorige';

  @override
  String mediaPosition(String position, String duration) {
    return '$position van $duration';
  }

  @override
  String get mediaPositionLabel => 'Positie';

  @override
  String notificationProgress(int percent) {
    return '$percent% klaar';
  }

  @override
  String get notificationInProgress => 'Bezig';

  @override
  String get mediaUnknownTitle => 'Onbekende titel';

  @override
  String get takeScreenshot => 'Schermafbeelding maken';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Dempen';

  @override
  String get soundChooseOutput => 'Kiezen waar geluid wordt afgespeeld';

  @override
  String get soundPlayHere => 'Geluid hier afspelen';

  @override
  String get panelSettings => 'Instellingen';
}
