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
  String get windowMoveTo => '移动到';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesTitle => '文件';

  @override
  String get filesNewTab => '新建标签页';

  @override
  String get filesCloseTab => '关闭标签页';

  @override
  String get filesReopenTab => '重新打开关闭的标签页';

  @override
  String get filesNextTab => '下一个标签页';

  @override
  String get filesPreviousTab => '上一个标签页';

  @override
  String get filesOpenFolderInNewTab => '在新标签页中打开文件夹';

  @override
  String get filesFilterFolder => '筛选此文件夹';

  @override
  String get filesTypeLocation => '输入位置';

  @override
  String get filesBack => '后退';

  @override
  String get filesForward => '前进';

  @override
  String get filesUpOneLevel => '向上一级';

  @override
  String get filesOpen => '打开';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '在新标签页中分别打开',
      one: '在新标签页中打开',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => '预览';

  @override
  String get filesSetAsWallpaper => '设为壁纸';

  @override
  String get filesCut => '剪切';

  @override
  String get filesCopy => '复制';

  @override
  String get filesPaste => '粘贴';

  @override
  String filesPasteNamed(String name) {
    return '粘贴“$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '粘贴 $count 个项目',
      one: '粘贴 1 个项目',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => '粘贴到文件夹';

  @override
  String get filesRename => '重命名';

  @override
  String get filesMoveToTrash => '移到废纸篓';

  @override
  String get filesMoveToRecycleBin => '移到回收站';

  @override
  String get filesDeletePermanently => '永久删除';

  @override
  String get filesDelete => '删除';

  @override
  String get filesPinToSidebar => '固定到边栏';

  @override
  String get filesUnpinFromSidebar => '从边栏取消固定';

  @override
  String get filesCopyPath => '复制路径';

  @override
  String get filesRestore => '还原';

  @override
  String get filesEmptyTrash => '清倒废纸篓';

  @override
  String get filesRefresh => '刷新';

  @override
  String get filesNewFolder => '新建文件夹';

  @override
  String get filesNewFolderName => '新建文件夹';

  @override
  String filesNewFolderNumbered(int number) {
    return '新建文件夹 ($number)';
  }

  @override
  String get filesUndo => '撤销';

  @override
  String get filesUndoNewFolder => '撤销新建文件夹';

  @override
  String get filesUndoRename => '撤销重命名';

  @override
  String get filesUndoTrash => '撤销移到废纸篓';

  @override
  String get filesUndoMove => '撤销移动';

  @override
  String get filesUndoCopy => '撤销复制';

  @override
  String filesUndoFailed(String problem) {
    return '此更改已无法撤销。$problem';
  }

  @override
  String get filesSelectAll => '全选';

  @override
  String get filesViewList => '列表';

  @override
  String get filesViewGrid => '网格';

  @override
  String get filesViewDetails => '详细信息';

  @override
  String get filesSortByName => '按名称排序';

  @override
  String get filesSortByModified => '按修改日期排序';

  @override
  String get filesSortBySize => '按大小排序';

  @override
  String get filesSortByType => '按类型排序';

  @override
  String get filesShowHidden => '显示隐藏的文件';

  @override
  String get filesHideHidden => '不显示隐藏的文件';

  @override
  String get filesMoreActions => '更多操作';

  @override
  String get filesActions => '操作';

  @override
  String get filesSort => '排序';

  @override
  String get filesView => '视图';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu：$value';
  }

  @override
  String get filesName => '名称';

  @override
  String get filesDateModified => '修改日期';

  @override
  String get filesSize => '大小';

  @override
  String get filesType => '类型';

  @override
  String get filesClearSelection => '取消选择';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 项',
      one: '已选择 1 项',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => '允许访问';

  @override
  String get filesReconnect => '重新连接';

  @override
  String filesRecycleOneTitle(String name) {
    return '将“$name”移到回收站？';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将 $count 个项目移到回收站？',
      one: '将 1 个项目移到回收站？',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody => '你可以从回收站还原它们，但无法通过“撤销”还原。';

  @override
  String filesDeleteOneTitle(String name) {
    return '永久删除“$name”？';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '永久删除 $count 个项目？',
      one: '永久删除 1 个项目？',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => '此操作无法撤销。';

  @override
  String get filesDeleteForeverBody => '它们不会进入废纸篓，且此操作无法撤销。';

  @override
  String filesEmptyTrashTitle(String place) {
    return '清倒 $place 的废纸篓？';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目将被永久删除。此操作无法撤销。',
      one: '1 个项目将被永久删除。此操作无法撤销。',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name 太大，无法用作壁纸。';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name 无法用作壁纸。';
  }

  @override
  String filesNotFound(String location) {
    return '找不到 $location';
  }

  @override
  String get filesNoSources => '没有可显示的文件';

  @override
  String get filesNoSourcesBody => '此桌面没有文件来源。';

  @override
  String filesToday(String time) {
    return '今天 $time';
  }

  @override
  String filesYesterday(String time) {
    return '昨天 $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name”已不存在。';
  }

  @override
  String get filesProblemNotFoundItem => '此项目已不存在。';

  @override
  String filesProblemExists(String name) {
    return '这里已有名为“$name”的项目。';
  }

  @override
  String get filesProblemExistsItem => '这里已有同名项目。';

  @override
  String get filesProblemDenied => '你没有在这里执行此操作的权限。';

  @override
  String get filesProblemNoSpace => '空间不足。';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place 空间不足。';
  }

  @override
  String get filesProblemInvalidName => '不能使用此名称。';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '不能使用“$name”作为名称。请避免使用 \\ / : * ? \" < > |，名称末尾也不能是句点或空格。';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name”正在使用中。请关闭它后重试。';
  }

  @override
  String get filesProblemBusyItem => '此项目正在使用中。请关闭它后重试。';

  @override
  String get filesProblemUnsupported => '此位置不支持该操作。';

  @override
  String filesProblemDisconnected(String place) {
    return '$place 未连接。';
  }

  @override
  String get filesProblemDisconnectedDevice => '设备未连接。';

  @override
  String get filesProblemCancelled => '已停止。';

  @override
  String get filesProblemFailed => '出了点问题。请重试。';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '无法复制“$name”',
      'move': '无法移动“$name”',
      'trash': '无法将“$name”移到废纸篓',
      'delete': '无法删除“$name”',
      'restore': '无法还原“$name”',
      'other': '无法完成对“$name”的操作',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '无法复制这些项目',
      'move': '无法移动这些项目',
      'trash': '无法将这些项目移到废纸篓',
      'delete': '无法删除这些项目',
      'restore': '无法还原这些项目',
      'other': '无法完成对这些项目的操作',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法复制',
      one: '1 个项目无法复制',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法移动',
      one: '1 个项目无法移动',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法移到废纸篓',
      one: '1 个项目无法移到废纸篓',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法删除',
      one: '1 个项目无法删除',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法还原',
      one: '1 个项目无法还原',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目失败',
      one: '1 个项目失败',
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
    return '这里已有名为“$name”的文件夹';
  }

  @override
  String filesConflictItem(String name) {
    return '这里已有名为“$name”的项目';
  }

  @override
  String get filesConflictForAll => '对所有冲突执行此操作';

  @override
  String get filesSkip => '跳过';

  @override
  String get filesKeepBoth => '保留两者';

  @override
  String get filesMerge => '合并';

  @override
  String get filesReplace => '替换';

  @override
  String get filesMergeHint => '合并会将两个文件夹中的项目放到一起。同名文件会逐个询问。';

  @override
  String get filesReplaceHint => '替换时，会尽可能将这里现有的项目移到废纸篓。';

  @override
  String get filesIncoming => '传入项目';

  @override
  String get filesIncomingNewer => '传入项目 · 较新';

  @override
  String get filesAlreadyHere => '现有项目';

  @override
  String get filesAlreadyHereNewer => '现有项目 · 较新';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '正在复制“$name”',
      'copied': '已复制“$name”',
      'moving': '正在移动“$name”',
      'moved': '已移动“$name”',
      'trashing': '正在将“$name”移到废纸篓',
      'trashed': '已将“$name”移到废纸篓',
      'deleting': '正在删除“$name”',
      'deleted': '已删除“$name”',
      'restoring': '正在还原“$name”',
      'restored': '已还原“$name”',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '正在将“$name”复制到 $target',
      'copied': '已将“$name”复制到 $target',
      'moving': '正在将“$name”移到 $target',
      'moved': '已将“$name”移到 $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在复制 $count 个项目',
      one: '正在复制 1 个项目',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已复制 $count 个项目',
      one: '已复制 1 个项目',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在移动 $count 个项目',
      one: '正在移动 1 个项目',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移动 $count 个项目',
      one: '已移动 1 个项目',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在将 $count 个项目移到废纸篓',
      one: '正在将 1 个项目移到废纸篓',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个项目移到废纸篓',
      one: '已将 1 个项目移到废纸篓',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在删除 $count 个项目',
      one: '正在删除 1 个项目',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 个项目',
      one: '已删除 1 个项目',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在还原 $count 个项目',
      one: '正在还原 1 个项目',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已还原 $count 个项目',
      one: '已还原 1 个项目',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目',
      one: '1 个项目',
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
      other: '正在将 $count 个项目复制到 $target',
      one: '正在将 1 个项目复制到 $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个项目复制到 $target',
      one: '已将 1 个项目复制到 $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在将 $count 个项目移到 $target',
      one: '正在将 1 个项目移到 $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个项目移到 $target',
      one: '已将 1 个项目移到 $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目',
      one: '1 个项目',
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
      other: '已选择 $selected 项，共 $count 项',
      one: '已选择 $selected 项，共 1 项',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目',
      one: '1 个项目',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个隐藏',
      one: '1 个隐藏',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => '已筛选';

  @override
  String get filesReadOnly => '只读';

  @override
  String get filesSomeFailed => '部分项目失败';

  @override
  String get filesOperationsDone => '完成';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个操作',
      one: '1 个操作',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return '文件操作：$status';
  }

  @override
  String get filesOperations => '文件操作';

  @override
  String get filesOperationsHeading => '操作';

  @override
  String get filesClearFinished => '清除已完成';

  @override
  String filesProgressItems(int done, int total) {
    return '$done / $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done / $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '处理 $count 个项目后已停止',
      one: '处理 1 个项目后已停止',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => '已完成';

  @override
  String get filesStop => '停止';

  @override
  String get filesShowDetails => '详情';

  @override
  String get filesKindFolder => '文件夹';

  @override
  String get filesKindFile => '文件';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext 文本',
      'code': '$ext 源文件',
      'image': '$ext 图像',
      'audio': '$ext 音频',
      'video': '$ext 视频',
      'archive': '$ext 压缩文件',
      'document': '$ext 文档',
      'other': '$ext 文件',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => '项目操作';

  @override
  String get filesFolderActions => '文件夹操作';

  @override
  String filesNeedsPermission(String place) {
    return '$place 需要你的许可';
  }

  @override
  String filesNotConnected(String place) {
    return '$place 未连接';
  }

  @override
  String get filesAllowAccessHint => '允许访问后，“文件”才能显示和更改这里的文件。';

  @override
  String get filesReconnectHint => '重新连接即可再次查看其中的文件。';

  @override
  String get filesFix => '修复';

  @override
  String get filesTryAgain => '重试';

  @override
  String get filesNoPermissionFolder => '你没有打开此文件夹的权限';

  @override
  String get filesFolderGone => '此文件夹已不存在';

  @override
  String get filesFolderGoneHint => '它可能已被移动、重命名或删除。';

  @override
  String get filesCantBrowse => '无法浏览此位置';

  @override
  String get filesCantOpenFolder => '无法打开此文件夹';

  @override
  String get filesCantOpenFolderHint => '请确认它仍然可用，然后重试。';

  @override
  String get filesGoBack => '返回';

  @override
  String filesGoTo(String place) {
    return '前往 $place';
  }

  @override
  String get filesTrashEmpty => '废纸篓是空的';

  @override
  String get filesTrashEmptyHint => '移到废纸篓的项目会留在这里，直到你清倒废纸篓。';

  @override
  String filesNoMatches(String filter) {
    return '没有与“$filter”匹配的项目';
  }

  @override
  String get filesFolderEmpty => '此文件夹为空';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个隐藏项目未显示。',
      one: '有 1 个隐藏项目未显示。',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column，升序排列';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column，降序排列';
  }

  @override
  String get filesColumnFrom => '原位置';

  @override
  String get filesColumnDeleted => '删除日期';

  @override
  String get filesItemCut => '已剪切';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name，从 $place 删除';
  }

  @override
  String get filesTrash => '废纸篓';

  @override
  String filesFilterNamed(String folder) {
    return '筛选 $folder';
  }

  @override
  String get filesCloseFilter => '关闭筛选';

  @override
  String get filesHideSidebar => '隐藏边栏';

  @override
  String get filesShowSidebar => '显示边栏';

  @override
  String get filesLocation => '位置';

  @override
  String get filesEditLocation => '编辑位置';

  @override
  String filesFoldersIn(String folder) {
    return '$folder 中的文件夹';
  }

  @override
  String get filesCantList => '无法列出此文件夹的内容';

  @override
  String get filesNoFoldersInside => '里面没有文件夹';

  @override
  String get filesNoMatchingFolders => '没有匹配的文件夹';

  @override
  String get filesFilterFolders => '筛选文件夹';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => '关闭其他';

  @override
  String get filesCloseTabsRight => '关闭右侧标签页';

  @override
  String get filesCloseAllTabs => '全部关闭';

  @override
  String get filesCloseThisTab => '关闭此标签页';

  @override
  String get filesTab => '标签页';

  @override
  String get filesTabs => '标签页';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个标签页',
      one: '1 个标签页',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title，第 $number 个标签页，共 $total 个';
  }

  @override
  String get filesPlaces => '位置';

  @override
  String filesPreviewOf(String name) {
    return '$name 的预览';
  }

  @override
  String get filesClosePreview => '关闭预览';

  @override
  String filesModifiedAt(String date) {
    return '修改于 $date';
  }

  @override
  String filesShowingFirst(String size) {
    return '仅显示前 $size。';
  }

  @override
  String get filesEditCopy => '编辑副本';

  @override
  String get filesCantPreview => '无法预览此文件';

  @override
  String get filesCantShowImage => '无法显示此图像';

  @override
  String get filesPlaceHome => '主文件夹';

  @override
  String get filesPlaceDesktop => '桌面';

  @override
  String get filesPlaceDocuments => '文档';

  @override
  String get filesPlaceDownloads => '下载';

  @override
  String get filesPlacePictures => '图片';

  @override
  String get filesPlaceMusic => '音乐';

  @override
  String get filesPlaceVideos => '视频';

  @override
  String get filesPlace => '位置';

  @override
  String get filesMoveUp => '上移';

  @override
  String filesSectionCollapsed(String title) {
    return '$title，已折叠';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title，已展开';
  }

  @override
  String get filesClosePlaces => '关闭位置列表';

  @override
  String get filesPinned => '已固定';

  @override
  String filesNeedsPermissionLong(String place) {
    return '“文件”需要获得你的许可才能显示 $place。';
  }

  @override
  String get filesAllFiles => '所有文件';

  @override
  String get filesCantOpenRetry => '无法打开此文件夹。重试';

  @override
  String get filesCantOpenShort => '无法打开';

  @override
  String get editorQuickNote => '快速笔记';

  @override
  String get editorUndo => '撤销';

  @override
  String get editorRedo => '重做';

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

  @override
  String get filesDriveLocal => '本地磁盘';

  @override
  String get filesDriveUsb => 'USB 驱动器';

  @override
  String get filesDriveNetwork => '网络驱动器';

  @override
  String get filesDriveDisc => '光盘驱动器';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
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
  String get windowMoveTo => '移至';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '依照系統';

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
  String get shortcutsProfileNavigation => '導覽';

  @override
  String get shortcutsShowLauncher => '顯示啟動器';

  @override
  String get shortcutsShowNotifications => '顯示通知';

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
  String get filesTitle => '檔案';

  @override
  String get filesNewTab => '新增分頁';

  @override
  String get filesCloseTab => '關閉分頁';

  @override
  String get filesReopenTab => '重新開啟已關閉的分頁';

  @override
  String get filesNextTab => '下一個分頁';

  @override
  String get filesPreviousTab => '上一個分頁';

  @override
  String get filesOpenFolderInNewTab => '在新分頁中開啟資料夾';

  @override
  String get filesFilterFolder => '篩選此資料夾';

  @override
  String get filesTypeLocation => '輸入位置';

  @override
  String get filesBack => '上一頁';

  @override
  String get filesForward => '下一頁';

  @override
  String get filesUpOneLevel => '上一層';

  @override
  String get filesOpen => '開啟';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '在新分頁中分別開啟',
      one: '在新分頁中開啟',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => '預覽';

  @override
  String get filesSetAsWallpaper => '設為桌布';

  @override
  String get filesCut => '剪下';

  @override
  String get filesCopy => '複製';

  @override
  String get filesPaste => '貼上';

  @override
  String filesPasteNamed(String name) {
    return '貼上「$name」';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '貼上 $count 個項目',
      one: '貼上 1 個項目',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => '貼到資料夾中';

  @override
  String get filesRename => '重新命名';

  @override
  String get filesMoveToTrash => '丟到垃圾桶';

  @override
  String get filesMoveToRecycleBin => '移到資源回收筒';

  @override
  String get filesDeletePermanently => '永久刪除';

  @override
  String get filesDelete => '刪除';

  @override
  String get filesPinToSidebar => '固定在側邊欄';

  @override
  String get filesUnpinFromSidebar => '從側邊欄取消固定';

  @override
  String get filesCopyPath => '複製路徑';

  @override
  String get filesRestore => '還原';

  @override
  String get filesEmptyTrash => '清空垃圾桶';

  @override
  String get filesRefresh => '重新整理';

  @override
  String get filesNewFolder => '新增資料夾';

  @override
  String get filesNewFolderName => '新增資料夾';

  @override
  String filesNewFolderNumbered(int number) {
    return '新增資料夾 ($number)';
  }

  @override
  String get filesUndo => '復原';

  @override
  String get filesUndoNewFolder => '復原新增資料夾';

  @override
  String get filesUndoRename => '復原重新命名';

  @override
  String get filesUndoTrash => '復原丟到垃圾桶';

  @override
  String get filesUndoMove => '復原移動';

  @override
  String get filesUndoCopy => '復原複製';

  @override
  String filesUndoFailed(String problem) {
    return '這項變更已無法復原。$problem';
  }

  @override
  String get filesSelectAll => '全選';

  @override
  String get filesViewList => '清單';

  @override
  String get filesViewGrid => '格狀';

  @override
  String get filesViewDetails => '詳細資料';

  @override
  String get filesSortByName => '依名稱排序';

  @override
  String get filesSortByModified => '依修改日期排序';

  @override
  String get filesSortBySize => '依大小排序';

  @override
  String get filesSortByType => '依類型排序';

  @override
  String get filesShowHidden => '顯示隱藏的檔案';

  @override
  String get filesHideHidden => '不顯示隱藏的檔案';

  @override
  String get filesMoreActions => '更多動作';

  @override
  String get filesActions => '動作';

  @override
  String get filesSort => '排序';

  @override
  String get filesView => '檢視';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu：$value';
  }

  @override
  String get filesName => '名稱';

  @override
  String get filesDateModified => '修改日期';

  @override
  String get filesSize => '大小';

  @override
  String get filesType => '類型';

  @override
  String get filesClearSelection => '取消選取';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選取 $count 個',
      one: '已選取 1 個',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => '允許存取';

  @override
  String get filesReconnect => '重新連線';

  @override
  String filesRecycleOneTitle(String name) {
    return '要將「$name」移到資源回收筒嗎？';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要將 $count 個項目移到資源回收筒嗎？',
      one: '要將 1 個項目移到資源回收筒嗎？',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody => '你可以從資源回收筒還原它們，但無法使用「復原」。';

  @override
  String filesDeleteOneTitle(String name) {
    return '要永久刪除「$name」嗎？';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要永久刪除 $count 個項目嗎？',
      one: '要永久刪除 1 個項目嗎？',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => '此動作無法復原。';

  @override
  String get filesDeleteForeverBody => '它們不會進入垃圾桶，且此動作無法復原。';

  @override
  String filesEmptyTrashTitle(String place) {
    return '要清空 $place 的垃圾桶嗎？';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目將被永久刪除。此動作無法復原。',
      one: '1 個項目將被永久刪除。此動作無法復原。',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name 太大，無法當作桌布。';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name 無法當作桌布。';
  }

  @override
  String filesNotFound(String location) {
    return '找不到 $location';
  }

  @override
  String get filesNoSources => '沒有可顯示的檔案';

  @override
  String get filesNoSourcesBody => '這個桌面沒有檔案來源。';

  @override
  String filesToday(String time) {
    return '今天 $time';
  }

  @override
  String filesYesterday(String time) {
    return '昨天 $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '「$name」已不存在。';
  }

  @override
  String get filesProblemNotFoundItem => '這個項目已不存在。';

  @override
  String filesProblemExists(String name) {
    return '這裡已有名為「$name」的項目。';
  }

  @override
  String get filesProblemExistsItem => '這裡已有同名的項目。';

  @override
  String get filesProblemDenied => '你沒有在這裡執行此動作的權限。';

  @override
  String get filesProblemNoSpace => '空間不足。';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place 空間不足。';
  }

  @override
  String get filesProblemInvalidName => '無法使用這個名稱。';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '無法使用「$name」作為名稱。請避免使用 \\ / : * ? \" < > |，名稱結尾也不能是句點或空格。';
  }

  @override
  String filesProblemBusy(String name) {
    return '「$name」正在使用中。請關閉它後再試一次。';
  }

  @override
  String get filesProblemBusyItem => '這個項目正在使用中。請關閉它後再試一次。';

  @override
  String get filesProblemUnsupported => '這個位置不支援此動作。';

  @override
  String filesProblemDisconnected(String place) {
    return '$place 未連線。';
  }

  @override
  String get filesProblemDisconnectedDevice => '裝置未連線。';

  @override
  String get filesProblemCancelled => '已停止。';

  @override
  String get filesProblemFailed => '發生錯誤，請再試一次。';

  @override
  String get cancel => '取消';

  @override
  String get ok => '確定';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '無法複製「$name」',
      'move': '無法移動「$name」',
      'trash': '無法將「$name」丟到垃圾桶',
      'delete': '無法刪除「$name」',
      'restore': '無法還原「$name」',
      'other': '無法完成「$name」的動作',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': '無法複製這些項目',
      'move': '無法移動這些項目',
      'trash': '無法將這些項目丟到垃圾桶',
      'delete': '無法刪除這些項目',
      'restore': '無法還原這些項目',
      'other': '無法完成這些項目的動作',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法複製',
      one: '1 個項目無法複製',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法移動',
      one: '1 個項目無法移動',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法丟到垃圾桶',
      one: '1 個項目無法丟到垃圾桶',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法刪除',
      one: '1 個項目無法刪除',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法還原',
      one: '1 個項目無法還原',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目失敗',
      one: '1 個項目失敗',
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
    return '這裡已有名為「$name」的資料夾';
  }

  @override
  String filesConflictItem(String name) {
    return '這裡已有名為「$name」的項目';
  }

  @override
  String get filesConflictForAll => '對所有衝突執行此動作';

  @override
  String get filesSkip => '略過';

  @override
  String get filesKeepBoth => '保留兩者';

  @override
  String get filesMerge => '合併';

  @override
  String get filesReplace => '取代';

  @override
  String get filesMergeHint => '合併會將兩個資料夾中的項目放在一起。同名的檔案會逐一詢問。';

  @override
  String get filesReplaceHint => '取代時，會盡可能將這裡現有的項目丟到垃圾桶。';

  @override
  String get filesIncoming => '傳入的項目';

  @override
  String get filesIncomingNewer => '傳入的項目 · 較新';

  @override
  String get filesAlreadyHere => '現有的項目';

  @override
  String get filesAlreadyHereNewer => '現有的項目 · 較新';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '正在複製「$name」',
      'copied': '已複製「$name」',
      'moving': '正在移動「$name」',
      'moved': '已移動「$name」',
      'trashing': '正在將「$name」丟到垃圾桶',
      'trashed': '已將「$name」丟到垃圾桶',
      'deleting': '正在刪除「$name」',
      'deleted': '已刪除「$name」',
      'restoring': '正在還原「$name」',
      'restored': '已還原「$name」',
      'other': '「$name」',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': '正在將「$name」複製到 $target',
      'copied': '已將「$name」複製到 $target',
      'moving': '正在將「$name」移到 $target',
      'moved': '已將「$name」移到 $target',
      'other': '「$name」→ $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在複製 $count 個項目',
      one: '正在複製 1 個項目',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已複製 $count 個項目',
      one: '已複製 1 個項目',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在移動 $count 個項目',
      one: '正在移動 1 個項目',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移動 $count 個項目',
      one: '已移動 1 個項目',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在將 $count 個項目丟到垃圾桶',
      one: '正在將 1 個項目丟到垃圾桶',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個項目丟到垃圾桶',
      one: '已將 1 個項目丟到垃圾桶',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在刪除 $count 個項目',
      one: '正在刪除 1 個項目',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已刪除 $count 個項目',
      one: '已刪除 1 個項目',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在還原 $count 個項目',
      one: '正在還原 1 個項目',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已還原 $count 個項目',
      one: '已還原 1 個項目',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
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
      other: '正在將 $count 個項目複製到 $target',
      one: '正在將 1 個項目複製到 $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個項目複製到 $target',
      one: '已將 1 個項目複製到 $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在將 $count 個項目移到 $target',
      one: '正在將 1 個項目移到 $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個項目移到 $target',
      one: '已將 1 個項目移到 $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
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
      other: '已選取 $selected 個，共 $count 個項目',
      one: '已選取 $selected 個，共 1 個項目',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個隱藏',
      one: '1 個隱藏',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => '已篩選';

  @override
  String get filesReadOnly => '唯讀';

  @override
  String get filesSomeFailed => '部分項目失敗';

  @override
  String get filesOperationsDone => '完成';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個作業',
      one: '1 個作業',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return '檔案作業：$status';
  }

  @override
  String get filesOperations => '檔案作業';

  @override
  String get filesOperationsHeading => '作業';

  @override
  String get filesClearFinished => '清除已完成';

  @override
  String filesProgressItems(int done, int total) {
    return '$done / $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done / $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '處理 $count 個項目後已停止',
      one: '處理 1 個項目後已停止',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => '已完成';

  @override
  String get filesStop => '停止';

  @override
  String get filesShowDetails => '詳細資料';

  @override
  String get filesKindFolder => '資料夾';

  @override
  String get filesKindFile => '檔案';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext 文字檔',
      'code': '$ext 原始碼檔案',
      'image': '$ext 影像',
      'audio': '$ext 音訊',
      'video': '$ext 影片',
      'archive': '$ext 壓縮檔',
      'document': '$ext 文件',
      'other': '$ext 檔案',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => '項目動作';

  @override
  String get filesFolderActions => '資料夾動作';

  @override
  String filesNeedsPermission(String place) {
    return '$place 需要你的許可';
  }

  @override
  String filesNotConnected(String place) {
    return '$place 未連線';
  }

  @override
  String get filesAllowAccessHint => '允許存取後，「檔案」才能顯示和變更這裡的檔案。';

  @override
  String get filesReconnectHint => '重新連線即可再次查看其中的檔案。';

  @override
  String get filesFix => '修正';

  @override
  String get filesTryAgain => '再試一次';

  @override
  String get filesNoPermissionFolder => '你沒有開啟此資料夾的權限';

  @override
  String get filesFolderGone => '此資料夾已不存在';

  @override
  String get filesFolderGoneHint => '它可能已被移動、重新命名或刪除。';

  @override
  String get filesCantBrowse => '無法瀏覽這個位置';

  @override
  String get filesCantOpenFolder => '無法開啟此資料夾';

  @override
  String get filesCantOpenFolderHint => '請確認它仍可使用，然後再試一次。';

  @override
  String get filesGoBack => '返回';

  @override
  String filesGoTo(String place) {
    return '前往 $place';
  }

  @override
  String get filesTrashEmpty => '垃圾桶是空的';

  @override
  String get filesTrashEmptyHint => '丟到垃圾桶的項目會留在這裡，直到你清空垃圾桶。';

  @override
  String filesNoMatches(String filter) {
    return '沒有符合「$filter」的項目';
  }

  @override
  String get filesFolderEmpty => '此資料夾是空的';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個隱藏項目未顯示。',
      one: '有 1 個隱藏項目未顯示。',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column，遞增排序';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column，遞減排序';
  }

  @override
  String get filesColumnFrom => '原始位置';

  @override
  String get filesColumnDeleted => '刪除日期';

  @override
  String get filesItemCut => '已剪下';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name，從 $place 刪除';
  }

  @override
  String get filesTrash => '垃圾桶';

  @override
  String filesFilterNamed(String folder) {
    return '篩選 $folder';
  }

  @override
  String get filesCloseFilter => '關閉篩選';

  @override
  String get filesHideSidebar => '隱藏側邊欄';

  @override
  String get filesShowSidebar => '顯示側邊欄';

  @override
  String get filesLocation => '位置';

  @override
  String get filesEditLocation => '編輯位置';

  @override
  String filesFoldersIn(String folder) {
    return '$folder 中的資料夾';
  }

  @override
  String get filesCantList => '無法列出此資料夾的內容';

  @override
  String get filesNoFoldersInside => '裡面沒有資料夾';

  @override
  String get filesNoMatchingFolders => '沒有符合的資料夾';

  @override
  String get filesFilterFolders => '篩選資料夾';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => '關閉其他';

  @override
  String get filesCloseTabsRight => '關閉右側的分頁';

  @override
  String get filesCloseAllTabs => '全部關閉';

  @override
  String get filesCloseThisTab => '關閉此分頁';

  @override
  String get filesTab => '分頁';

  @override
  String get filesTabs => '分頁';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個分頁',
      one: '1 個分頁',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title，第 $number 個分頁，共 $total 個';
  }

  @override
  String get filesPlaces => '位置';

  @override
  String filesPreviewOf(String name) {
    return '$name 的預覽';
  }

  @override
  String get filesClosePreview => '關閉預覽';

  @override
  String filesModifiedAt(String date) {
    return '修改於 $date';
  }

  @override
  String filesShowingFirst(String size) {
    return '僅顯示前 $size。';
  }

  @override
  String get filesEditCopy => '編輯複本';

  @override
  String get filesCantPreview => '無法預覽此檔案';

  @override
  String get filesCantShowImage => '無法顯示此影像';

  @override
  String get filesPlaceHome => '個人專屬資料夾';

  @override
  String get filesPlaceDesktop => '桌面';

  @override
  String get filesPlaceDocuments => '文件';

  @override
  String get filesPlaceDownloads => '下載';

  @override
  String get filesPlacePictures => '圖片';

  @override
  String get filesPlaceMusic => '音樂';

  @override
  String get filesPlaceVideos => '影片';

  @override
  String get filesPlace => '位置';

  @override
  String get filesMoveUp => '上移';

  @override
  String filesSectionCollapsed(String title) {
    return '$title，已收合';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title，已展開';
  }

  @override
  String get filesClosePlaces => '關閉位置列表';

  @override
  String get filesPinned => '已固定';

  @override
  String filesNeedsPermissionLong(String place) {
    return '「檔案」需要你的許可才能顯示 $place。';
  }

  @override
  String get filesAllFiles => '所有檔案';

  @override
  String get filesCantOpenRetry => '無法開啟此資料夾。再試一次';

  @override
  String get filesCantOpenShort => '無法開啟';

  @override
  String get editorQuickNote => '快速筆記';

  @override
  String get editorUndo => '復原';

  @override
  String get editorRedo => '重做';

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

  @override
  String get filesDriveLocal => '本機磁碟';

  @override
  String get filesDriveUsb => 'USB 磁碟機';

  @override
  String get filesDriveNetwork => '網路磁碟機';

  @override
  String get filesDriveDisc => '光碟機';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
