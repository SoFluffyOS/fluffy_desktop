// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ShellLocalizationsEs extends ShellLocalizations {
  ShellLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get switcherCancel => 'Cancelar cambio';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notificationsClose => 'Cerrar notificaciones';

  @override
  String get notificationsClearAll => 'Borrar todo';

  @override
  String get notificationsOpenHere =>
      'Elige una notificación para abrir su app aquí';

  @override
  String get notificationsEmpty => 'No hay notificaciones';

  @override
  String get notificationsEmptyHint => 'Las nuevas aparecen aquí.';

  @override
  String get notificationDismiss => 'Descartar';

  @override
  String notificationReplyTo(String app) {
    return 'Responder a $app';
  }

  @override
  String get notificationSend => 'Enviar';

  @override
  String get doNotDisturb => 'No molestar';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Silenciando $device';
  }

  @override
  String get doNotDisturbOn => 'Activado';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Desactivado en $device';
  }

  @override
  String get doNotDisturbOff => 'Desactivado';

  @override
  String get battery => 'Batería';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String get batteryOnBattery => 'Con batería';

  @override
  String get batteryCharging => 'Cargando';

  @override
  String get batteryChargingUsb => 'Cargando por USB';

  @override
  String get batteryChargingWireless => 'Cargando sin cables';

  @override
  String get notificationAgeNow => 'ahora';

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
  String get notificationAgeYesterday => 'Ayer';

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
  String get notificationSendFailed => 'No se pudo enviar. Inténtalo de nuevo.';

  @override
  String get launcherSearch => 'Buscar apps';

  @override
  String get launcherPinned => 'Fijada en el Dock';

  @override
  String get launcherNotPinned => 'No fijada';

  @override
  String get launcherOpenWindows => 'Ventanas abiertas';

  @override
  String get launcherRecent => 'Recientes';

  @override
  String get launcherNoApps => 'No hay apps disponibles';

  @override
  String get launcherNoMatches => 'Ninguna app coincide';

  @override
  String get launcherAllApps => 'Todas las apps';

  @override
  String get launcherResults => 'Resultados de búsqueda';

  @override
  String get launcherKeys => 'Intro para abrir   ·   Esc para cerrar';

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
  String get appLaunch => 'Abrir';

  @override
  String appOpenNamed(String app) {
    return 'Abrir $app';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => 'Activar';

  @override
  String get windowRestore => 'Restaurar';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get dockLauncher => 'Menú de apps';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Ocultar el Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificaciones, $count nuevas',
      one: 'Notificaciones, 1 nueva',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Batería $level %, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más de $app',
      one: '1 más de $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Mostrar menos';

  @override
  String get notificationsOngoing => 'En curso';

  @override
  String get mediaNowPlaying => 'Reproduciendo';

  @override
  String get mediaPlay => 'Reproducir';

  @override
  String get mediaPause => 'Pausar';

  @override
  String get mediaNext => 'Siguiente';

  @override
  String get mediaPrevious => 'Anterior';

  @override
  String mediaPosition(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get mediaPositionLabel => 'Posición';

  @override
  String notificationProgress(int percent) {
    return '$percent % completado';
  }

  @override
  String get notificationInProgress => 'En curso';

  @override
  String get mediaUnknownTitle => 'Título desconocido';

  @override
  String get takeScreenshot => 'Hacer una captura de pantalla';

  @override
  String get soundVolume => 'Volumen';

  @override
  String get soundMute => 'Silenciar';

  @override
  String get soundChooseOutput => 'Elegir dónde suena';

  @override
  String get soundPlayHere => 'Reproducir el sonido aquí';

  @override
  String get panelSettings => 'Ajustes';
}
