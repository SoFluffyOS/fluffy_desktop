// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class DesktopLocalizationsZh extends DesktopLocalizations {
  DesktopLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appOpen => '打开';

  @override
  String get appOpenNewWindow => '打开新窗口';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · 窗口 $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => '最大化';

  @override
  String get windowClose => '关闭';

  @override
  String get windowMenu => '窗口菜单';

  @override
  String get windowSnapLeft => '贴靠到左侧';

  @override
  String get windowSnapRight => '贴靠到右侧';

  @override
  String windowOpening(String app) {
    return '正在打开 $app';
  }

  @override
  String get windowAccessDenied => '访问被拒绝';

  @override
  String get windowDisconnected => '已断开连接';

  @override
  String get windowLaunchFailed => '无法启动应用';

  @override
  String get retry => '重试';

  @override
  String get snapLeftHalf => '左半边';

  @override
  String get snapRightHalf => '右半边';

  @override
  String get snapTopLeft => '左上角';

  @override
  String get snapTopRight => '右上角';

  @override
  String get snapBottomLeft => '左下角';

  @override
  String get snapBottomRight => '右下角';

  @override
  String get snapLeftThird => '左侧三分之一';

  @override
  String get snapMiddleThird => '中间三分之一';

  @override
  String get snapRightThird => '右侧三分之一';

  @override
  String get dockShow => '显示程序坞';

  @override
  String get dockPin => '固定到程序坞';

  @override
  String get dockUnpin => '从程序坞取消固定';

  @override
  String get launcherShow => '显示启动器';

  @override
  String get launcherClose => '关闭启动器';

  @override
  String get desktop => '桌面';

  @override
  String get desktopMenu => '桌面菜单';

  @override
  String get desktopSettings => '设置';

  @override
  String get desktopLightTheme => '使用浅色主题';

  @override
  String get desktopDarkTheme => '使用深色主题';

  @override
  String get desktopSideBySide => '并排排列';

  @override
  String get desktopMinimizeAll => '全部最小化';

  @override
  String desktopNumber(int number) {
    return '桌面 $number';
  }

  @override
  String get desktopIconAdd => '添加到桌面';

  @override
  String get desktopIconRemove => '从桌面移除';

  @override
  String get desktopIconsSmall => '小图标';

  @override
  String get desktopIconsMedium => '中等图标';

  @override
  String get desktopIconsLarge => '大图标';

  @override
  String get desktopRefresh => '刷新';

  @override
  String get desktopView => '查看';

  @override
  String get desktopArrange => '排列';

  @override
  String get desktops => '桌面';

  @override
  String desktopPosition(int number, int total) {
    return '第 $number 个桌面，共 $total 个';
  }

  @override
  String get desktopNew => '新建桌面';

  @override
  String desktopClose(int number) {
    return '关闭桌面 $number';
  }

  @override
  String get windowMoveToNewDesktop => '移到新桌面';

  @override
  String get windowSnap => '贴靠';

  @override
  String get windowKeepOnTop => '保持在最前';

  @override
  String get windowMoveTo => '移动到';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => '标准';

  @override
  String get shortcutsProfileNavigation => '导航';

  @override
  String get shortcutsShowLauncher => '显示启动器';

  @override
  String get shortcutsShowNotifications => '显示通知';

  @override
  String get clipboardHistory => '剪贴板历史记录';

  @override
  String get clipboardEmpty => '还没有复制任何内容';

  @override
  String get clipboardRemove => '删除一条';

  @override
  String get clipboardClear => '清除历史记录';

  @override
  String get shortcutsScreenshot => '截屏';

  @override
  String get shortcutsNextWindow => '下一个窗口';

  @override
  String get shortcutsPreviousWindow => '上一个窗口';

  @override
  String get shortcutsCloseWindow => '关闭窗口';

  @override
  String get shortcutsMinimizeWindow => '最小化窗口';

  @override
  String get shortcutsToggleMaximize => '切换最大化';

  @override
  String get shortcutsRestoreWindow => '还原窗口';

  @override
  String get shortcutsSnapLeft => '贴靠到左侧';

  @override
  String get shortcutsSnapRight => '贴靠到右侧';

  @override
  String get shortcutsSnapTopLeft => '贴靠到左上角';

  @override
  String get shortcutsSnapTopRight => '贴靠到右上角';

  @override
  String get shortcutsSnapBottomLeft => '贴靠到左下角';

  @override
  String get shortcutsSnapBottomRight => '贴靠到右下角';

  @override
  String get shortcutsOpenSettings => '打开设置';

  @override
  String get shortcutsPreviousDesktop => '上一个桌面';

  @override
  String get shortcutsNextDesktop => '下一个桌面';

  @override
  String get shortcutsMoveToPreviousDesktop => '将窗口移到上一个桌面';

  @override
  String get shortcutsMoveToNextDesktop => '将窗口移到下一个桌面';

  @override
  String get shortcutsUnassigned => '未分配';

  @override
  String get shortcutsReserved => '此快捷键已保留。请选择其他组合。';

  @override
  String shortcutsTakenBy(String command) {
    return '已被“$command”使用';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app：$command';
  }

  @override
  String get prefsDockShrink => '缩到屏幕边缘';

  @override
  String get prefsDockHide => '隐藏，指针移到边缘时显示';

  @override
  String get prefsDockOverlap => '让窗口覆盖它';

  @override
  String get prefsDockDocked => '保持停靠在边缘';

  @override
  String get prefsEdgeBottom => '底部';

  @override
  String get prefsEdgeLeft => '左侧';

  @override
  String get prefsEdgeRight => '右侧';

  @override
  String get prefsDockedFit => '适应图标';

  @override
  String get prefsDockedFull => '占满整条边';

  @override
  String get prefsWallpaperFill => '填充';

  @override
  String get prefsWallpaperFit => '适应';

  @override
  String get cancel => '取消';

  @override
  String get editorQuickNote => '快速笔记';

  @override
  String get editorUndo => '撤销';

  @override
  String get editorRedo => '重做';

  @override
  String get editorFind => '查找';

  @override
  String get editorFindNext => '下一个匹配项';

  @override
  String get editorFindPrevious => '上一个匹配项';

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
  String get editorFindNone => '无匹配项';

  @override
  String get editorFindClose => '关闭搜索';

  @override
  String get editorFindReplace => '查找和替换';

  @override
  String get editorReplaceWith => '替换为';

  @override
  String get editorReplace => '替换';

  @override
  String get editorReplaceAll => '全部替换';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已替换 $countString 处',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => '文字大小';

  @override
  String get editorSizeSmall => '小';

  @override
  String get editorSizeDefault => '默认';

  @override
  String get editorSizeLarge => '大';

  @override
  String get editorSizeExtraLarge => '特大';

  @override
  String get editorNewNote => '新建笔记';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个词',
      one: '1 个词',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个字符',
      one: '1 个字符',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => '仅在内存中';

  @override
  String get editorInMemoryHint => '关闭此窗口会清除草稿。';

  @override
  String get editorHint => '开始书写…';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsDockWindows => '程序坞与窗口';

  @override
  String get settingsShortcuts => '快捷键';

  @override
  String get settingsLanguageKeywords => '翻译';

  @override
  String get settingsModifiedKeyword => '已修改';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeKeywords => '深色 浅色 模式 颜色 外观 自动 系统';

  @override
  String get prefsThemeAutomatic => '自动';

  @override
  String get prefsThemeLight => '浅色';

  @override
  String get prefsThemeDark => '深色';

  @override
  String get settingsAccentColor => '强调色';

  @override
  String get settingsAccentColorKeywords => '高亮';

  @override
  String get settingsWallpaper => '壁纸';

  @override
  String get settingsWallpaperKeywords => '背景 图片 照片 图像 自定义 填充 适应';

  @override
  String get settingsTransparency => '透明效果';

  @override
  String get settingsTransparencyKeywords => '模糊 磨砂 玻璃';

  @override
  String get settingsGlassWindows => '玻璃窗口';

  @override
  String get settingsGlassWindowsKeywords => '液态玻璃 透明 标题栏 模糊';

  @override
  String get settingsIslands => '浮岛';

  @override
  String get settingsIslandsKeywords => '圆角 面板 卡片 间隙 布局';

  @override
  String get settingsCornerRadius => '圆角半径';

  @override
  String get settingsCornerRadiusKeywords => '圆角 窗口';

  @override
  String get settingsSpacing => '间距';

  @override
  String get settingsSpacingKeywords => '浮岛 间隙 边距';

  @override
  String get settingsReduceMotion => '减弱动态效果';

  @override
  String get settingsReduceMotionKeywords => '关闭 动画 辅助功能';

  @override
  String get shortcutsSectionDesktop => '桌面';

  @override
  String get shortcutsSectionWindows => '窗口';

  @override
  String get shortcutsSectionSnap => '贴靠';

  @override
  String get shortcutsSectionDesktops => '虚拟桌面';

  @override
  String get shortcutsShowOverview => '显示任务视图';

  @override
  String get overview => '任务视图';

  @override
  String get overviewClose => '关闭任务视图';

  @override
  String get overviewEmpty => '此桌面上没有窗口';

  @override
  String get settingsTouchMode => '触控模式';

  @override
  String get settingsTouchModeKeywords => '触摸屏 手指 平板 大按钮 标题栏';

  @override
  String get settingsShowClock => '显示时钟';

  @override
  String get settingsShowClockKeywords => '日期 时间';

  @override
  String get settingsDesktopBadge => '切换时显示桌面名称';

  @override
  String get settingsDesktopBadgeKeywords => '虚拟桌面 指示';

  @override
  String get settingsDesktopIcons => '显示桌面图标';

  @override
  String get settingsDesktopIconsKeywords => '应用 快捷方式';

  @override
  String get desktopWidgets => '小组件';

  @override
  String get widgetMediaControls => '媒体控制';

  @override
  String get widgetClock => '时钟';

  @override
  String get widgetCalendar => '日历';

  @override
  String get widgetBattery => '电池';

  @override
  String get widgetNothingPlaying => '没有正在播放的内容';

  @override
  String get widgetRemove => '移除小组件';

  @override
  String get settingsMediaWidget => '显示媒体控制';

  @override
  String get settingsMediaWidgetKeywords => '音乐 歌曲 播放器 正在播放';

  @override
  String get settingsDesktopIconSize => '桌面图标大小';

  @override
  String get settingsDesktopIconSizeKeywords => '放大 缩小';

  @override
  String get settingsDockBehavior => '窗口遮挡程序坞时';

  @override
  String get settingsDockBehaviorKeywords => '自动隐藏 任务栏';

  @override
  String get settingsDockActiveOnly => '仅限活动窗口';

  @override
  String get settingsDockActiveOnlyKeywords => '程序坞 遮挡 焦点';

  @override
  String get settingsDockEdge => '程序坞位置';

  @override
  String get settingsDockEdgeKeywords => '位置';

  @override
  String get settingsDockSize => '程序坞大小';

  @override
  String get settingsDockSizeKeywords => '图标 更大 更小';

  @override
  String get settingsIndicator => '已打开应用标记';

  @override
  String get settingsIndicatorKeywords => '指示器 圆点 横条 运行中 活动 应用 宽度 长度';

  @override
  String get settingsIndicatorDot => '圆点';

  @override
  String get settingsDockedSize => '停靠时图标大小';

  @override
  String get settingsDockedSizeKeywords => '窄条 小';

  @override
  String get settingsDockedStyle => '停靠样式';

  @override
  String get settingsDockedStyleKeywords => '窄条 长度';

  @override
  String get settingsMagnify => '悬停时放大';

  @override
  String get settingsMagnifyKeywords => '程序坞 缩放 放大 图标';

  @override
  String get settingsSingleClick => '单击打开文件';

  @override
  String get settingsSingleClickKeywords => '单击 双击 资源管理器 文件夹 轻点';

  @override
  String get settingsExpandOnGo => '浏览时在边栏中展开文件夹';

  @override
  String get settingsExpandOnGoKeywords => '展开 树 边栏 文件夹 点击 导航';

  @override
  String get settingsEdgeSnap => '在屏幕边缘贴靠';

  @override
  String get settingsEdgeSnapKeywords => '平铺 拖动 角落';

  @override
  String get settingsLayout => '布局';

  @override
  String get settingsLayoutKeywords => '保存 恢复 窗口 位置';

  @override
  String get settingsRestoreOnStart => '启动时打开保存的布局';

  @override
  String get settingsRestoreOnStartKeywords => '启动时恢复 继续';

  @override
  String get settingsPinnedApps => '固定的应用';

  @override
  String get settingsPinnedAppsKeywords => '固定 取消固定 任务栏';

  @override
  String get settingsChooseSection => '选择分区';

  @override
  String get settingsSearch => '搜索设置';

  @override
  String get settingsNoMatches => '没有匹配的设置';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个结果',
      one: '1 个结果',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => '已修改 · 选择即可重置';

  @override
  String settingsResetToDefault(String setting) {
    return '将 $setting 重置为默认值';
  }

  @override
  String get settingsReset => '重置';

  @override
  String settingsResetPage(String page) {
    return '重置 $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '重置 $page？';
  }

  @override
  String settingsResetPageOne(String setting) {
    return '将 $setting 恢复为默认值。';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将你在此页更改的 $count 项设置恢复为默认值。',
      one: '将你在此页更改的设置恢复为默认值。',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => '布局已保存';

  @override
  String get settingsLayoutNotSaved => '无法保存布局';

  @override
  String get settingsLayoutRestored => '布局已恢复';

  @override
  String get settingsLayoutNotRestored => '无法恢复布局';

  @override
  String get settingsLayoutUnreadable => '无法读取布局。选择“恢复布局”即可重试。';

  @override
  String get settingsWindowLayout => '窗口布局';

  @override
  String get settingsLayoutHint => '保存打开的应用和窗口位置。草稿保留在内存中。';

  @override
  String get settingsSaveLayout => '保存布局';

  @override
  String get settingsRestoreLayout => '恢复布局';

  @override
  String get settingsPictureUnusable => '无法使用该图片。';

  @override
  String get settingsChooseAnother => '选择其他图片';

  @override
  String get settingsRemovePicture => '移除图片';

  @override
  String get settingsPictureHint => '要使用图片，请在“文件”中打开它，然后选择“设为壁纸”。';

  @override
  String get settingsChoosePicture => '选择图片';

  @override
  String get settingsPicture => '图片';

  @override
  String get settingsPictureMore => '图片…';

  @override
  String get shortcutsConflicts => '冲突';

  @override
  String get shortcutsConflictsKeywords => '快捷键 键盘 键位 冲突';

  @override
  String get shortcutsKeyboard => '键盘';

  @override
  String get shortcutsKeyboardKeywords => '键位 方案 标准 导航 预设';

  @override
  String get shortcutsCommandKeywords => '键盘 键位';

  @override
  String get shortcutsCustomKeyword => '自定义';

  @override
  String get shortcutsReset => '重置快捷键';

  @override
  String get shortcutsResetKeywords => '键盘 键位 默认';

  @override
  String get shortcutsProfile => '键位方案';

  @override
  String get shortcutsStandardHint => '使用字母和数字。选择任一命令即可编辑。';

  @override
  String get shortcutsNavigationHint => '使用方向键贴靠窗口，使用 Page Up 或 Page Down 切换。';

  @override
  String get shortcutsPromptDesktop => '按下带 Ctrl 或 Alt 的快捷键或功能键，或在下方选择一个。';

  @override
  String get shortcutsPromptApp => '按下快捷键，或在下方选择一个。';

  @override
  String get shortcutsPromptMany => '按下快捷键。“应用”会使它成为唯一的快捷键，“添加”会保留其他快捷键。';

  @override
  String get shortcutsEditCustom => '编辑自定义快捷键';

  @override
  String get shortcutsEdit => '编辑快捷键';

  @override
  String get shortcutsResetTitle => '重置快捷键？';

  @override
  String shortcutsResetBody(String profile) {
    return '移除你对“$profile”方案和应用快捷键所做的更改。其他方案的快捷键保持不变。';
  }

  @override
  String get shortcutsAdd => '添加';

  @override
  String get shortcutsApply => '应用';

  @override
  String get shortcutsMoveHere => '移到这里';

  @override
  String get shortcutsChoose => '选择快捷键';

  @override
  String get shortcutsUnassign => '取消分配';

  @override
  String get shortcutsUseDefault => '使用默认值';

  @override
  String shortcutsRemove(String keys) {
    return '移除 $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个快捷键对应多个命令',
      one: '有一个快捷键对应两个命令',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys：$commands';
  }

  @override
  String get shortcutsChange => '更改';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class DesktopLocalizationsZhHant extends DesktopLocalizationsZh {
  DesktopLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appOpen => '開啟';

  @override
  String get appOpenNewWindow => '開啟新視窗';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · 視窗 $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => '最大化';

  @override
  String get windowClose => '關閉';

  @override
  String get windowMenu => '視窗選單';

  @override
  String get windowSnapLeft => '貼齊左側';

  @override
  String get windowSnapRight => '貼齊右側';

  @override
  String windowOpening(String app) {
    return '正在開啟 $app';
  }

  @override
  String get windowAccessDenied => '存取遭拒';

  @override
  String get windowDisconnected => '已中斷連線';

  @override
  String get windowLaunchFailed => '無法啟動 App';

  @override
  String get retry => '重試';

  @override
  String get snapLeftHalf => '左半邊';

  @override
  String get snapRightHalf => '右半邊';

  @override
  String get snapTopLeft => '左上角';

  @override
  String get snapTopRight => '右上角';

  @override
  String get snapBottomLeft => '左下角';

  @override
  String get snapBottomRight => '右下角';

  @override
  String get snapLeftThird => '左側三分之一';

  @override
  String get snapMiddleThird => '中間三分之一';

  @override
  String get snapRightThird => '右側三分之一';

  @override
  String get dockShow => '顯示 Dock';

  @override
  String get dockPin => '固定在 Dock';

  @override
  String get dockUnpin => '從 Dock 取消固定';

  @override
  String get launcherShow => '顯示啟動器';

  @override
  String get launcherClose => '關閉啟動器';

  @override
  String get desktop => '桌面';

  @override
  String get desktopMenu => '桌面選單';

  @override
  String get desktopSettings => '設定';

  @override
  String get desktopLightTheme => '使用淺色主題';

  @override
  String get desktopDarkTheme => '使用深色主題';

  @override
  String get desktopSideBySide => '並排顯示';

  @override
  String get desktopMinimizeAll => '全部最小化';

  @override
  String desktopNumber(int number) {
    return '桌面 $number';
  }

  @override
  String get desktopIconAdd => '加入桌面';

  @override
  String get desktopIconRemove => '從桌面移除';

  @override
  String get desktopIconsSmall => '小圖示';

  @override
  String get desktopIconsMedium => '中圖示';

  @override
  String get desktopIconsLarge => '大圖示';

  @override
  String get desktopRefresh => '重新整理';

  @override
  String get desktopView => '檢視';

  @override
  String get desktopArrange => '排列';

  @override
  String get desktops => '桌面';

  @override
  String desktopPosition(int number, int total) {
    return '第 $number 個桌面，共 $total 個';
  }

  @override
  String get desktopNew => '新增桌面';

  @override
  String desktopClose(int number) {
    return '關閉桌面 $number';
  }

  @override
  String get windowMoveToNewDesktop => '移到新桌面';

  @override
  String get windowSnap => '貼齊';

  @override
  String get windowKeepOnTop => '保持在最上層';

  @override
  String get windowMoveTo => '移至';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '依照系統';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => '標準';

  @override
  String get shortcutsProfileNavigation => '導覽';

  @override
  String get shortcutsShowLauncher => '顯示啟動器';

  @override
  String get shortcutsShowNotifications => '顯示通知';

  @override
  String get clipboardHistory => '剪貼簿歷程記錄';

  @override
  String get clipboardEmpty => '尚未複製任何內容';

  @override
  String get clipboardRemove => '刪除一則';

  @override
  String get clipboardClear => '清除歷程記錄';

  @override
  String get shortcutsScreenshot => '擷取螢幕畫面';

  @override
  String get shortcutsNextWindow => '下一個視窗';

  @override
  String get shortcutsPreviousWindow => '上一個視窗';

  @override
  String get shortcutsCloseWindow => '關閉視窗';

  @override
  String get shortcutsMinimizeWindow => '最小化視窗';

  @override
  String get shortcutsToggleMaximize => '切換最大化';

  @override
  String get shortcutsRestoreWindow => '還原視窗';

  @override
  String get shortcutsSnapLeft => '貼齊左側';

  @override
  String get shortcutsSnapRight => '貼齊右側';

  @override
  String get shortcutsSnapTopLeft => '貼齊左上角';

  @override
  String get shortcutsSnapTopRight => '貼齊右上角';

  @override
  String get shortcutsSnapBottomLeft => '貼齊左下角';

  @override
  String get shortcutsSnapBottomRight => '貼齊右下角';

  @override
  String get shortcutsOpenSettings => '開啟設定';

  @override
  String get shortcutsPreviousDesktop => '上一個桌面';

  @override
  String get shortcutsNextDesktop => '下一個桌面';

  @override
  String get shortcutsMoveToPreviousDesktop => '將視窗移到上一個桌面';

  @override
  String get shortcutsMoveToNextDesktop => '將視窗移到下一個桌面';

  @override
  String get shortcutsUnassigned => '未指定';

  @override
  String get shortcutsReserved => '這是保留的快速鍵，請選擇其他組合。';

  @override
  String shortcutsTakenBy(String command) {
    return '已由「$command」使用';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app：$command';
  }

  @override
  String get prefsDockShrink => '縮到螢幕邊緣';

  @override
  String get prefsDockHide => '隱藏，指標移到邊緣時顯示';

  @override
  String get prefsDockOverlap => '讓視窗蓋過它';

  @override
  String get prefsDockDocked => '保持停靠在邊緣';

  @override
  String get prefsEdgeBottom => '底部';

  @override
  String get prefsEdgeLeft => '左側';

  @override
  String get prefsEdgeRight => '右側';

  @override
  String get prefsDockedFit => '符合圖示';

  @override
  String get prefsDockedFull => '佔滿整個邊緣';

  @override
  String get prefsWallpaperFill => '填滿';

  @override
  String get prefsWallpaperFit => '最適大小';

  @override
  String get cancel => '取消';

  @override
  String get editorQuickNote => '快速筆記';

  @override
  String get editorUndo => '復原';

  @override
  String get editorRedo => '重做';

  @override
  String get editorFind => '尋找';

  @override
  String get editorFindNext => '下一個相符項目';

  @override
  String get editorFindPrevious => '上一個相符項目';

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
  String get editorFindNone => '沒有相符項目';

  @override
  String get editorFindClose => '關閉搜尋';

  @override
  String get editorFindReplace => '尋找與取代';

  @override
  String get editorReplaceWith => '取代為';

  @override
  String get editorReplace => '取代';

  @override
  String get editorReplaceAll => '全部取代';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已取代 $countString 處',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => '文字大小';

  @override
  String get editorSizeSmall => '小';

  @override
  String get editorSizeDefault => '預設';

  @override
  String get editorSizeLarge => '大';

  @override
  String get editorSizeExtraLarge => '特大';

  @override
  String get editorNewNote => '新增筆記';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個字詞',
      one: '1 個字詞',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個字元',
      one: '1 個字元',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => '僅在記憶體中';

  @override
  String get editorInMemoryHint => '關閉此視窗會清除草稿。';

  @override
  String get editorHint => '開始書寫…';

  @override
  String get settingsAppearance => '外觀';

  @override
  String get settingsDockWindows => 'Dock 與視窗';

  @override
  String get settingsShortcuts => '快速鍵';

  @override
  String get settingsLanguageKeywords => '翻譯';

  @override
  String get settingsModifiedKeyword => '已修改';

  @override
  String get settingsTheme => '主題';

  @override
  String get settingsThemeKeywords => '深色 淺色 模式 顏色 外觀 自動 系統';

  @override
  String get prefsThemeAutomatic => '自動';

  @override
  String get prefsThemeLight => '淺色';

  @override
  String get prefsThemeDark => '深色';

  @override
  String get settingsAccentColor => '強調色';

  @override
  String get settingsAccentColorKeywords => '反白 醒目';

  @override
  String get settingsWallpaper => '桌布';

  @override
  String get settingsWallpaperKeywords => '背景 圖片 照片 影像 自訂 填滿 最適大小';

  @override
  String get settingsTransparency => '透明度效果';

  @override
  String get settingsTransparencyKeywords => '模糊 霧面 玻璃';

  @override
  String get settingsGlassWindows => '玻璃視窗';

  @override
  String get settingsGlassWindowsKeywords => '液態玻璃 透明 標題列 模糊';

  @override
  String get settingsIslands => '浮島';

  @override
  String get settingsIslandsKeywords => '圓角 面板 卡片 間隙 版面配置';

  @override
  String get settingsCornerRadius => '圓角半徑';

  @override
  String get settingsCornerRadiusKeywords => '圓角 視窗';

  @override
  String get settingsSpacing => '間距';

  @override
  String get settingsSpacingKeywords => '浮島 間隙 邊距';

  @override
  String get settingsReduceMotion => '減少動態效果';

  @override
  String get settingsReduceMotionKeywords => '關閉 動畫 輔助使用';

  @override
  String get shortcutsSectionDesktop => '桌面';

  @override
  String get shortcutsSectionWindows => '視窗';

  @override
  String get shortcutsSectionSnap => '貼齊';

  @override
  String get shortcutsSectionDesktops => '虛擬桌面';

  @override
  String get shortcutsShowOverview => '顯示工作檢視';

  @override
  String get overview => '工作檢視';

  @override
  String get overviewClose => '關閉工作檢視';

  @override
  String get overviewEmpty => '此桌面上沒有視窗';

  @override
  String get settingsTouchMode => '觸控模式';

  @override
  String get settingsTouchModeKeywords => '觸控螢幕 手指 平板 大按鈕 標題列';

  @override
  String get settingsShowClock => '顯示時鐘';

  @override
  String get settingsShowClockKeywords => '日期 時間';

  @override
  String get settingsDesktopBadge => '切換時顯示桌面名稱';

  @override
  String get settingsDesktopBadgeKeywords => '虛擬桌面 指示';

  @override
  String get settingsDesktopIcons => '顯示桌面圖示';

  @override
  String get settingsDesktopIconsKeywords => '應用程式 捷徑';

  @override
  String get desktopWidgets => '小工具';

  @override
  String get widgetMediaControls => '媒體控制';

  @override
  String get widgetClock => '時鐘';

  @override
  String get widgetCalendar => '日曆';

  @override
  String get widgetBattery => '電池';

  @override
  String get widgetNothingPlaying => '沒有正在播放的內容';

  @override
  String get widgetRemove => '移除小工具';

  @override
  String get settingsMediaWidget => '顯示媒體控制';

  @override
  String get settingsMediaWidgetKeywords => '音樂 歌曲 播放器 正在播放';

  @override
  String get settingsDesktopIconSize => '桌面圖示大小';

  @override
  String get settingsDesktopIconSizeKeywords => '放大 縮小';

  @override
  String get settingsDockBehavior => '視窗蓋住 Dock 時';

  @override
  String get settingsDockBehaviorKeywords => '自動隱藏 工作列';

  @override
  String get settingsDockActiveOnly => '僅限使用中的視窗';

  @override
  String get settingsDockActiveOnlyKeywords => 'Dock 蓋住 焦點';

  @override
  String get settingsDockEdge => 'Dock 位置';

  @override
  String get settingsDockEdgeKeywords => '位置';

  @override
  String get settingsDockSize => 'Dock 大小';

  @override
  String get settingsDockSizeKeywords => '圖示 更大 更小';

  @override
  String get settingsIndicator => '已開啟 App 標記';

  @override
  String get settingsIndicatorKeywords => '指示器 圓點 橫條 執行中 使用中 App 寬度 長度';

  @override
  String get settingsIndicatorDot => '圓點';

  @override
  String get settingsDockedSize => '停靠時的圖示大小';

  @override
  String get settingsDockedSizeKeywords => '窄條 小';

  @override
  String get settingsDockedStyle => '停靠樣式';

  @override
  String get settingsDockedStyleKeywords => '窄條 長度';

  @override
  String get settingsMagnify => '游標停留時放大';

  @override
  String get settingsMagnifyKeywords => 'Dock 縮放 放大 圖示';

  @override
  String get settingsSingleClick => '按一下開啟檔案';

  @override
  String get settingsSingleClickKeywords => '按一下 按兩下 檔案總管 資料夾 點一下';

  @override
  String get settingsExpandOnGo => '瀏覽時在側邊欄展開資料夾';

  @override
  String get settingsExpandOnGoKeywords => '展開 樹狀 側邊欄 資料夾 按一下 導覽';

  @override
  String get settingsEdgeSnap => '在螢幕邊緣貼齊';

  @override
  String get settingsEdgeSnapKeywords => '並排 拖曳 角落';

  @override
  String get settingsLayout => '版面配置';

  @override
  String get settingsLayoutKeywords => '儲存 還原 視窗 位置';

  @override
  String get settingsRestoreOnStart => '啟動時開啟儲存的版面配置';

  @override
  String get settingsRestoreOnStartKeywords => '啟動時還原 繼續';

  @override
  String get settingsPinnedApps => '已固定的 App';

  @override
  String get settingsPinnedAppsKeywords => '固定 取消固定 工作列';

  @override
  String get settingsChooseSection => '選擇區段';

  @override
  String get settingsSearch => '搜尋設定';

  @override
  String get settingsNoMatches => '沒有符合的設定';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個結果',
      one: '1 個結果',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => '已修改 · 選取即可重設';

  @override
  String settingsResetToDefault(String setting) {
    return '將 $setting 重設為預設值';
  }

  @override
  String get settingsReset => '重設';

  @override
  String settingsResetPage(String page) {
    return '重設 $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return '要重設 $page 嗎？';
  }

  @override
  String settingsResetPageOne(String setting) {
    return '將 $setting 恢復為預設值。';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '將你在此頁變更的 $count 項設定恢復為預設值。',
      one: '將你在此頁變更的設定恢復為預設值。',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => '已儲存版面配置';

  @override
  String get settingsLayoutNotSaved => '無法儲存版面配置';

  @override
  String get settingsLayoutRestored => '已還原版面配置';

  @override
  String get settingsLayoutNotRestored => '無法還原版面配置';

  @override
  String get settingsLayoutUnreadable => '無法讀取版面配置。選取「還原版面配置」即可重試。';

  @override
  String get settingsWindowLayout => '視窗版面配置';

  @override
  String get settingsLayoutHint => '儲存開啟的 App 和視窗位置。草稿會保留在記憶體中。';

  @override
  String get settingsSaveLayout => '儲存版面配置';

  @override
  String get settingsRestoreLayout => '還原版面配置';

  @override
  String get settingsPictureUnusable => '無法使用這張圖片。';

  @override
  String get settingsChooseAnother => '選擇其他圖片';

  @override
  String get settingsRemovePicture => '移除圖片';

  @override
  String get settingsPictureHint => '若要使用圖片，請在「檔案」中開啟它，然後選擇「設為桌布」。';

  @override
  String get settingsChoosePicture => '選擇圖片';

  @override
  String get settingsPicture => '圖片';

  @override
  String get settingsPictureMore => '圖片…';

  @override
  String get shortcutsConflicts => '衝突';

  @override
  String get shortcutsConflictsKeywords => '快速鍵 鍵盤 按鍵配置 衝突';

  @override
  String get shortcutsKeyboard => '鍵盤';

  @override
  String get shortcutsKeyboardKeywords => '按鍵配置 設定檔 標準 導覽 預設組合';

  @override
  String get shortcutsCommandKeywords => '鍵盤 按鍵配置';

  @override
  String get shortcutsCustomKeyword => '自訂';

  @override
  String get shortcutsReset => '重設快速鍵';

  @override
  String get shortcutsResetKeywords => '鍵盤 按鍵配置 預設值';

  @override
  String get shortcutsProfile => '按鍵配置';

  @override
  String get shortcutsStandardHint => '使用字母和數字。選取任一命令即可編輯。';

  @override
  String get shortcutsNavigationHint => '使用方向鍵貼齊視窗，使用 Page Up 或 Page Down 切換。';

  @override
  String get shortcutsPromptDesktop => '按下含 Ctrl 或 Alt 的快速鍵或功能鍵，或從下方選擇一個。';

  @override
  String get shortcutsPromptApp => '按下快速鍵，或從下方選擇一個。';

  @override
  String get shortcutsPromptMany => '按下快速鍵。「套用」會讓它成為唯一的快速鍵，「新增」則保留其他快速鍵。';

  @override
  String get shortcutsEditCustom => '編輯自訂快速鍵';

  @override
  String get shortcutsEdit => '編輯快速鍵';

  @override
  String get shortcutsResetTitle => '要重設快速鍵嗎？';

  @override
  String shortcutsResetBody(String profile) {
    return '移除你對「$profile」配置和 App 快速鍵所做的變更。其他配置的快速鍵不受影響。';
  }

  @override
  String get shortcutsAdd => '新增';

  @override
  String get shortcutsApply => '套用';

  @override
  String get shortcutsMoveHere => '移到這裡';

  @override
  String get shortcutsChoose => '選擇快速鍵';

  @override
  String get shortcutsUnassign => '取消指定';

  @override
  String get shortcutsUseDefault => '使用預設值';

  @override
  String shortcutsRemove(String keys) {
    return '移除 $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個快速鍵對應多個命令',
      one: '1 個快速鍵對應兩個命令',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys：$commands';
  }

  @override
  String get shortcutsChange => '變更';
}
