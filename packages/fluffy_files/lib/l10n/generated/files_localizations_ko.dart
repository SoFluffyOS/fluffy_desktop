// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class FilesLocalizationsKo extends FilesLocalizations {
  FilesLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name($keys)';
  }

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
  String get filesOpenItsFolder => '들어 있는 폴더 열기';

  @override
  String get filesFilterFolder => '이 폴더에서 검색';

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
  String get filesOpenWith => '연결 프로그램';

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
  String get filesShare => '공유…';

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
  String get filesExtract => '압축 풀기';

  @override
  String get filesCompress => 'ZIP 파일로 압축';

  @override
  String get filesArchiveName => '압축 파일';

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
  String get filesProperties => '속성';

  @override
  String get filesContains => '내용';

  @override
  String filesInside(int files, int folders) {
    final intl.NumberFormat filesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String filesString = filesNumberFormat.format(files);
    final intl.NumberFormat foldersNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String foldersString = foldersNumberFormat.format(folders);

    String _temp0 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '파일 $filesString개',
      one: '파일 1개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '폴더 $foldersString개',
      one: '폴더 1개',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size($bytesString바이트)',
      one: '$size(1바이트)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside => '읽을 수 없는 폴더가 있어 실제로는 더 많을 수 있습니다.';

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
  String get filesUndoExtract => '압축 풀기 실행 취소';

  @override
  String get filesUndoCompress => '압축 실행 취소';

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
  String get filesProblemUnreadable => '파일이 손상되었거나 여기서 열 수 없는 방식으로 압축되었어요.';

  @override
  String get filesProblemLocked => '비밀번호가 걸린 ZIP 파일이에요.';

  @override
  String get filesProblemWrongPassword => '비밀번호가 맞지 않아요.';

  @override
  String filesPasswordTitle(String name) {
    return '\'$name\'의 비밀번호';
  }

  @override
  String get filesPassword => '비밀번호';

  @override
  String get filesPasswordShow => '비밀번호 표시';

  @override
  String get filesPasswordHide => '비밀번호 숨기기';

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
      'extract': '“$name”의 압축을 풀지 못했어요',
      'compress': '“$name”을(를) 압축하지 못했어요',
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
      'extract': '항목의 압축을 풀지 못했어요',
      'compress': '항목을 압축하지 못했어요',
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
      other: '항목 $count개의 압축을 풀지 못했어요',
      one: '항목 1개의 압축을 풀지 못했어요',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 압축하지 못했어요',
      one: '항목 1개를 압축하지 못했어요',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 실패',
      one: '항목 1개 실패',
    );
    String _temp8 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'extract': '$_temp5',
      'compress': '$_temp6',
      'other': '$_temp7',
    });
    return '$_temp8';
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
      'extracting': '“$name” 압축 푸는 중',
      'extracted': '“$name” 압축 풂',
      'compressing': '“$name” 압축 중',
      'compressed': '“$name” 압축함',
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
      other: '항목 $count개 압축 푸는 중',
      one: '항목 1개 압축 푸는 중',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 압축 풂',
      one: '항목 1개 압축 풂',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 압축 중',
      one: '항목 1개 압축 중',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 압축함',
      one: '항목 1개 압축함',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
    );
    String _temp15 = intl.Intl.selectLogic(step, {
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
      'extracting': '$_temp10',
      'extracted': '$_temp11',
      'compressing': '$_temp12',
      'compressed': '$_temp13',
      'other': '$_temp14',
    });
    return '$_temp15';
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
  String get filesSearching => '하위 폴더 검색 중…';

  @override
  String get filesSearchingStill => '하위 폴더 검색 중…';

  @override
  String get filesFoundMore => '먼저 찾은 항목만 표시됨';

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
    return '$folder에서 검색';
  }

  @override
  String get filesCloseFilter => '검색 닫기';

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
