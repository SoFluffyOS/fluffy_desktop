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
  String get windowMoveTo => '이동';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템';

  @override
  String withKeys(String name, String keys) {
    return '$name($keys)';
  }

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
  String get filesTitle => '파일';

  @override
  String get filesNewTab => '새 탭';

  @override
  String get filesCloseTab => '탭 닫기';

  @override
  String get filesReopenTab => '닫은 탭 다시 열기';

  @override
  String get filesNextTab => '다음 탭';

  @override
  String get filesPreviousTab => '이전 탭';

  @override
  String get filesOpenFolderInNewTab => '새 탭에서 폴더 열기';

  @override
  String get filesFilterFolder => '이 폴더 필터링';

  @override
  String get filesTypeLocation => '위치 입력';

  @override
  String get filesBack => '뒤로';

  @override
  String get filesForward => '앞으로';

  @override
  String get filesUpOneLevel => '상위 폴더로';

  @override
  String get filesOpen => '열기';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 탭에서 각각 열기',
      one: '새 탭에서 열기',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => '미리 보기';

  @override
  String get filesSetAsWallpaper => '배경화면으로 설정';

  @override
  String get filesCut => '잘라내기';

  @override
  String get filesCopy => '복사';

  @override
  String get filesPaste => '붙여넣기';

  @override
  String filesPasteNamed(String name) {
    return '“$name” 붙여넣기';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 붙여넣기',
      one: '항목 1개 붙여넣기',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => '폴더에 붙여넣기';

  @override
  String get filesRename => '이름 바꾸기';

  @override
  String get filesMoveToTrash => '휴지통으로 이동';

  @override
  String get filesMoveToRecycleBin => '휴지통으로 이동';

  @override
  String get filesDeletePermanently => '영구 삭제';

  @override
  String get filesDelete => '삭제';

  @override
  String get filesPinToSidebar => '사이드바에 고정';

  @override
  String get filesUnpinFromSidebar => '사이드바에서 고정 해제';

  @override
  String get filesCopyPath => '경로 복사';

  @override
  String get filesRestore => '복원';

  @override
  String get filesEmptyTrash => '휴지통 비우기';

  @override
  String get filesRefresh => '새로 고침';

  @override
  String get filesNewFolder => '새 폴더';

  @override
  String get filesNewFolderName => '새 폴더';

  @override
  String filesNewFolderNumbered(int number) {
    return '새 폴더 ($number)';
  }

  @override
  String get filesUndo => '실행 취소';

  @override
  String get filesUndoNewFolder => '새 폴더 실행 취소';

  @override
  String get filesUndoRename => '이름 바꾸기 실행 취소';

  @override
  String get filesUndoTrash => '휴지통으로 이동 실행 취소';

  @override
  String get filesUndoMove => '이동 실행 취소';

  @override
  String get filesUndoCopy => '복사 실행 취소';

  @override
  String filesUndoFailed(String problem) {
    return '이 변경 사항은 더 이상 실행 취소할 수 없어요. $problem';
  }

  @override
  String get filesSelectAll => '전체 선택';

  @override
  String get filesViewList => '목록';

  @override
  String get filesViewGrid => '격자';

  @override
  String get filesViewDetails => '자세히';

  @override
  String get filesSortByName => '이름순 정렬';

  @override
  String get filesSortByModified => '수정한 날짜순 정렬';

  @override
  String get filesSortBySize => '크기순 정렬';

  @override
  String get filesSortByType => '유형순 정렬';

  @override
  String get filesShowHidden => '숨김 파일 보기';

  @override
  String get filesHideHidden => '숨김 파일 가리기';

  @override
  String get filesMoreActions => '기타 작업';

  @override
  String get filesActions => '작업';

  @override
  String get filesSort => '정렬';

  @override
  String get filesView => '보기';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => '이름';

  @override
  String get filesDateModified => '수정한 날짜';

  @override
  String get filesSize => '크기';

  @override
  String get filesType => '유형';

  @override
  String get filesClearSelection => '선택 해제';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 선택됨',
      one: '1개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => '액세스 허용';

  @override
  String get filesReconnect => '다시 연결';

  @override
  String filesRecycleOneTitle(String name) {
    return '“$name”을(를) 휴지통으로 이동할까요?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 휴지통으로 이동할까요?',
      one: '항목 1개를 휴지통으로 이동할까요?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody => '휴지통에서 복원할 수 있지만, 실행 취소로는 되돌릴 수 없어요.';

  @override
  String filesDeleteOneTitle(String name) {
    return '“$name”을(를) 영구 삭제할까요?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 영구 삭제할까요?',
      one: '항목 1개를 영구 삭제할까요?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => '이 작업은 실행 취소할 수 없어요.';

  @override
  String get filesDeleteForeverBody => '휴지통으로 이동하지 않으며, 이 작업은 실행 취소할 수 없어요.';

  @override
  String filesEmptyTrashTitle(String place) {
    return '$place의 휴지통을 비울까요?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개가 영구 삭제돼요. 이 작업은 실행 취소할 수 없어요.',
      one: '항목 1개가 영구 삭제돼요. 이 작업은 실행 취소할 수 없어요.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name은(는) 배경화면으로 쓰기에 너무 커요.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name은(는) 배경화면으로 쓸 수 없어요.';
  }

  @override
  String filesNotFound(String location) {
    return '$location을(를) 찾을 수 없어요';
  }

  @override
  String get filesNoSources => '표시할 파일이 없어요';

  @override
  String get filesNoSourcesBody => '이 데스크톱에는 파일 소스가 없어요.';

  @override
  String filesToday(String time) {
    return '오늘 $time';
  }

  @override
  String filesYesterday(String time) {
    return '어제 $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name”이(가) 더 이상 없어요.';
  }

  @override
  String get filesProblemNotFoundItem => '이 항목은 더 이상 없어요.';

  @override
  String filesProblemExists(String name) {
    return '“$name”이라는 이름의 항목이 이미 있어요.';
  }

  @override
  String get filesProblemExistsItem => '같은 이름의 항목이 이미 있어요.';

  @override
  String get filesProblemDenied => '여기서 이 작업을 할 권한이 없어요.';

  @override
  String get filesProblemNoSpace => '공간이 부족해요.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place에 공간이 부족해요.';
  }

  @override
  String get filesProblemInvalidName => '이 이름은 사용할 수 없어요.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name”은(는) 이름으로 사용할 수 없어요. \\ / : * ? \" < > | 문자와 끝에 오는 마침표나 공백은 피하세요.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name”이(가) 사용 중이에요. 닫은 후 다시 시도하세요.';
  }

  @override
  String get filesProblemBusyItem => '이 항목이 사용 중이에요. 닫은 후 다시 시도하세요.';

  @override
  String get filesProblemUnsupported => '이 위치에서는 지원하지 않는 작업이에요.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place이(가) 연결되어 있지 않아요.';
  }

  @override
  String get filesProblemDisconnectedDevice => '기기가 연결되어 있지 않아요.';

  @override
  String get filesProblemCancelled => '중지됨.';

  @override
  String get filesProblemFailed => '문제가 발생했어요. 다시 시도하세요.';

  @override
  String get cancel => '취소';

  @override
  String get ok => '확인';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '“$name”을(를) 복사하지 못했어요',
      'move': '“$name”을(를) 이동하지 못했어요',
      'trash': '“$name”을(를) 휴지통으로 이동하지 못했어요',
      'delete': '“$name”을(를) 삭제하지 못했어요',
      'restore': '“$name”을(를) 복원하지 못했어요',
      'other': '“$name” 작업을 완료하지 못했어요',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '항목을 복사하지 못했어요',
      'move': '항목을 이동하지 못했어요',
      'trash': '항목을 휴지통으로 이동하지 못했어요',
      'delete': '항목을 삭제하지 못했어요',
      'restore': '항목을 복원하지 못했어요',
      'other': '항목 작업을 완료하지 못했어요',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 복사하지 못했어요',
      one: '항목 1개를 복사하지 못했어요',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 이동하지 못했어요',
      one: '항목 1개를 이동하지 못했어요',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 휴지통으로 이동하지 못했어요',
      one: '항목 1개를 휴지통으로 이동하지 못했어요',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 삭제하지 못했어요',
      one: '항목 1개를 삭제하지 못했어요',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 복원하지 못했어요',
      one: '항목 1개를 복원하지 못했어요',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 실패',
      one: '항목 1개 실패',
    );
    String _temp6 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'other': '$_temp5',
    });
    return '$_temp6';
  }

  @override
  String filesConflictFolder(String name) {
    return '“$name”이라는 이름의 폴더가 이미 있어요';
  }

  @override
  String filesConflictItem(String name) {
    return '“$name”이라는 이름의 항목이 이미 있어요';
  }

  @override
  String get filesConflictForAll => '모든 충돌에 적용';

  @override
  String get filesSkip => '건너뛰기';

  @override
  String get filesKeepBoth => '모두 유지';

  @override
  String get filesMerge => '병합';

  @override
  String get filesReplace => '바꾸기';

  @override
  String get filesMergeHint => '병합하면 두 폴더의 항목을 합쳐요. 이름이 같은 파일은 하나씩 물어봐요.';

  @override
  String get filesReplaceHint => '바꾸면 지금 있는 항목은 가능한 경우 휴지통으로 이동해요.';

  @override
  String get filesIncoming => '가져오는 항목';

  @override
  String get filesIncomingNewer => '가져오는 항목 · 더 최신';

  @override
  String get filesAlreadyHere => '기존 항목';

  @override
  String get filesAlreadyHereNewer => '기존 항목 · 더 최신';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name” 복사 중',
      'copied': '“$name” 복사함',
      'moving': '“$name” 이동 중',
      'moved': '“$name” 이동함',
      'trashing': '“$name”을(를) 휴지통으로 이동 중',
      'trashed': '“$name”을(를) 휴지통으로 이동함',
      'deleting': '“$name” 삭제 중',
      'deleted': '“$name” 삭제함',
      'restoring': '“$name” 복원 중',
      'restored': '“$name” 복원함',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '“$name”을(를) $target에 복사 중',
      'copied': '“$name”을(를) $target에 복사함',
      'moving': '“$name”을(를) $target(으)로 이동 중',
      'moved': '“$name”을(를) $target(으)로 이동함',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 복사 중',
      one: '항목 1개 복사 중',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 복사함',
      one: '항목 1개 복사함',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 이동 중',
      one: '항목 1개 이동 중',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 이동함',
      one: '항목 1개 이동함',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 휴지통으로 이동 중',
      one: '항목 1개를 휴지통으로 이동 중',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 휴지통으로 이동함',
      one: '항목 1개를 휴지통으로 이동함',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 삭제 중',
      one: '항목 1개 삭제 중',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 삭제함',
      one: '항목 1개 삭제함',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 복원 중',
      one: '항목 1개 복원 중',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 복원함',
      one: '항목 1개 복원함',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
    );
    String _temp11 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'trashing': '$_temp4',
      'trashed': '$_temp5',
      'deleting': '$_temp6',
      'deleted': '$_temp7',
      'restoring': '$_temp8',
      'restored': '$_temp9',
      'other': '$_temp10',
    });
    return '$_temp11';
  }

  @override
  String filesOperationManyTo(String step, int count, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 $target에 복사 중',
      one: '항목 1개를 $target에 복사 중',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 $target에 복사함',
      one: '항목 1개를 $target에 복사함',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 $target(으)로 이동 중',
      one: '항목 1개를 $target(으)로 이동 중',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 $target(으)로 이동함',
      one: '항목 1개를 $target(으)로 이동함',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
    );
    String _temp5 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'other': '$_temp4',
    });
    return '$_temp5';
  }

  @override
  String filesSelectedOf(int count, int selected) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 중 $selected개 선택됨',
      one: '항목 1개 중 $selected개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 숨겨짐',
      one: '1개 숨겨짐',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => '필터링됨';

  @override
  String get filesReadOnly => '읽기 전용';

  @override
  String get filesSomeFailed => '일부 항목 실패';

  @override
  String get filesOperationsDone => '완료';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 $count개',
      one: '작업 1개',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return '파일 작업: $status';
  }

  @override
  String get filesOperations => '파일 작업';

  @override
  String get filesOperationsHeading => '작업';

  @override
  String get filesClearFinished => '완료된 작업 지우기';

  @override
  String filesProgressItems(int done, int total) {
    return '$done/$total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done/$total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 처리 후 중지됨',
      one: '항목 1개 처리 후 중지됨',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => '완료됨';

  @override
  String get filesStop => '중지';

  @override
  String get filesShowDetails => '자세히';

  @override
  String get filesKindFolder => '폴더';

  @override
  String get filesKindFile => '파일';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext 텍스트',
      'code': '$ext 소스 파일',
      'image': '$ext 이미지',
      'audio': '$ext 오디오',
      'video': '$ext 비디오',
      'archive': '$ext 압축 파일',
      'document': '$ext 문서',
      'other': '$ext 파일',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => '항목 작업';

  @override
  String get filesFolderActions => '폴더 작업';

  @override
  String filesNeedsPermission(String place) {
    return '$place에 권한이 필요해요';
  }

  @override
  String filesNotConnected(String place) {
    return '$place이(가) 연결되어 있지 않아요';
  }

  @override
  String get filesAllowAccessHint => '액세스를 허용하면 파일 앱에서 여기 있는 파일을 보고 바꿀 수 있어요.';

  @override
  String get filesReconnectHint => '다시 연결하면 파일을 다시 볼 수 있어요.';

  @override
  String get filesFix => '해결';

  @override
  String get filesTryAgain => '다시 시도';

  @override
  String get filesNoPermissionFolder => '이 폴더를 열 권한이 없어요';

  @override
  String get filesFolderGone => '이 폴더는 더 이상 없어요';

  @override
  String get filesFolderGoneHint => '이동되었거나 이름이 바뀌었거나 삭제되었을 수 있어요.';

  @override
  String get filesCantBrowse => '이 위치는 둘러볼 수 없어요';

  @override
  String get filesCantOpenFolder => '이 폴더를 열지 못했어요';

  @override
  String get filesCantOpenFolderHint => '아직 사용할 수 있는지 확인한 후 다시 시도하세요.';

  @override
  String get filesGoBack => '돌아가기';

  @override
  String filesGoTo(String place) {
    return '$place(으)로 이동';
  }

  @override
  String get filesTrashEmpty => '휴지통이 비어 있어요';

  @override
  String get filesTrashEmptyHint => '휴지통으로 이동한 항목은 휴지통을 비울 때까지 여기에 남아 있어요.';

  @override
  String filesNoMatches(String filter) {
    return '“$filter”와(과) 일치하는 항목이 없어요';
  }

  @override
  String get filesFolderEmpty => '이 폴더는 비어 있어요';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '숨김 항목 $count개가 표시되지 않았어요.',
      one: '숨김 항목 1개가 표시되지 않았어요.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, 오름차순 정렬됨';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, 내림차순 정렬됨';
  }

  @override
  String get filesColumnFrom => '원래 위치';

  @override
  String get filesColumnDeleted => '삭제한 날짜';

  @override
  String get filesItemCut => '잘라냄';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, $place에서 삭제됨';
  }

  @override
  String get filesTrash => '휴지통';

  @override
  String filesFilterNamed(String folder) {
    return '$folder 필터링';
  }

  @override
  String get filesCloseFilter => '필터 닫기';

  @override
  String get filesHideSidebar => '사이드바 가리기';

  @override
  String get filesShowSidebar => '사이드바 보기';

  @override
  String get filesLocation => '위치';

  @override
  String get filesEditLocation => '위치 편집';

  @override
  String filesFoldersIn(String folder) {
    return '$folder의 폴더';
  }

  @override
  String get filesCantList => '이 폴더의 목록을 가져오지 못했어요';

  @override
  String get filesNoFoldersInside => '안에 폴더가 없어요';

  @override
  String get filesNoMatchingFolders => '일치하는 폴더가 없어요';

  @override
  String get filesFilterFolders => '폴더 필터링';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => '다른 탭 닫기';

  @override
  String get filesCloseTabsRight => '오른쪽 탭 닫기';

  @override
  String get filesCloseAllTabs => '모두 닫기';

  @override
  String get filesCloseThisTab => '이 탭 닫기';

  @override
  String get filesTab => '탭';

  @override
  String get filesTabs => '탭';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '탭 $count개',
      one: '탭 1개',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, 탭 $number/$total';
  }

  @override
  String get filesPlaces => '위치';

  @override
  String filesPreviewOf(String name) {
    return '$name 미리 보기';
  }

  @override
  String get filesClosePreview => '미리 보기 닫기';

  @override
  String filesModifiedAt(String date) {
    return '수정: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return '처음 $size만 표시해요.';
  }

  @override
  String get filesEditCopy => '사본 편집';

  @override
  String get filesCantPreview => '이 파일은 미리 볼 수 없어요';

  @override
  String get filesCantShowImage => '이 이미지는 표시할 수 없어요';

  @override
  String get filesPlaceHome => '홈';

  @override
  String get filesPlaceDesktop => '데스크톱';

  @override
  String get filesPlaceDocuments => '문서';

  @override
  String get filesPlaceDownloads => '다운로드';

  @override
  String get filesPlacePictures => '사진';

  @override
  String get filesPlaceMusic => '음악';

  @override
  String get filesPlaceVideos => '동영상';

  @override
  String get filesPlace => '위치';

  @override
  String get filesMoveUp => '위로 이동';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, 접힘';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, 펼쳐짐';
  }

  @override
  String get filesClosePlaces => '위치 닫기';

  @override
  String get filesPinned => '고정됨';

  @override
  String filesNeedsPermissionLong(String place) {
    return '파일 앱에서 $place을(를) 표시하려면 권한이 필요해요.';
  }

  @override
  String get filesAllFiles => '모든 파일';

  @override
  String get filesCantOpenRetry => '이 폴더를 열지 못했어요. 다시 시도';

  @override
  String get filesCantOpenShort => '열지 못함';

  @override
  String get editorQuickNote => '빠른 메모';

  @override
  String get editorUndo => '실행 취소';

  @override
  String get editorRedo => '다시 실행';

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

  @override
  String get filesDriveLocal => '로컬 디스크';

  @override
  String get filesDriveUsb => 'USB 드라이브';

  @override
  String get filesDriveNetwork => '네트워크 드라이브';

  @override
  String get filesDriveDisc => '디스크 드라이브';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
