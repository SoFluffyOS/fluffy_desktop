// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class DesktopLocalizationsJa extends DesktopLocalizations {
  DesktopLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appOpen => '開く';

  @override
  String get appOpenNewWindow => '新しいウインドウを開く';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · ウインドウ $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => '最大化';

  @override
  String get windowClose => '閉じる';

  @override
  String get windowMenu => 'ウインドウメニュー';

  @override
  String get windowSnapLeft => '左にスナップ';

  @override
  String get windowSnapRight => '右にスナップ';

  @override
  String windowOpening(String app) {
    return '$app を開いています';
  }

  @override
  String get windowAccessDenied => 'アクセスが拒否されました';

  @override
  String get windowDisconnected => '接続が切断されました';

  @override
  String get windowLaunchFailed => 'アプリを起動できませんでした';

  @override
  String get retry => '再試行';

  @override
  String get snapLeftHalf => '左半分';

  @override
  String get snapRightHalf => '右半分';

  @override
  String get snapTopLeft => '左上';

  @override
  String get snapTopRight => '右上';

  @override
  String get snapBottomLeft => '左下';

  @override
  String get snapBottomRight => '右下';

  @override
  String get dockShow => 'Dock を表示';

  @override
  String get dockPin => 'Dock に固定';

  @override
  String get dockUnpin => 'Dock から固定解除';

  @override
  String get launcherShow => 'ランチャーを表示';

  @override
  String get launcherClose => 'ランチャーを閉じる';

  @override
  String get desktop => 'デスクトップ';

  @override
  String get desktopMenu => 'デスクトップメニュー';

  @override
  String get desktopSettings => '設定';

  @override
  String get desktopLightTheme => 'ライトテーマを使用';

  @override
  String get desktopDarkTheme => 'ダークテーマを使用';

  @override
  String get desktopSideBySide => '左右に並べて表示';

  @override
  String get desktopMinimizeAll => 'すべて最小化';

  @override
  String desktopNumber(int number) {
    return 'デスクトップ $number';
  }

  @override
  String get desktopIconAdd => 'デスクトップに追加';

  @override
  String get desktopIconRemove => 'デスクトップから削除';

  @override
  String get desktopIconsSmall => '小アイコン';

  @override
  String get desktopIconsMedium => '中アイコン';

  @override
  String get desktopIconsLarge => '大アイコン';

  @override
  String get desktopRefresh => '最新の情報に更新';

  @override
  String get desktopView => '表示';

  @override
  String get desktopArrange => '整列';

  @override
  String get desktops => 'デスクトップ';

  @override
  String desktopPosition(int number, int total) {
    return 'デスクトップ $number/$total';
  }

  @override
  String get desktopNew => '新しいデスクトップ';

  @override
  String desktopClose(int number) {
    return 'デスクトップ $number を閉じる';
  }

  @override
  String get windowMoveToNewDesktop => '新しいデスクトップに移動';

  @override
  String get windowSnap => 'スナップ';

  @override
  String get windowMoveTo => '移動先';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => '標準';

  @override
  String get shortcutsProfileNavigation => 'ナビゲーション';

  @override
  String get shortcutsShowLauncher => 'ランチャーを表示';

  @override
  String get shortcutsShowNotifications => '通知を表示';

  @override
  String get shortcutsNextWindow => '次のウインドウ';

  @override
  String get shortcutsPreviousWindow => '前のウインドウ';

  @override
  String get shortcutsCloseWindow => 'ウインドウを閉じる';

  @override
  String get shortcutsMinimizeWindow => 'ウインドウを最小化';

  @override
  String get shortcutsToggleMaximize => '最大化の切り替え';

  @override
  String get shortcutsRestoreWindow => 'ウインドウを元のサイズに戻す';

  @override
  String get shortcutsSnapLeft => '左にスナップ';

  @override
  String get shortcutsSnapRight => '右にスナップ';

  @override
  String get shortcutsSnapTopLeft => '左上にスナップ';

  @override
  String get shortcutsSnapTopRight => '右上にスナップ';

  @override
  String get shortcutsSnapBottomLeft => '左下にスナップ';

  @override
  String get shortcutsSnapBottomRight => '右下にスナップ';

  @override
  String get shortcutsOpenSettings => '設定を開く';

  @override
  String get shortcutsPreviousDesktop => '前のデスクトップ';

  @override
  String get shortcutsNextDesktop => '次のデスクトップ';

  @override
  String get shortcutsMoveToPreviousDesktop => 'ウインドウを前のデスクトップに移動';

  @override
  String get shortcutsMoveToNextDesktop => 'ウインドウを次のデスクトップに移動';

  @override
  String get shortcutsUnassigned => '未割り当て';

  @override
  String get shortcutsReserved => '予約済みのショートカットです。別の組み合わせを選んでください。';

  @override
  String shortcutsTakenBy(String command) {
    return '「$command」で使用中';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => '画面の端に縮小';

  @override
  String get prefsDockHide => 'ポインタが端に来るまで隠す';

  @override
  String get prefsDockOverlap => 'ウインドウの下に重ねる';

  @override
  String get prefsDockDocked => '端に固定したままにする';

  @override
  String get prefsEdgeBottom => '下';

  @override
  String get prefsEdgeLeft => '左';

  @override
  String get prefsEdgeRight => '右';

  @override
  String get prefsDockedFit => 'アイコンに合わせる';

  @override
  String get prefsDockedFull => '端の全長';

  @override
  String get prefsWallpaperFill => '画面いっぱいに表示';

  @override
  String get prefsWallpaperFit => '画面に合わせる';

  @override
  String get filesTitle => 'ファイル';

  @override
  String get filesNewTab => '新しいタブ';

  @override
  String get filesCloseTab => 'タブを閉じる';

  @override
  String get filesReopenTab => '閉じたタブを開き直す';

  @override
  String get filesNextTab => '次のタブ';

  @override
  String get filesPreviousTab => '前のタブ';

  @override
  String get filesOpenFolderInNewTab => 'フォルダを新しいタブで開く';

  @override
  String get filesFilterFolder => 'このフォルダを絞り込む';

  @override
  String get filesTypeLocation => '場所を入力';

  @override
  String get filesBack => '戻る';

  @override
  String get filesForward => '進む';

  @override
  String get filesUpOneLevel => '1 つ上の階層へ';

  @override
  String get filesOpen => '開く';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'それぞれ新しいタブで開く',
      one: '新しいタブで開く',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'プレビュー';

  @override
  String get filesSetAsWallpaper => '壁紙に設定';

  @override
  String get filesCut => '切り取り';

  @override
  String get filesCopy => 'コピー';

  @override
  String get filesPaste => '貼り付け';

  @override
  String filesPasteNamed(String name) {
    return '「$name」を貼り付け';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を貼り付け',
      one: '1 項目を貼り付け',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'フォルダに貼り付け';

  @override
  String get filesRename => '名前を変更';

  @override
  String get filesMoveToTrash => 'ゴミ箱に入れる';

  @override
  String get filesMoveToRecycleBin => 'ごみ箱に移動';

  @override
  String get filesDeletePermanently => '完全に削除';

  @override
  String get filesDelete => '削除';

  @override
  String get filesPinToSidebar => 'サイドバーに固定';

  @override
  String get filesUnpinFromSidebar => 'サイドバーから固定解除';

  @override
  String get filesCopyPath => 'パスをコピー';

  @override
  String get filesRestore => '復元';

  @override
  String get filesEmptyTrash => 'ゴミ箱を空にする';

  @override
  String get filesRefresh => '最新の情報に更新';

  @override
  String get filesNewFolder => '新規フォルダ';

  @override
  String get filesNewFolderName => '新規フォルダ';

  @override
  String filesNewFolderNumbered(int number) {
    return '新規フォルダ ($number)';
  }

  @override
  String get filesUndo => '元に戻す';

  @override
  String get filesUndoNewFolder => '新規フォルダを取り消す';

  @override
  String get filesUndoRename => '名前の変更を取り消す';

  @override
  String get filesUndoTrash => 'ゴミ箱への移動を取り消す';

  @override
  String get filesUndoMove => '移動を取り消す';

  @override
  String get filesUndoCopy => 'コピーを取り消す';

  @override
  String filesUndoFailed(String problem) {
    return 'この変更はもう元に戻せません。$problem';
  }

  @override
  String get filesSelectAll => 'すべてを選択';

  @override
  String get filesViewList => 'リスト';

  @override
  String get filesViewGrid => 'グリッド';

  @override
  String get filesViewDetails => '詳細';

  @override
  String get filesSortByName => '名前で並べ替え';

  @override
  String get filesSortByModified => '更新日時で並べ替え';

  @override
  String get filesSortBySize => 'サイズで並べ替え';

  @override
  String get filesSortByType => '種類で並べ替え';

  @override
  String get filesShowHidden => '隠しファイルを表示';

  @override
  String get filesHideHidden => '隠しファイルを非表示';

  @override
  String get filesMoreActions => 'その他の操作';

  @override
  String get filesActions => '操作';

  @override
  String get filesSort => '並べ替え';

  @override
  String get filesView => '表示';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => '名前';

  @override
  String get filesDateModified => '更新日時';

  @override
  String get filesSize => 'サイズ';

  @override
  String get filesType => '種類';

  @override
  String get filesClearSelection => '選択を解除';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を選択',
      one: '1 項目を選択',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'アクセスを許可';

  @override
  String get filesReconnect => '再接続';

  @override
  String filesRecycleOneTitle(String name) {
    return '「$name」をごみ箱に移動しますか？';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をごみ箱に移動しますか？',
      one: '1 項目をごみ箱に移動しますか？',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody => 'ごみ箱から復元できますが、「元に戻す」では戻せません。';

  @override
  String filesDeleteOneTitle(String name) {
    return '「$name」を完全に削除しますか？';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を完全に削除しますか？',
      one: '1 項目を完全に削除しますか？',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'この操作は取り消せません。';

  @override
  String get filesDeleteForeverBody => 'ゴミ箱には移動されず、この操作は取り消せません。';

  @override
  String filesEmptyTrashTitle(String place) {
    return '$place のゴミ箱を空にしますか？';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目が完全に削除されます。この操作は取り消せません。',
      one: '1 項目が完全に削除されます。この操作は取り消せません。',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name は壁紙にするには大きすぎます。';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name は壁紙に使用できません。';
  }

  @override
  String filesNotFound(String location) {
    return '$location が見つかりませんでした';
  }

  @override
  String get filesNoSources => '表示するファイルがありません';

  @override
  String get filesNoSourcesBody => 'このデスクトップにはファイルの場所がありません。';

  @override
  String filesToday(String time) {
    return '今日 $time';
  }

  @override
  String filesYesterday(String time) {
    return '昨日 $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '「$name」はもう存在しません。';
  }

  @override
  String get filesProblemNotFoundItem => 'この項目はもう存在しません。';

  @override
  String filesProblemExists(String name) {
    return '「$name」という名前の項目がすでにあります。';
  }

  @override
  String get filesProblemExistsItem => '同じ名前の項目がすでにあります。';

  @override
  String get filesProblemDenied => 'ここでその操作を行う権限がありません。';

  @override
  String get filesProblemNoSpace => '空き容量が足りません。';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place の空き容量が足りません。';
  }

  @override
  String get filesProblemInvalidName => 'その名前は使用できません。';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '「$name」は名前に使用できません。\\ / : * ? \" < > | と、末尾のピリオドやスペースは使わないでください。';
  }

  @override
  String filesProblemBusy(String name) {
    return '「$name」は使用中です。閉じてからもう一度お試しください。';
  }

  @override
  String get filesProblemBusyItem => 'この項目は使用中です。閉じてからもう一度お試しください。';

  @override
  String get filesProblemUnsupported => 'この場所ではその操作はできません。';

  @override
  String filesProblemDisconnected(String place) {
    return '$place は接続されていません。';
  }

  @override
  String get filesProblemDisconnectedDevice => 'デバイスが接続されていません。';

  @override
  String get filesProblemCancelled => '停止しました。';

  @override
  String get filesProblemFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '「$name」をコピーできませんでした',
      'move': '「$name」を移動できませんでした',
      'trash': '「$name」をゴミ箱に移動できませんでした',
      'delete': '「$name」を削除できませんでした',
      'restore': '「$name」を復元できませんでした',
      'other': '「$name」の処理を完了できませんでした',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '項目をコピーできませんでした',
      'move': '項目を移動できませんでした',
      'trash': '項目をゴミ箱に移動できませんでした',
      'delete': '項目を削除できませんでした',
      'restore': '項目を復元できませんでした',
      'other': '項目の処理を完了できませんでした',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をコピーできませんでした',
      one: '1 項目をコピーできませんでした',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を移動できませんでした',
      one: '1 項目を移動できませんでした',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をゴミ箱に移動できませんでした',
      one: '1 項目をゴミ箱に移動できませんでした',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を削除できませんでした',
      one: '1 項目を削除できませんでした',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を復元できませんでした',
      one: '1 項目を復元できませんでした',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目が失敗しました',
      one: '1 項目が失敗しました',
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
    return '「$name」という名前のフォルダがすでにあります';
  }

  @override
  String filesConflictItem(String name) {
    return '「$name」という名前の項目がすでにあります';
  }

  @override
  String get filesConflictForAll => 'すべての競合に適用';

  @override
  String get filesSkip => 'スキップ';

  @override
  String get filesKeepBoth => '両方を残す';

  @override
  String get filesMerge => '結合';

  @override
  String get filesReplace => '置き換え';

  @override
  String get filesMergeHint =>
      '結合すると、両方のフォルダの項目がまとめられます。同じ名前のファイルは 1 つずつ確認します。';

  @override
  String get filesReplaceHint => '置き換えると、今ある項目はできる限りゴミ箱に移動されます。';

  @override
  String get filesIncoming => '移動元の項目';

  @override
  String get filesIncomingNewer => '移動元の項目 · 新しい';

  @override
  String get filesAlreadyHere => '既存の項目';

  @override
  String get filesAlreadyHereNewer => '既存の項目 · 新しい';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '「$name」をコピー中',
      'copied': '「$name」をコピーしました',
      'moving': '「$name」を移動中',
      'moved': '「$name」を移動しました',
      'trashing': '「$name」をゴミ箱に移動中',
      'trashed': '「$name」をゴミ箱に移動しました',
      'deleting': '「$name」を削除中',
      'deleted': '「$name」を削除しました',
      'restoring': '「$name」を復元中',
      'restored': '「$name」を復元しました',
      'other': '「$name」',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '「$name」を $target にコピー中',
      'copied': '「$name」を $target にコピーしました',
      'moving': '「$name」を $target に移動中',
      'moved': '「$name」を $target に移動しました',
      'other': '「$name」→ $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をコピー中',
      one: '1 項目をコピー中',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をコピーしました',
      one: '1 項目をコピーしました',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を移動中',
      one: '1 項目を移動中',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を移動しました',
      one: '1 項目を移動しました',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をゴミ箱に移動中',
      one: '1 項目をゴミ箱に移動中',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目をゴミ箱に移動しました',
      one: '1 項目をゴミ箱に移動しました',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を削除中',
      one: '1 項目を削除中',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を削除しました',
      one: '1 項目を削除しました',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を復元中',
      one: '1 項目を復元中',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を復元しました',
      one: '1 項目を復元しました',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目',
      one: '1 項目',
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
      other: '$count 項目を $target にコピー中',
      one: '1 項目を $target にコピー中',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を $target にコピーしました',
      one: '1 項目を $target にコピーしました',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を $target に移動中',
      one: '1 項目を $target に移動中',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を $target に移動しました',
      one: '1 項目を $target に移動しました',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目',
      one: '1 項目',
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
      other: '$count 項目中 $selected 項目を選択',
      one: '1 項目中 $selected 項目を選択',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目',
      one: '1 項目',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目が非表示',
      one: '1 項目が非表示',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => '絞り込み中';

  @override
  String get filesReadOnly => '読み取り専用';

  @override
  String get filesSomeFailed => '一部の項目が失敗しました';

  @override
  String get filesOperationsDone => '完了';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の操作',
      one: '1 件の操作',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'ファイル操作: $status';
  }

  @override
  String get filesOperations => 'ファイル操作';

  @override
  String get filesOperationsHeading => '操作';

  @override
  String get filesClearFinished => '完了したものを消去';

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
      other: '$count 項目の処理後に停止しました',
      one: '1 項目の処理後に停止しました',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => '完了';

  @override
  String get filesStop => '停止';

  @override
  String get filesShowDetails => '詳細';

  @override
  String get filesKindFolder => 'フォルダ';

  @override
  String get filesKindFile => 'ファイル';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext テキスト',
      'code': '$ext ソースファイル',
      'image': '$ext イメージ',
      'audio': '$ext オーディオ',
      'video': '$ext ビデオ',
      'archive': '$ext アーカイブ',
      'document': '$ext 書類',
      'other': '$ext ファイル',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => '項目の操作';

  @override
  String get filesFolderActions => 'フォルダの操作';

  @override
  String filesNeedsPermission(String place) {
    return '$place には許可が必要です';
  }

  @override
  String filesNotConnected(String place) {
    return '$place は接続されていません';
  }

  @override
  String get filesAllowAccessHint => 'アクセスを許可すると、「ファイル」でここのファイルを表示・変更できます。';

  @override
  String get filesReconnectHint => '再接続すると、ファイルがまた表示されます。';

  @override
  String get filesFix => '修正';

  @override
  String get filesTryAgain => '再試行';

  @override
  String get filesNoPermissionFolder => 'このフォルダを開く権限がありません';

  @override
  String get filesFolderGone => 'このフォルダはもう存在しません';

  @override
  String get filesFolderGoneHint => '移動、名前の変更、または削除された可能性があります。';

  @override
  String get filesCantBrowse => 'この場所は参照できません';

  @override
  String get filesCantOpenFolder => 'このフォルダを開けませんでした';

  @override
  String get filesCantOpenFolderHint => 'まだ利用できるか確認してから、もう一度お試しください。';

  @override
  String get filesGoBack => '戻る';

  @override
  String filesGoTo(String place) {
    return '$place へ移動';
  }

  @override
  String get filesTrashEmpty => 'ゴミ箱は空です';

  @override
  String get filesTrashEmptyHint => 'ゴミ箱に入れた項目は、ゴミ箱を空にするまでここに残ります。';

  @override
  String filesNoMatches(String filter) {
    return '「$filter」に一致する項目はありません';
  }

  @override
  String get filesFolderEmpty => 'このフォルダは空です';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個の隠し項目は表示されていません。',
      one: '1 個の隠し項目は表示されていません。',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column、昇順';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column、降順';
  }

  @override
  String get filesColumnFrom => '元の場所';

  @override
  String get filesColumnDeleted => '削除日時';

  @override
  String get filesItemCut => '切り取り済み';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name、$place から削除';
  }

  @override
  String get filesTrash => 'ゴミ箱';

  @override
  String filesFilterNamed(String folder) {
    return '$folder を絞り込む';
  }

  @override
  String get filesCloseFilter => '絞り込みを閉じる';

  @override
  String get filesHideSidebar => 'サイドバーを隠す';

  @override
  String get filesShowSidebar => 'サイドバーを表示';

  @override
  String get filesLocation => '場所';

  @override
  String get filesEditLocation => '場所を編集';

  @override
  String filesFoldersIn(String folder) {
    return '$folder 内のフォルダ';
  }

  @override
  String get filesCantList => 'このフォルダの内容を表示できませんでした';

  @override
  String get filesNoFoldersInside => 'フォルダはありません';

  @override
  String get filesNoMatchingFolders => '一致するフォルダはありません';

  @override
  String get filesFilterFolders => 'フォルダを絞り込む';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'ほかのタブを閉じる';

  @override
  String get filesCloseTabsRight => '右側のタブを閉じる';

  @override
  String get filesCloseAllTabs => 'すべて閉じる';

  @override
  String get filesCloseThisTab => 'このタブを閉じる';

  @override
  String get filesTab => 'タブ';

  @override
  String get filesTabs => 'タブ';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のタブ',
      one: '1 個のタブ',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title、タブ $number/$total';
  }

  @override
  String get filesPlaces => '場所';

  @override
  String filesPreviewOf(String name) {
    return '$name のプレビュー';
  }

  @override
  String get filesClosePreview => 'プレビューを閉じる';

  @override
  String filesModifiedAt(String date) {
    return '更新日時: $date';
  }

  @override
  String filesShowingFirst(String size) {
    return '最初の $size を表示しています。';
  }

  @override
  String get filesEditCopy => 'コピーを編集';

  @override
  String get filesCantPreview => 'このファイルはプレビューできません';

  @override
  String get filesCantShowImage => 'この画像は表示できません';

  @override
  String get filesPlaceHome => 'ホーム';

  @override
  String get filesPlaceDesktop => 'デスクトップ';

  @override
  String get filesPlaceDocuments => '書類';

  @override
  String get filesPlaceDownloads => 'ダウンロード';

  @override
  String get filesPlacePictures => 'ピクチャ';

  @override
  String get filesPlaceMusic => 'ミュージック';

  @override
  String get filesPlaceVideos => 'ビデオ';

  @override
  String get filesPlace => '場所';

  @override
  String get filesMoveUp => '上へ移動';

  @override
  String filesSectionCollapsed(String title) {
    return '$title、折りたたみ';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title、展開';
  }

  @override
  String get filesClosePlaces => '場所を閉じる';

  @override
  String get filesPinned => '固定済み';

  @override
  String filesNeedsPermissionLong(String place) {
    return '「ファイル」で $place を表示するには許可が必要です。';
  }

  @override
  String get filesAllFiles => 'すべてのファイル';

  @override
  String get filesCantOpenRetry => 'このフォルダを開けませんでした。再試行';

  @override
  String get filesCantOpenShort => '開けません';

  @override
  String get editorQuickNote => 'クイックメモ';

  @override
  String get editorUndo => '元に戻す';

  @override
  String get editorRedo => 'やり直す';

  @override
  String get editorTextSize => '文字サイズ';

  @override
  String get editorSizeSmall => '小';

  @override
  String get editorSizeDefault => '標準';

  @override
  String get editorSizeLarge => '大';

  @override
  String get editorSizeExtraLarge => '特大';

  @override
  String get editorNewNote => '新規メモ';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 語',
      one: '1 語',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 文字',
      one: '1 文字',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'メモリ内のみ';

  @override
  String get editorInMemoryHint => 'このウインドウを閉じると下書きは消去されます。';

  @override
  String get editorHint => '書き始めましょう…';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsDockWindows => 'Dock とウインドウ';

  @override
  String get settingsShortcuts => 'ショートカット';

  @override
  String get settingsLanguageKeywords => '翻訳';

  @override
  String get settingsModifiedKeyword => '変更済み';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeKeywords => 'ダーク ライト モード 色 外観 自動 システム';

  @override
  String get prefsThemeAutomatic => '自動';

  @override
  String get prefsThemeLight => 'ライト';

  @override
  String get prefsThemeDark => 'ダーク';

  @override
  String get settingsAccentColor => 'アクセントカラー';

  @override
  String get settingsAccentColorKeywords => '強調表示 ハイライト';

  @override
  String get settingsWallpaper => '壁紙';

  @override
  String get settingsWallpaperKeywords => '背景 画像 写真 イメージ カスタム いっぱい 合わせる';

  @override
  String get settingsTransparency => '透明効果';

  @override
  String get settingsTransparencyKeywords => 'ぼかし すりガラス ガラス';

  @override
  String get settingsGlassWindows => 'ガラスのウインドウ';

  @override
  String get settingsGlassWindowsKeywords => 'リキッドグラス 透明 タイトルバー ぼかし';

  @override
  String get settingsIslands => 'アイランド';

  @override
  String get settingsIslandsKeywords => '角丸 パネル カード 間隔 レイアウト';

  @override
  String get settingsCornerRadius => '角の丸み';

  @override
  String get settingsCornerRadiusKeywords => '角丸 ウインドウ';

  @override
  String get settingsSpacing => '間隔';

  @override
  String get settingsSpacingKeywords => 'アイランド 間隔 余白';

  @override
  String get settingsReduceMotion => '視差効果を減らす';

  @override
  String get settingsReduceMotionKeywords => 'アニメーション オフ アクセシビリティ';

  @override
  String get shortcutsSectionDesktop => 'デスクトップ';

  @override
  String get shortcutsSectionWindows => 'ウインドウ';

  @override
  String get shortcutsSectionSnap => 'スナップ';

  @override
  String get shortcutsSectionDesktops => '仮想デスクトップ';

  @override
  String get shortcutsShowOverview => 'タスクビューを表示';

  @override
  String get overview => 'タスクビュー';

  @override
  String get overviewClose => 'タスクビューを閉じる';

  @override
  String get overviewEmpty => 'このデスクトップにウインドウはありません';

  @override
  String get settingsTouchMode => 'タッチモード';

  @override
  String get settingsTouchModeKeywords => 'タッチスクリーン 指 タブレット 大きいボタン タイトルバー';

  @override
  String get settingsShowClock => '時計を表示';

  @override
  String get settingsShowClockKeywords => '日付 時刻';

  @override
  String get settingsDesktopBadge => '切り替え時にデスクトップ名を表示';

  @override
  String get settingsDesktopBadgeKeywords => '仮想デスクトップ 表示';

  @override
  String get settingsDesktopIcons => 'デスクトップアイコンを表示';

  @override
  String get settingsDesktopIconsKeywords => 'アプリ ショートカット';

  @override
  String get desktopWidgets => 'ウィジェット';

  @override
  String get widgetMediaControls => 'メディアコントロール';

  @override
  String get widgetClock => '時計';

  @override
  String get widgetCalendar => 'カレンダー';

  @override
  String get widgetBattery => 'バッテリー';

  @override
  String get widgetNothingPlaying => '再生中のものはありません';

  @override
  String get widgetRemove => 'ウィジェットを削除';

  @override
  String get settingsMediaWidget => 'メディアコントロールを表示';

  @override
  String get settingsMediaWidgetKeywords => '音楽 曲 プレーヤー 再生中';

  @override
  String get settingsDesktopIconSize => 'デスクトップアイコンのサイズ';

  @override
  String get settingsDesktopIconSizeKeywords => '大きく 小さく';

  @override
  String get settingsDockBehavior => 'ウインドウが Dock に重なったとき';

  @override
  String get settingsDockBehaviorKeywords => '自動的に隠す タスクバー';

  @override
  String get settingsDockActiveOnly => 'アクティブなウインドウのみ';

  @override
  String get settingsDockActiveOnlyKeywords => 'Dock 重なる フォーカス';

  @override
  String get settingsDockEdge => 'Dock の位置';

  @override
  String get settingsDockEdgeKeywords => '位置';

  @override
  String get settingsDockSize => 'Dock のサイズ';

  @override
  String get settingsDockSizeKeywords => 'アイコン 大きく 小さく';

  @override
  String get settingsIndicator => '起動中アプリのマーク';

  @override
  String get settingsIndicatorKeywords => 'インジケータ ドット バー 起動中 アクティブ アプリ 幅 長さ';

  @override
  String get settingsIndicatorDot => 'ドット';

  @override
  String get settingsDockedSize => '固定時のアイコンサイズ';

  @override
  String get settingsDockedSizeKeywords => 'ストリップ 小さい';

  @override
  String get settingsDockedStyle => '固定時のスタイル';

  @override
  String get settingsDockedStyleKeywords => 'ストリップ 長さ';

  @override
  String get settingsMagnify => 'ポインタを重ねると拡大';

  @override
  String get settingsMagnifyKeywords => 'Dock ズーム 拡大 アイコン';

  @override
  String get settingsSingleClick => 'シングルクリックでファイルを開く';

  @override
  String get settingsSingleClickKeywords =>
      'シングルクリック ダブルクリック エクスプローラー フォルダ タップ';

  @override
  String get settingsExpandOnGo => '移動したフォルダをサイドバーで展開';

  @override
  String get settingsExpandOnGoKeywords => '展開 ツリー サイドバー フォルダ クリック 移動';

  @override
  String get settingsEdgeSnap => '画面の端でスナップ';

  @override
  String get settingsEdgeSnapKeywords => 'タイル ドラッグ 角';

  @override
  String get settingsLayout => 'レイアウト';

  @override
  String get settingsLayoutKeywords => '保存 復元 ウインドウ 位置';

  @override
  String get settingsRestoreOnStart => '起動時に保存したレイアウトを開く';

  @override
  String get settingsRestoreOnStartKeywords => '起動時に復元 再開';

  @override
  String get settingsPinnedApps => '固定したアプリ';

  @override
  String get settingsPinnedAppsKeywords => '固定 固定解除 タスクバー';

  @override
  String get settingsChooseSection => 'セクションを選択';

  @override
  String get settingsSearch => '設定を検索';

  @override
  String get settingsNoMatches => '一致する設定はありません';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の結果',
      one: '1 件の結果',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => '変更済み · 選択するとリセット';

  @override
  String settingsResetToDefault(String setting) {
    return '$setting をデフォルトにリセット';
  }

  @override
  String get settingsReset => 'リセット';

  @override
  String settingsResetPage(String page) {
    return '$page をリセット';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '$page をリセットしますか？';
  }

  @override
  String settingsResetPageOne(String setting) {
    return '$setting をデフォルトに戻します。';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このページで変更した $count 個の設定をデフォルトに戻します。',
      one: 'このページで変更した設定をデフォルトに戻します。',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'レイアウトを保存しました';

  @override
  String get settingsLayoutNotSaved => 'レイアウトを保存できませんでした';

  @override
  String get settingsLayoutRestored => 'レイアウトを復元しました';

  @override
  String get settingsLayoutNotRestored => 'レイアウトを復元できませんでした';

  @override
  String get settingsLayoutUnreadable =>
      'レイアウトを読み込めませんでした。「レイアウトを復元」を選んで再試行してください。';

  @override
  String get settingsWindowLayout => 'ウインドウのレイアウト';

  @override
  String get settingsLayoutHint => '開いているアプリとウインドウの位置を保存します。下書きはメモリ内に残ります。';

  @override
  String get settingsSaveLayout => 'レイアウトを保存';

  @override
  String get settingsRestoreLayout => 'レイアウトを復元';

  @override
  String get settingsPictureUnusable => 'その画像は使用できません。';

  @override
  String get settingsChooseAnother => '別の画像を選択';

  @override
  String get settingsRemovePicture => '画像を削除';

  @override
  String get settingsPictureHint => '画像を使うには、「ファイル」で開いて「壁紙に設定」を選んでください。';

  @override
  String get settingsChoosePicture => '画像を選択';

  @override
  String get settingsPicture => '画像';

  @override
  String get settingsPictureMore => '画像…';

  @override
  String get shortcutsConflicts => '競合';

  @override
  String get shortcutsConflictsKeywords => 'ショートカット キーボード キーマップ 競合 重複';

  @override
  String get shortcutsKeyboard => 'キーボード';

  @override
  String get shortcutsKeyboardKeywords => 'キーマップ プロファイル 標準 ナビゲーション プリセット';

  @override
  String get shortcutsCommandKeywords => 'キーボード キーマップ';

  @override
  String get shortcutsCustomKeyword => 'カスタム';

  @override
  String get shortcutsReset => 'ショートカットをリセット';

  @override
  String get shortcutsResetKeywords => 'キーボード キーマップ デフォルト';

  @override
  String get shortcutsProfile => 'キーマップのプロファイル';

  @override
  String get shortcutsStandardHint => '文字キーと数字キーを使います。コマンドを選ぶと編集できます。';

  @override
  String get shortcutsNavigationHint =>
      '矢印キーでスナップ、Page Up または Page Down で切り替えます。';

  @override
  String get shortcutsPromptDesktop =>
      'Ctrl か Alt を使ったショートカット、またはファンクションキーを押すか、下から選んでください。';

  @override
  String get shortcutsPromptApp => 'ショートカットを押すか、下から選んでください。';

  @override
  String get shortcutsPromptMany =>
      'ショートカットを押してください。「適用」はこれだけにし、「追加」はほかのショートカットも残します。';

  @override
  String get shortcutsEditCustom => 'カスタムショートカットを編集';

  @override
  String get shortcutsEdit => 'ショートカットを編集';

  @override
  String get shortcutsResetTitle => 'ショートカットをリセットしますか？';

  @override
  String shortcutsResetBody(String profile) {
    return '「$profile」プロファイルとアプリのショートカットへの変更を削除します。ほかのプロファイルのショートカットはそのままです。';
  }

  @override
  String get shortcutsAdd => '追加';

  @override
  String get shortcutsApply => '適用';

  @override
  String get shortcutsMoveHere => 'ここに移動';

  @override
  String get shortcutsChoose => 'ショートカットを選択';

  @override
  String get shortcutsUnassign => '割り当てを解除';

  @override
  String get shortcutsUseDefault => 'デフォルトを使用';

  @override
  String shortcutsRemove(String keys) {
    return '$keys を削除';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のショートカットに複数のコマンドがあります',
      one: '1 つのショートカットに 2 つのコマンドがあります',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => '変更';

  @override
  String get filesDriveLocal => 'ローカルディスク';

  @override
  String get filesDriveUsb => 'USB ドライブ';

  @override
  String get filesDriveNetwork => 'ネットワークドライブ';

  @override
  String get filesDriveDisc => 'ディスクドライブ';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
