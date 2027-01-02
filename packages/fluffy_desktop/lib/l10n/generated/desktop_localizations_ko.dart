// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class DesktopLocalizationsKo extends DesktopLocalizations {
  DesktopLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appOpen => '열기';

  @override
  String get appOpenNewWindow => '새 창 열기';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · 창 $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => '최대화';

  @override
  String get windowClose => '닫기';

  @override
  String get windowMenu => '창 메뉴';

  @override
  String get windowSnapLeft => '왼쪽에 맞추기';

  @override
  String get windowSnapRight => '오른쪽에 맞추기';

  @override
  String windowOpening(String app) {
    return '$app 여는 중';
  }

  @override
  String get windowAccessDenied => '액세스 거부됨';

  @override
  String get windowDisconnected => '연결 끊김';

  @override
  String get windowLaunchFailed => '앱을 실행할 수 없어요';

  @override
  String get retry => '다시 시도';

  @override
  String get snapLeftHalf => '왼쪽 절반';

  @override
  String get snapRightHalf => '오른쪽 절반';

  @override
  String get snapTopLeft => '왼쪽 위';

  @override
  String get snapTopRight => '오른쪽 위';

  @override
  String get snapBottomLeft => '왼쪽 아래';

  @override
  String get snapBottomRight => '오른쪽 아래';

  @override
  String get snapLeftThird => '왼쪽 1/3';

  @override
  String get snapMiddleThird => '가운데 1/3';

  @override
  String get snapRightThird => '오른쪽 1/3';

  @override
  String get dockShow => 'Dock 보기';

  @override
  String get dockPin => 'Dock에 고정';

  @override
  String get dockUnpin => 'Dock에서 고정 해제';

  @override
  String get launcherShow => '런처 보기';

  @override
  String get launcherClose => '런처 닫기';

  @override
  String get desktop => '데스크톱';

  @override
  String get desktopMenu => '데스크톱 메뉴';

  @override
  String get desktopSettings => '설정';

  @override
  String get desktopLightTheme => '밝은 테마 사용';

  @override
  String get desktopDarkTheme => '어두운 테마 사용';

  @override
  String get desktopSideBySide => '나란히 배열';

  @override
  String get desktopMinimizeAll => '모두 최소화';

  @override
  String desktopNumber(int number) {
    return '데스크톱 $number';
  }

  @override
  String get desktopIconAdd => '데스크톱에 추가';

  @override
  String get desktopIconRemove => '데스크톱에서 제거';

  @override
  String get desktopIconsSmall => '작은 아이콘';

  @override
  String get desktopIconsMedium => '보통 아이콘';

  @override
  String get desktopIconsLarge => '큰 아이콘';

  @override
  String get desktopRefresh => '새로 고침';

  @override
  String get desktopView => '보기';

  @override
  String get desktopArrange => '정렬';

  @override
  String get desktops => '데스크톱';

  @override
  String desktopPosition(int number, int total) {
    return '데스크톱 $number/$total';
  }

  @override
  String get desktopNew => '새 데스크톱';

  @override
  String desktopClose(int number) {
    return '데스크톱 $number 닫기';
  }

  @override
  String get windowMoveToNewDesktop => '새 데스크톱으로 이동';

  @override
  String get windowSnap => '맞추기';

  @override
  String get windowKeepOnTop => '항상 위에 표시';

  @override
  String get windowMoveTo => '이동';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템';

  @override
  String pixels(int value) {
    return '${value}px';
  }

  @override
  String get shortcutsProfileStandard => '표준';

  @override
  String get shortcutsProfileNavigation => '탐색';

  @override
  String get shortcutsShowLauncher => '런처 보기';

  @override
  String get shortcutsShowNotifications => '알림 보기';

  @override
  String get clipboardHistory => '클립보드 기록';

  @override
  String get clipboardEmpty => '아직 복사한 항목이 없습니다';

  @override
  String get clipboardRemove => '텍스트 하나 삭제';

  @override
  String get clipboardClear => '기록 지우기';

  @override
  String get shortcutsScreenshot => '스크린샷 찍기';

  @override
  String get shortcutsNextWindow => '다음 창';

  @override
  String get shortcutsPreviousWindow => '이전 창';

  @override
  String get shortcutsCloseWindow => '창 닫기';

  @override
  String get shortcutsMinimizeWindow => '창 최소화';

  @override
  String get shortcutsToggleMaximize => '최대화 전환';

  @override
  String get shortcutsRestoreWindow => '창 크기 복원';

  @override
  String get shortcutsSnapLeft => '왼쪽에 맞추기';

  @override
  String get shortcutsSnapRight => '오른쪽에 맞추기';

  @override
  String get shortcutsSnapTopLeft => '왼쪽 위에 맞추기';

  @override
  String get shortcutsSnapTopRight => '오른쪽 위에 맞추기';

  @override
  String get shortcutsSnapBottomLeft => '왼쪽 아래에 맞추기';

  @override
  String get shortcutsSnapBottomRight => '오른쪽 아래에 맞추기';

  @override
  String get shortcutsOpenSettings => '설정 열기';

  @override
  String get shortcutsPreviousDesktop => '이전 데스크톱';

  @override
  String get shortcutsNextDesktop => '다음 데스크톱';

  @override
  String get shortcutsMoveToPreviousDesktop => '창을 이전 데스크톱으로 이동';

  @override
  String get shortcutsMoveToNextDesktop => '창을 다음 데스크톱으로 이동';

  @override
  String get shortcutsUnassigned => '지정 안 됨';

  @override
  String get shortcutsReserved => '예약된 단축키예요. 다른 조합을 선택하세요.';

  @override
  String shortcutsTakenBy(String command) {
    return '이미 “$command”에서 사용 중';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => '가장자리로 줄이기';

  @override
  String get prefsDockHide => '포인터가 가장자리에 닿을 때까지 가리기';

  @override
  String get prefsDockOverlap => '창이 위에 겹치도록 두기';

  @override
  String get prefsDockDocked => '가장자리에 붙여 두기';

  @override
  String get prefsEdgeBottom => '아래쪽';

  @override
  String get prefsEdgeLeft => '왼쪽';

  @override
  String get prefsEdgeRight => '오른쪽';

  @override
  String get prefsDockedFit => '아이콘에 맞추기';

  @override
  String get prefsDockedFull => '가장자리 전체 길이';

  @override
  String get prefsWallpaperFill => '채우기';

  @override
  String get prefsWallpaperFit => '맞추기';

  @override
  String get cancel => '취소';

  @override
  String get editorQuickNote => '빠른 메모';

  @override
  String get editorUndo => '실행 취소';

  @override
  String get editorRedo => '다시 실행';

  @override
  String get editorFind => '찾기';

  @override
  String get editorFindNext => '다음 결과';

  @override
  String get editorFindPrevious => '이전 결과';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString/$totalString';
  }

  @override
  String get editorFindNone => '결과 없음';

  @override
  String get editorFindClose => '검색 닫기';

  @override
  String get editorFindReplace => '찾아 바꾸기';

  @override
  String get editorReplaceWith => '바꿀 내용';

  @override
  String get editorReplace => '바꾸기';

  @override
  String get editorReplaceAll => '모두 바꾸기';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString개 바꿈',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => '글자 크기';

  @override
  String get editorSizeSmall => '작게';

  @override
  String get editorSizeDefault => '기본';

  @override
  String get editorSizeLarge => '크게';

  @override
  String get editorSizeExtraLarge => '아주 크게';

  @override
  String get editorNewNote => '새 메모';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count단어',
      one: '1단어',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count자',
      one: '1자',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => '메모리에만 있음';

  @override
  String get editorInMemoryHint => '이 창을 닫으면 초안이 지워져요.';

  @override
  String get editorHint => '입력을 시작하세요…';

  @override
  String get settingsAppearance => '모양';

  @override
  String get settingsDockWindows => 'Dock 및 창';

  @override
  String get settingsShortcuts => '단축키';

  @override
  String get settingsLanguageKeywords => '번역';

  @override
  String get settingsModifiedKeyword => '변경됨';

  @override
  String get settingsTheme => '테마';

  @override
  String get settingsThemeKeywords => '다크 라이트 모드 색상 모양 자동 시스템';

  @override
  String get prefsThemeAutomatic => '자동';

  @override
  String get prefsThemeLight => '라이트';

  @override
  String get prefsThemeDark => '다크';

  @override
  String get settingsAccentColor => '강조 색상';

  @override
  String get settingsAccentColorKeywords => '하이라이트 강조';

  @override
  String get settingsWallpaper => '배경화면';

  @override
  String get settingsWallpaperKeywords => '배경 사진 이미지 그림 사용자 지정 채우기 맞추기';

  @override
  String get settingsTransparency => '투명 효과';

  @override
  String get settingsTransparencyKeywords => '흐림 반투명 유리';

  @override
  String get settingsGlassWindows => '유리 창';

  @override
  String get settingsGlassWindowsKeywords => '리퀴드 글래스 투명 제목 표시줄 흐림';

  @override
  String get settingsIslands => '아일랜드';

  @override
  String get settingsIslandsKeywords => '둥근 패널 카드 간격 레이아웃';

  @override
  String get settingsCornerRadius => '모서리 반경';

  @override
  String get settingsCornerRadiusKeywords => '둥근 모서리 창';

  @override
  String get settingsSpacing => '간격';

  @override
  String get settingsSpacingKeywords => '아일랜드 사이 간격 여백';

  @override
  String get settingsReduceMotion => '동작 줄이기';

  @override
  String get settingsReduceMotionKeywords => '애니메이션 끄기 손쉬운 사용 접근성';

  @override
  String get shortcutsSectionDesktop => '데스크톱';

  @override
  String get shortcutsSectionWindows => '창';

  @override
  String get shortcutsSectionSnap => '창 맞춤';

  @override
  String get shortcutsSectionDesktops => '가상 데스크톱';

  @override
  String get shortcutsShowOverview => '작업 보기 표시';

  @override
  String get overview => '작업 보기';

  @override
  String get overviewClose => '작업 보기 닫기';

  @override
  String get overviewEmpty => '이 데스크톱에 창이 없습니다';

  @override
  String get settingsTouchMode => '터치 모드';

  @override
  String get settingsTouchModeKeywords => '터치스크린 손가락 태블릿 큰 버튼 제목 표시줄';

  @override
  String get settingsShowClock => '시계 보기';

  @override
  String get settingsShowClockKeywords => '날짜 시간';

  @override
  String get settingsDesktopBadge => '전환할 때 데스크톱 이름 표시';

  @override
  String get settingsDesktopBadgeKeywords => '가상 데스크톱 표시';

  @override
  String get settingsDesktopIcons => '데스크톱 아이콘 표시';

  @override
  String get settingsDesktopIconsKeywords => '앱 바로 가기';

  @override
  String get desktopWidgets => '위젯';

  @override
  String get widgetMediaControls => '미디어 컨트롤';

  @override
  String get widgetClock => '시계';

  @override
  String get widgetCalendar => '캘린더';

  @override
  String get widgetBattery => '배터리';

  @override
  String get widgetNothingPlaying => '재생 중인 항목 없음';

  @override
  String get widgetRemove => '위젯 제거';

  @override
  String get settingsMediaWidget => '미디어 컨트롤 표시';

  @override
  String get settingsMediaWidgetKeywords => '음악 노래 플레이어 재생 중';

  @override
  String get settingsDesktopIconSize => '데스크톱 아이콘 크기';

  @override
  String get settingsDesktopIconSizeKeywords => '크게 작게';

  @override
  String get settingsDockBehavior => '창이 Dock을 가릴 때';

  @override
  String get settingsDockBehaviorKeywords => '자동 숨기기 작업 표시줄';

  @override
  String get settingsDockActiveOnly => '활성 창에만 적용';

  @override
  String get settingsDockActiveOnlyKeywords => 'Dock 가림 포커스';

  @override
  String get settingsDockEdge => 'Dock 위치';

  @override
  String get settingsDockEdgeKeywords => '위치';

  @override
  String get settingsDockSize => 'Dock 크기';

  @override
  String get settingsDockSizeKeywords => '아이콘 크게 작게';

  @override
  String get settingsIndicator => '열린 앱 표시';

  @override
  String get settingsIndicatorKeywords => '표시기 점 막대 실행 중 활성 앱 너비 길이';

  @override
  String get settingsIndicatorDot => '점';

  @override
  String get settingsDockedSize => '붙여 둘 때 아이콘 크기';

  @override
  String get settingsDockedSizeKeywords => '띠 작게';

  @override
  String get settingsDockedStyle => '붙여 둘 때 스타일';

  @override
  String get settingsDockedStyleKeywords => '띠 길이';

  @override
  String get settingsMagnify => '포인터를 올리면 확대';

  @override
  String get settingsMagnifyKeywords => 'Dock 확대 크게 아이콘';

  @override
  String get settingsSingleClick => '한 번 클릭으로 파일 열기';

  @override
  String get settingsSingleClickKeywords => '한 번 클릭 두 번 클릭 탐색기 폴더 탭';

  @override
  String get settingsExpandOnGo => '이동할 때 사이드바에서 폴더 펼치기';

  @override
  String get settingsExpandOnGoKeywords => '펼치기 트리 사이드바 폴더 클릭 탐색';

  @override
  String get settingsEdgeSnap => '화면 가장자리에 맞추기';

  @override
  String get settingsEdgeSnapKeywords => '스냅 타일 드래그 모서리';

  @override
  String get settingsLayout => '레이아웃';

  @override
  String get settingsLayoutKeywords => '저장 복원 창 위치';

  @override
  String get settingsRestoreOnStart => '시작할 때 저장된 레이아웃 열기';

  @override
  String get settingsRestoreOnStartKeywords => '시작 시 복원 이어하기';

  @override
  String get settingsPinnedApps => '고정된 앱';

  @override
  String get settingsPinnedAppsKeywords => '고정 고정 해제 작업 표시줄';

  @override
  String get settingsChooseSection => '섹션 선택';

  @override
  String get settingsSearch => '설정 검색';

  @override
  String get settingsNoMatches => '일치하는 설정이 없어요';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $count개',
      one: '결과 1개',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => '변경됨 · 선택하면 초기화';

  @override
  String settingsResetToDefault(String setting) {
    return '$setting을(를) 기본값으로 초기화';
  }

  @override
  String get settingsReset => '초기화';

  @override
  String settingsResetPage(String page) {
    return '$page 초기화';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '$page을(를) 초기화할까요?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return '$setting을(를) 기본값으로 되돌려요.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 페이지에서 바꾼 설정 $count개를 기본값으로 되돌려요.',
      one: '이 페이지에서 바꾼 설정을 기본값으로 되돌려요.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => '레이아웃을 저장했어요';

  @override
  String get settingsLayoutNotSaved => '레이아웃을 저장하지 못했어요';

  @override
  String get settingsLayoutRestored => '레이아웃을 복원했어요';

  @override
  String get settingsLayoutNotRestored => '레이아웃을 복원하지 못했어요';

  @override
  String get settingsLayoutUnreadable =>
      '레이아웃을 읽지 못했어요. 다시 시도하려면 레이아웃 복원을 선택하세요.';

  @override
  String get settingsWindowLayout => '창 레이아웃';

  @override
  String get settingsLayoutHint => '열린 앱과 창 위치를 저장해요. 초안은 메모리에 남아요.';

  @override
  String get settingsSaveLayout => '레이아웃 저장';

  @override
  String get settingsRestoreLayout => '레이아웃 복원';

  @override
  String get settingsPictureUnusable => '이 사진은 사용할 수 없어요.';

  @override
  String get settingsChooseAnother => '다른 사진 선택';

  @override
  String get settingsRemovePicture => '사진 삭제';

  @override
  String get settingsPictureHint => '사진을 사용하려면 파일 앱에서 연 다음 배경화면으로 설정을 선택하세요.';

  @override
  String get settingsChoosePicture => '사진 선택';

  @override
  String get settingsPicture => '사진';

  @override
  String get settingsPictureMore => '사진…';

  @override
  String get shortcutsConflicts => '충돌';

  @override
  String get shortcutsConflictsKeywords => '단축키 키보드 키맵 충돌 중복';

  @override
  String get shortcutsKeyboard => '키보드';

  @override
  String get shortcutsKeyboardKeywords => '키맵 프로필 표준 탐색 프리셋';

  @override
  String get shortcutsCommandKeywords => '키보드 키맵';

  @override
  String get shortcutsCustomKeyword => '사용자 지정';

  @override
  String get shortcutsReset => '단축키 초기화';

  @override
  String get shortcutsResetKeywords => '키보드 키맵 기본값';

  @override
  String get shortcutsProfile => '키맵 프로필';

  @override
  String get shortcutsStandardHint => '문자와 숫자를 사용해요. 명령을 선택하면 편집할 수 있어요.';

  @override
  String get shortcutsNavigationHint =>
      '화살표 키로 창을 맞추고, Page Up 또는 Page Down 키로 전환해요.';

  @override
  String get shortcutsPromptDesktop =>
      'Ctrl이나 Alt가 들어간 단축키 또는 기능 키를 누르거나, 아래에서 선택하세요.';

  @override
  String get shortcutsPromptApp => '단축키를 누르거나 아래에서 선택하세요.';

  @override
  String get shortcutsPromptMany =>
      '단축키를 누르세요. 적용은 이 단축키만 남기고, 추가는 다른 단축키도 유지해요.';

  @override
  String get shortcutsEditCustom => '사용자 지정 단축키 편집';

  @override
  String get shortcutsEdit => '단축키 편집';

  @override
  String get shortcutsResetTitle => '단축키를 초기화할까요?';

  @override
  String shortcutsResetBody(String profile) {
    return '$profile 프로필과 앱 단축키에서 바꾼 내용을 지워요. 다른 프로필의 단축키는 그대로 유지돼요.';
  }

  @override
  String get shortcutsAdd => '추가';

  @override
  String get shortcutsApply => '적용';

  @override
  String get shortcutsMoveHere => '여기로 옮기기';

  @override
  String get shortcutsChoose => '단축키 선택';

  @override
  String get shortcutsUnassign => '지정 해제';

  @override
  String get shortcutsUseDefault => '기본값 사용';

  @override
  String shortcutsRemove(String keys) {
    return '$keys 제거';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '단축키 $count개가 여러 명령을 실행해요',
      one: '단축키 1개가 명령 2개를 실행해요',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => '변경';
}
