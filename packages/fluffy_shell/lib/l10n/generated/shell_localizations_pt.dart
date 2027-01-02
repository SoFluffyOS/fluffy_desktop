// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class ShellLocalizationsPt extends ShellLocalizations {
  ShellLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get switcherCancel => 'Cancelar troca de janela';

  @override
  String get notifications => 'Notificações';

  @override
  String get notificationsClose => 'Fechar notificações';

  @override
  String get notificationsClearAll => 'Limpar tudo';

  @override
  String get notificationsOpenHere =>
      'Selecione uma notificação para abrir o app dela aqui';

  @override
  String get notificationsEmpty => 'Nenhuma notificação';

  @override
  String get notificationsEmptyHint => 'As novas aparecem aqui.';

  @override
  String get notificationDismiss => 'Dispensar';

  @override
  String notificationReplyTo(String app) {
    return 'Responder no $app';
  }

  @override
  String get notificationSend => 'Enviar';

  @override
  String get doNotDisturb => 'Não perturbe';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Silenciando $device';
  }

  @override
  String get doNotDisturbOn => 'Ativado';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Desativado em $device';
  }

  @override
  String get doNotDisturbOff => 'Desativado';

  @override
  String get battery => 'Bateria';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => 'Usando a bateria';

  @override
  String get batteryCharging => 'Carregando';

  @override
  String get batteryChargingUsb => 'Carregando via USB';

  @override
  String get batteryChargingWireless => 'Carregando sem fio';

  @override
  String get notificationAgeNow => 'agora';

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
  String get notificationAgeYesterday => 'Ontem';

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
      'Não foi possível enviar. Tente novamente.';

  @override
  String get launcherSearch => 'Buscar apps';

  @override
  String get launcherPinned => 'Fixado no Dock';

  @override
  String get launcherNotPinned => 'Não fixado';

  @override
  String get launcherOpenWindows => 'Janelas abertas';

  @override
  String get launcherRecent => 'Recentes';

  @override
  String get launcherNoApps => 'Nenhum app disponível';

  @override
  String get launcherNoMatches => 'Nenhum app encontrado';

  @override
  String get launcherAllApps => 'Todos os apps';

  @override
  String get launcherResults => 'Resultados da busca';

  @override
  String get launcherKeys => 'Enter para abrir   ·   Esc para fechar';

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
  String get windowActivate => 'Ativar';

  @override
  String get windowRestore => 'Restaurar';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get dockLauncher => 'Inicializador';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get dockHide => 'Ocultar o Dock';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificações, $count novas',
      one: 'Notificações, 1 nova',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Bateria $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count de $app',
      one: 'Mais 1 de $app',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => 'Mostrar menos';

  @override
  String get notificationsOngoing => 'Em andamento';

  @override
  String get mediaNowPlaying => 'Tocando agora';

  @override
  String get mediaPlay => 'Reproduzir';

  @override
  String get mediaPause => 'Pausar';

  @override
  String get mediaNext => 'Próxima';

  @override
  String get mediaPrevious => 'Anterior';

  @override
  String mediaPosition(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get mediaPositionLabel => 'Posição';

  @override
  String notificationProgress(int percent) {
    return '$percent% concluído';
  }

  @override
  String get notificationInProgress => 'Em andamento';

  @override
  String get mediaUnknownTitle => 'Título desconhecido';

  @override
  String get takeScreenshot => 'Capturar a tela';

  @override
  String get soundVolume => 'Volume';

  @override
  String get soundMute => 'Silenciar';

  @override
  String get soundChooseOutput => 'Escolher onde o som toca';

  @override
  String get soundPlayHere => 'Tocar o som aqui';

  @override
  String get panelSettings => 'Configurações';
}
