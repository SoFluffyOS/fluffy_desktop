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
  String get snapLeftThird => '左3分の1';

  @override
  String get snapMiddleThird => '中央3分の1';

  @override
  String get snapRightThird => '右3分の1';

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
  String get windowKeepOnTop => '常に手前に表示';

  @override
  String get windowMoveTo => '移動先';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム';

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
  String get clipboardHistory => 'クリップボードの履歴';

  @override
  String get clipboardEmpty => 'コピーした項目はまだありません';

  @override
  String get clipboardRemove => 'テキストを1つ削除';

  @override
  String get clipboardClear => '履歴を消去';

  @override
  String get shortcutsScreenshot => 'スクリーンショットを撮る';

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
  String get cancel => 'キャンセル';

  @override
  String get editorQuickNote => 'クイックメモ';

  @override
  String get editorUndo => '元に戻す';

  @override
  String get editorRedo => 'やり直す';

  @override
  String get editorFind => '検索';

  @override
  String get editorFindNext => '次の一致';

  @override
  String get editorFindPrevious => '前の一致';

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
  String get editorFindNone => '一致なし';

  @override
  String get editorFindClose => '検索を閉じる';

  @override
  String get editorFindReplace => '検索と置き換え';

  @override
  String get editorReplaceWith => '置き換え後の文字';

  @override
  String get editorReplace => '置き換え';

  @override
  String get editorReplaceAll => 'すべて置き換え';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 件を置き換えました',
    );
    return '$_temp0';
  }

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
}
