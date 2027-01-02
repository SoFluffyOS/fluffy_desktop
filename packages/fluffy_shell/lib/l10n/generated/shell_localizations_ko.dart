// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shell_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class ShellLocalizationsKo extends ShellLocalizations {
  ShellLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get switcherCancel => '전환 취소';

  @override
  String get notifications => '알림';

  @override
  String get notificationsClose => '알림 닫기';

  @override
  String get notificationsClearAll => '모두 지우기';

  @override
  String get notificationsOpenHere => '알림을 선택하면 여기서 해당 앱이 열려요';

  @override
  String get notificationsEmpty => '알림 없음';

  @override
  String get notificationsEmptyHint => '새 알림이 여기에 표시돼요.';

  @override
  String get notificationDismiss => '닫기';

  @override
  String notificationReplyTo(String app) {
    return '$app에 답장';
  }

  @override
  String get notificationSend => '보내기';

  @override
  String get doNotDisturb => '방해 금지 모드';

  @override
  String doNotDisturbSilencing(String device) {
    return '$device 기기 무음 중';
  }

  @override
  String get doNotDisturbOn => '켜짐';

  @override
  String doNotDisturbOffOn(String device) {
    return '$device 기기에서 꺼짐';
  }

  @override
  String get doNotDisturbOff => '꺼짐';

  @override
  String get battery => '배터리';

  @override
  String batteryLevel(int level) {
    return '$level%';
  }

  @override
  String get batteryOnBattery => '배터리 사용 중';

  @override
  String get batteryCharging => '충전 중';

  @override
  String get batteryChargingUsb => 'USB로 충전 중';

  @override
  String get batteryChargingWireless => '무선 충전 중';

  @override
  String get notificationAgeNow => '방금';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => '어제';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String get notificationSendFailed => '보내지 못했어요. 다시 시도하세요.';

  @override
  String get launcherSearch => '앱 검색';

  @override
  String get launcherPinned => 'Dock에 고정됨';

  @override
  String get launcherNotPinned => '고정 안 됨';

  @override
  String get launcherOpenWindows => '열린 창';

  @override
  String get launcherRecent => '최근';

  @override
  String get launcherNoApps => '사용할 수 있는 앱이 없어요';

  @override
  String get launcherNoMatches => '일치하는 앱이 없어요';

  @override
  String get launcherAllApps => '모든 앱';

  @override
  String get launcherResults => '검색 결과';

  @override
  String get launcherKeys => 'Enter 키로 열기   ·   Esc 키로 닫기';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '앱 $count개',
    );
    return '$_temp0';
  }

  @override
  String get appLaunch => '실행';

  @override
  String appOpenNamed(String app) {
    return '$app 열기';
  }

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String get windowActivate => '앞으로 가져오기';

  @override
  String get windowRestore => '이전 크기로 복원';

  @override
  String get windowMinimize => '최소화';

  @override
  String get dockLauncher => '런처';

  @override
  String withKeys(String name, String keys) {
    return '$name($keys)';
  }

  @override
  String get dockHide => 'Dock 가리기';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '알림, 새 알림 $count개',
    );
    return '$_temp0';
  }

  @override
  String batteryLabel(int level, String state) {
    return '배터리 $level%, $state';
  }

  @override
  String notificationsMoreFrom(int count, String app) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$app에서 $count개 더',
    );
    return '$_temp0';
  }

  @override
  String get notificationsShowLess => '간략히 보기';

  @override
  String get notificationsOngoing => '진행 중';

  @override
  String get mediaNowPlaying => '재생 중';

  @override
  String get mediaPlay => '재생';

  @override
  String get mediaPause => '일시정지';

  @override
  String get mediaNext => '다음';

  @override
  String get mediaPrevious => '이전';

  @override
  String mediaPosition(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaPositionLabel => '재생 위치';

  @override
  String notificationProgress(int percent) {
    return '$percent% 완료';
  }

  @override
  String get notificationInProgress => '진행 중';

  @override
  String get mediaUnknownTitle => '알 수 없는 제목';

  @override
  String get takeScreenshot => '스크린샷 찍기';

  @override
  String get soundVolume => '볼륨';

  @override
  String get soundMute => '음소거';

  @override
  String get soundChooseOutput => '소리를 재생할 기기 선택';

  @override
  String get soundPlayHere => '여기서 소리 재생';

  @override
  String get panelSettings => '설정';
}
