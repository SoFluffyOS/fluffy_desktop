// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class FilesLocalizationsZh extends FilesLocalizations {
  FilesLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => '打开所在文件夹';

  @override
  String get filesFilterFolder => '搜索此文件夹';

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
  String get filesOpenWith => '打开方式';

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
  String get filesShare => '分享…';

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
  String get filesExtract => '解压';

  @override
  String get filesCompress => '压缩为 ZIP 文件';

  @override
  String get filesArchiveName => '压缩文件';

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
  String get filesProperties => '属性';

  @override
  String get filesContains => '包含';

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
      other: '$filesString 个文件',
      one: '1 个文件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString 个文件夹',
      one: '1 个文件夹',
    );
    return '$_temp0，$_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size（$bytesString 字节）',
      one: '$size（1 字节）',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside => '有些文件夹无法读取，实际可能更多。';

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
  String get filesUndoExtract => '撤销解压';

  @override
  String get filesUndoCompress => '撤销压缩';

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
  String get filesProblemUnreadable => '此文件已损坏，或是用这里打不开的方式压缩的。';

  @override
  String get filesProblemLocked => '此 ZIP 文件有密码。';

  @override
  String get filesProblemWrongPassword => '密码不对。';

  @override
  String filesPasswordTitle(String name) {
    return '“$name”的密码';
  }

  @override
  String get filesPassword => '密码';

  @override
  String get filesPasswordShow => '显示密码';

  @override
  String get filesPasswordHide => '隐藏密码';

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
      'extract': '无法解压“$name”',
      'compress': '无法压缩“$name”',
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
      'extract': '无法解压这些项目',
      'compress': '无法压缩这些项目',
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
      other: '$count 个项目无法解压',
      one: '1 个项目无法解压',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目无法压缩',
      one: '1 个项目无法压缩',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目失败',
      one: '1 个项目失败',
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
      'extracting': '正在解压“$name”',
      'extracted': '已解压“$name”',
      'compressing': '正在压缩“$name”',
      'compressed': '已压缩“$name”',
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
      other: '正在解压 $count 个项目',
      one: '正在解压 1 个项目',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已解压 $count 个项目',
      one: '已解压 1 个项目',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在压缩 $count 个项目',
      one: '正在压缩 1 个项目',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已压缩 $count 个项目',
      one: '已压缩 1 个项目',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个项目',
      one: '1 个项目',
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
  String get filesSearching => '正在搜索子文件夹…';

  @override
  String get filesSearchingStill => '正在搜索子文件夹…';

  @override
  String get filesFoundMore => '仅显示最先找到的项目';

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
    return '搜索 $folder';
  }

  @override
  String get filesCloseFilter => '关闭搜索';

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
class FilesLocalizationsZhHant extends FilesLocalizationsZh {
  FilesLocalizationsZhHant() : super('zh_Hant');

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => '打開所在的資料夾';

  @override
  String get filesFilterFolder => '搜尋此資料夾';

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
  String get filesOpenWith => '開啟方式';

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
  String get filesShare => '分享…';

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
  String get filesExtract => '解壓縮';

  @override
  String get filesCompress => '壓縮成 ZIP 檔案';

  @override
  String get filesArchiveName => '壓縮檔';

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
  String get filesProperties => '屬性';

  @override
  String get filesContains => '包含';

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
      other: '$filesString 個檔案',
      one: '1 個檔案',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString 個資料夾',
      one: '1 個資料夾',
    );
    return '$_temp0，$_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size（$bytesString 位元組）',
      one: '$size（1 位元組）',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside => '有些資料夾無法讀取，實際可能更多。';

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
  String get filesUndoExtract => '復原解壓縮';

  @override
  String get filesUndoCompress => '復原壓縮';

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
  String get filesProblemUnreadable => '這個檔案已損毀，或是用這裡無法打開的方式壓縮的。';

  @override
  String get filesProblemLocked => '這個 ZIP 檔案有密碼。';

  @override
  String get filesProblemWrongPassword => '密碼不對。';

  @override
  String filesPasswordTitle(String name) {
    return '「$name」的密碼';
  }

  @override
  String get filesPassword => '密碼';

  @override
  String get filesPasswordShow => '顯示密碼';

  @override
  String get filesPasswordHide => '隱藏密碼';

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
      'extract': '無法解壓縮「$name」',
      'compress': '無法壓縮「$name」',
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
      'extract': '無法解壓縮這些項目',
      'compress': '無法壓縮這些項目',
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
      other: '$count 個項目無法解壓縮',
      one: '1 個項目無法解壓縮',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法壓縮',
      one: '1 個項目無法壓縮',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目失敗',
      one: '1 個項目失敗',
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
      'extracting': '正在解壓縮「$name」',
      'extracted': '已解壓縮「$name」',
      'compressing': '正在壓縮「$name」',
      'compressed': '已壓縮「$name」',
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
      other: '正在解壓縮 $count 個項目',
      one: '正在解壓縮 1 個項目',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已解壓縮 $count 個項目',
      one: '已解壓縮 1 個項目',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在壓縮 $count 個項目',
      one: '正在壓縮 1 個項目',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已壓縮 $count 個項目',
      one: '已壓縮 1 個項目',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目',
      one: '1 個項目',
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
  String get filesSearching => '正在搜尋子資料夾…';

  @override
  String get filesSearchingStill => '正在搜尋子資料夾…';

  @override
  String get filesFoundMore => '僅顯示最先找到的項目';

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
    return '搜尋 $folder';
  }

  @override
  String get filesCloseFilter => '關閉搜尋';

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
