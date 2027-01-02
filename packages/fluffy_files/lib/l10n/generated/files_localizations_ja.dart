// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class FilesLocalizationsJa extends FilesLocalizations {
  FilesLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => '入っているフォルダを開く';

  @override
  String get filesFilterFolder => 'このフォルダを検索';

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
  String get filesOpenWith => 'プログラムから開く';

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
  String get filesShare => '共有…';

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
  String get filesExtract => '展開';

  @override
  String get filesCompress => 'ZIP ファイルに圧縮';

  @override
  String get filesArchiveName => 'アーカイブ';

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
  String get filesProperties => 'プロパティ';

  @override
  String get filesContains => '内容';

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
      other: '$filesString ファイル',
      one: '1 ファイル',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString フォルダ',
      one: '1 フォルダ',
    );
    return '$_temp0、$_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size（$bytesString バイト）',
      one: '$size（1 バイト）',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside => '読み取れないフォルダがあるため、実際はこれより多い可能性があります。';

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
  String get filesUndoExtract => '展開を取り消す';

  @override
  String get filesUndoCompress => '圧縮を取り消す';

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
  String get filesProblemUnreadable => 'このファイルは壊れているか、ここでは開けない形式で圧縮されています。';

  @override
  String get filesProblemLocked => 'この ZIP ファイルにはパスワードがかかっています。';

  @override
  String get filesProblemWrongPassword => 'パスワードが違います。';

  @override
  String filesPasswordTitle(String name) {
    return '「$name」のパスワード';
  }

  @override
  String get filesPassword => 'パスワード';

  @override
  String get filesPasswordShow => 'パスワードを表示';

  @override
  String get filesPasswordHide => 'パスワードを隠す';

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
      'extract': '「$name」を展開できませんでした',
      'compress': '「$name」を圧縮できませんでした',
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
      'extract': '項目を展開できませんでした',
      'compress': '項目を圧縮できませんでした',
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
      other: '$count 項目を展開できませんでした',
      one: '1 項目を展開できませんでした',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を圧縮できませんでした',
      one: '1 項目を圧縮できませんでした',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目が失敗しました',
      one: '1 項目が失敗しました',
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
      'extracting': '「$name」を展開中',
      'extracted': '「$name」を展開しました',
      'compressing': '「$name」を圧縮中',
      'compressed': '「$name」を圧縮しました',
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
      other: '$count 項目を展開中',
      one: '1 項目を展開中',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を展開しました',
      one: '1 項目を展開しました',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を圧縮中',
      one: '1 項目を圧縮中',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目を圧縮しました',
      one: '1 項目を圧縮しました',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項目',
      one: '1 項目',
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
  String get filesSearching => '中のフォルダを検索中…';

  @override
  String get filesSearchingStill => '中のフォルダを検索中…';

  @override
  String get filesFoundMore => '最初に見つかった項目だけを表示しています';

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
    return '$folder を検索';
  }

  @override
  String get filesCloseFilter => '検索を閉じる';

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
