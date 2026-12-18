// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DesktopLocalizationsEn extends DesktopLocalizations {
  DesktopLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appLaunch => 'Launch';

  @override
  String get appOpen => 'Open';

  @override
  String appOpenNamed(String app) {
    return 'Open $app';
  }

  @override
  String get appOpenNewWindow => 'Open new window';

  @override
  String windowNumbered(String app, int number) {
    return '$app · $number';
  }

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Window $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowActivate => 'Activate';

  @override
  String get windowRestore => 'Restore';

  @override
  String get windowMinimize => 'Minimize';

  @override
  String get windowMaximize => 'Maximize';

  @override
  String get windowClose => 'Close';

  @override
  String get windowMenu => 'Window menu';

  @override
  String get windowSnapLeft => 'Snap left';

  @override
  String get windowSnapRight => 'Snap right';

  @override
  String windowOpening(String app) {
    return 'Opening $app';
  }

  @override
  String get windowAccessDenied => 'Access denied';

  @override
  String get windowDisconnected => 'Disconnected';

  @override
  String get windowLaunchFailed => 'Could not launch app';

  @override
  String get retry => 'Retry';

  @override
  String get snapLeftHalf => 'Left half';

  @override
  String get snapRightHalf => 'Right half';

  @override
  String get snapTopLeft => 'Top left';

  @override
  String get snapTopRight => 'Top right';

  @override
  String get snapBottomLeft => 'Bottom left';

  @override
  String get snapBottomRight => 'Bottom right';

  @override
  String get dockLauncher => 'Launcher';

  @override
  String get dockHide => 'Hide dock';

  @override
  String get dockShow => 'Show dock';

  @override
  String get dockPin => 'Pin to dock';

  @override
  String get dockUnpin => 'Unpin from dock';

  @override
  String get notifications => 'Notifications';

  @override
  String notificationsNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count new',
      one: 'Notifications, 1 new',
    );
    return '$_temp0';
  }

  @override
  String get notificationsClose => 'Close notifications';

  @override
  String get notificationsClearAll => 'Clear all';

  @override
  String get notificationsOpenHere =>
      'Select a notification to open its app here';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationsEmptyHint => 'New ones appear here.';

  @override
  String get notificationDismiss => 'Dismiss';

  @override
  String notificationReplyTo(String app) {
    return 'Reply to $app';
  }

  @override
  String get notificationSend => 'Send';

  @override
  String get doNotDisturb => 'Do Not Disturb';

  @override
  String doNotDisturbSilencing(String device) {
    return 'Silencing $device';
  }

  @override
  String get doNotDisturbOn => 'On';

  @override
  String doNotDisturbOffOn(String device) {
    return 'Off on $device';
  }

  @override
  String get doNotDisturbOff => 'Off';

  @override
  String get battery => 'Battery';

  @override
  String batteryLevel(int level) {
    return '$level %';
  }

  @override
  String batteryLabel(int level, String state) {
    return 'Battery $level %, $state';
  }

  @override
  String get launcherSearch => 'Search apps';

  @override
  String get launcherShow => 'Show launcher';

  @override
  String get launcherClose => 'Close launcher';

  @override
  String get launcherPinned => 'Pinned to dock';

  @override
  String get launcherNotPinned => 'Not pinned';

  @override
  String get launcherOpenWindows => 'Open windows';

  @override
  String get launcherRecent => 'Recent';

  @override
  String get launcherNoApps => 'No apps available';

  @override
  String get launcherNoMatches => 'No matching apps';

  @override
  String get launcherAllApps => 'All apps';

  @override
  String get launcherResults => 'Search results';

  @override
  String get launcherKeys => 'Enter to open   ·   Esc to close';

  @override
  String launcherAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get switcherCancel => 'Cancel switching';

  @override
  String get switcherKeys => 'Release to switch   ·   Esc to cancel';

  @override
  String switcherHold(String keys, String key) {
    return 'Hold $keys, press $key to move';
  }

  @override
  String switcherBack(String keys) {
    return '$keys goes back';
  }

  @override
  String get switcherRelease => 'Release to switch';

  @override
  String get desktop => 'Desktop';

  @override
  String get desktopMenu => 'Desktop menu';

  @override
  String get desktopSettings => 'Settings';

  @override
  String get desktopLightTheme => 'Use light theme';

  @override
  String get desktopDarkTheme => 'Use dark theme';

  @override
  String get desktopSideBySide => 'Arrange side by side';

  @override
  String get desktopMinimizeAll => 'Minimize all';

  @override
  String desktopNumber(int number) {
    return 'Desktop $number';
  }

  @override
  String desktopPosition(int number, int total) {
    return 'Desktop $number of $total';
  }

  @override
  String get desktopNew => 'New desktop';

  @override
  String desktopClose(int number) {
    return 'Close desktop $number';
  }

  @override
  String windowMoveToDesktop(int number) {
    return 'Move to desktop $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Move to a new desktop';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get batteryOnBattery => 'On battery';

  @override
  String get batteryCharging => 'Charging';

  @override
  String get batteryChargingUsb => 'Charging over USB';

  @override
  String get batteryChargingWireless => 'Charging wirelessly';

  @override
  String get notificationAgeNow => 'now';

  @override
  String notificationAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String notificationAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String get notificationAgeYesterday => 'Yesterday';

  @override
  String notificationAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '1 d',
    );
    return '$_temp0';
  }

  @override
  String get shortcutsProfileStandard => 'Standard';

  @override
  String get shortcutsProfileNavigation => 'Navigation';

  @override
  String get shortcutsShowLauncher => 'Show launcher';

  @override
  String get shortcutsShowNotifications => 'Show notifications';

  @override
  String get shortcutsNextWindow => 'Next window';

  @override
  String get shortcutsPreviousWindow => 'Previous window';

  @override
  String get shortcutsCloseWindow => 'Close window';

  @override
  String get shortcutsMinimizeWindow => 'Minimize window';

  @override
  String get shortcutsToggleMaximize => 'Toggle maximize';

  @override
  String get shortcutsRestoreWindow => 'Restore window';

  @override
  String get shortcutsSnapLeft => 'Snap left';

  @override
  String get shortcutsSnapRight => 'Snap right';

  @override
  String get shortcutsSnapTopLeft => 'Snap top left';

  @override
  String get shortcutsSnapTopRight => 'Snap top right';

  @override
  String get shortcutsSnapBottomLeft => 'Snap bottom left';

  @override
  String get shortcutsSnapBottomRight => 'Snap bottom right';

  @override
  String get shortcutsOpenSettings => 'Open settings';

  @override
  String get shortcutsPreviousDesktop => 'Previous desktop';

  @override
  String get shortcutsNextDesktop => 'Next desktop';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Move window to previous desktop';

  @override
  String get shortcutsMoveToNextDesktop => 'Move window to next desktop';

  @override
  String get shortcutsUnassigned => 'Unassigned';

  @override
  String get shortcutsReserved =>
      'Reserved shortcut. Choose another combination.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Already used by $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Shrink to the edge';

  @override
  String get prefsDockHide => 'Hide until the pointer reaches the edge';

  @override
  String get prefsDockOverlap => 'Let windows go over it';

  @override
  String get prefsDockDocked => 'Keep it docked';

  @override
  String get prefsEdgeBottom => 'Bottom';

  @override
  String get prefsEdgeLeft => 'Left';

  @override
  String get prefsEdgeRight => 'Right';

  @override
  String get prefsDockedFit => 'Fit the icons';

  @override
  String get prefsDockedFull => 'Full length of the edge';

  @override
  String get prefsWallpaperFill => 'Fill';

  @override
  String get prefsWallpaperFit => 'Fit';

  @override
  String get filesTitle => 'Files';

  @override
  String get filesNewTab => 'New tab';

  @override
  String get filesCloseTab => 'Close tab';

  @override
  String get filesReopenTab => 'Reopen closed tab';

  @override
  String get filesNextTab => 'Next tab';

  @override
  String get filesPreviousTab => 'Previous tab';

  @override
  String get filesOpenFolderInNewTab => 'Open folder in new tab';

  @override
  String get filesFilterFolder => 'Filter this folder';

  @override
  String get filesTypeLocation => 'Type a location';

  @override
  String get filesBack => 'Back';

  @override
  String get filesForward => 'Forward';

  @override
  String get filesUpOneLevel => 'Up one level';

  @override
  String get filesOpen => 'Open';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Open in new tabs',
      one: 'Open in new tab',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Preview';

  @override
  String get filesSetAsWallpaper => 'Set as wallpaper';

  @override
  String get filesCut => 'Cut';

  @override
  String get filesCopy => 'Copy';

  @override
  String get filesPaste => 'Paste';

  @override
  String filesPasteNamed(String name) {
    return 'Paste \"$name\"';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paste $count items',
      one: 'Paste 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Paste into folder';

  @override
  String get filesRename => 'Rename';

  @override
  String get filesMoveToTrash => 'Move to trash';

  @override
  String get filesMoveToRecycleBin => 'Move to Recycle Bin';

  @override
  String get filesDeletePermanently => 'Delete permanently';

  @override
  String get filesDelete => 'Delete';

  @override
  String get filesPinToSidebar => 'Pin to sidebar';

  @override
  String get filesUnpinFromSidebar => 'Unpin from sidebar';

  @override
  String get filesCopyPath => 'Copy path';

  @override
  String get filesRestore => 'Restore';

  @override
  String get filesEmptyTrash => 'Empty trash';

  @override
  String get filesRefresh => 'Refresh';

  @override
  String get filesNewFolder => 'New folder';

  @override
  String get filesNewFolderName => 'New folder';

  @override
  String filesNewFolderNumbered(int number) {
    return 'New folder ($number)';
  }

  @override
  String get filesUndo => 'Undo';

  @override
  String get filesUndoNewFolder => 'Undo new folder';

  @override
  String get filesUndoRename => 'Undo rename';

  @override
  String get filesUndoTrash => 'Undo move to trash';

  @override
  String get filesUndoMove => 'Undo move';

  @override
  String get filesUndoCopy => 'Undo copy';

  @override
  String filesUndoFailed(String problem) {
    return 'That change can\'t be undone anymore. $problem';
  }

  @override
  String get filesSelectAll => 'Select all';

  @override
  String get filesViewList => 'List';

  @override
  String get filesViewGrid => 'Grid';

  @override
  String get filesViewDetails => 'Details';

  @override
  String get filesSortByName => 'Sort by name';

  @override
  String get filesSortByModified => 'Sort by date modified';

  @override
  String get filesSortBySize => 'Sort by size';

  @override
  String get filesSortByType => 'Sort by type';

  @override
  String get filesShowHidden => 'Show hidden files';

  @override
  String get filesHideHidden => 'Hide hidden files';

  @override
  String get filesMoreActions => 'More actions';

  @override
  String get filesActions => 'Actions';

  @override
  String get filesSort => 'Sort';

  @override
  String get filesView => 'View';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Name';

  @override
  String get filesDateModified => 'Date modified';

  @override
  String get filesSize => 'Size';

  @override
  String get filesType => 'Type';

  @override
  String get filesClearSelection => 'Clear selection';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Allow access';

  @override
  String get filesReconnect => 'Reconnect';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Move \"$name\" to the Recycle Bin?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count items to the Recycle Bin?',
      one: 'Move 1 item to the Recycle Bin?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'You can restore them from the Recycle Bin, but not with Undo.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Delete \"$name\" for good?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count items for good?',
      one: 'Delete 1 item for good?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'This can\'t be undone.';

  @override
  String get filesDeleteForeverBody =>
      'They won\'t go to the trash, and this can\'t be undone.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Empty the trash of $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items will be deleted for good. This can\'t be undone.',
      one: '1 item will be deleted for good. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name is too large for a wallpaper.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name can\'t be used as a wallpaper.';
  }

  @override
  String filesNotFound(String location) {
    return 'Couldn\'t find $location';
  }

  @override
  String get filesNoSources => 'No files to show';

  @override
  String get filesNoSourcesBody => 'This desktop has no file sources.';

  @override
  String filesToday(String time) {
    return 'Today $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Yesterday $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '\"$name\" doesn\'t exist anymore.';
  }

  @override
  String get filesProblemNotFoundItem => 'This item doesn\'t exist anymore.';

  @override
  String filesProblemExists(String name) {
    return 'An item named \"$name\" is already there.';
  }

  @override
  String get filesProblemExistsItem =>
      'An item named like this is already there.';

  @override
  String get filesProblemDenied =>
      'You don\'t have permission to do that here.';

  @override
  String get filesProblemNoSpace => 'There isn\'t enough space.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'There isn\'t enough space on $place.';
  }

  @override
  String get filesProblemInvalidName => 'That name can\'t be used.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '\"$name\" can\'t be used as a name. Avoid \\ / : * ? \" < > | and a dot or space at the end.';
  }

  @override
  String filesProblemBusy(String name) {
    return '\"$name\" is in use. Close it and try again.';
  }

  @override
  String get filesProblemBusyItem =>
      'This item is in use. Close it and try again.';

  @override
  String get filesProblemUnsupported => 'This place doesn\'t support that.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place isn\'t connected.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'The device isn\'t connected.';

  @override
  String get filesProblemCancelled => 'Stopped.';

  @override
  String get filesProblemFailed => 'Something went wrong. Try again.';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Couldn\'t copy \"$name\"',
      'move': 'Couldn\'t move \"$name\"',
      'trash': 'Couldn\'t move \"$name\" to the trash',
      'delete': 'Couldn\'t delete \"$name\"',
      'restore': 'Couldn\'t restore \"$name\"',
      'other': 'Couldn\'t finish with \"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Couldn\'t copy the items',
      'move': 'Couldn\'t move the items',
      'trash': 'Couldn\'t move the items to the trash',
      'delete': 'Couldn\'t delete the items',
      'restore': 'Couldn\'t restore the items',
      'other': 'Couldn\'t finish with the items',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be copied',
      one: '1 item couldn\'t be copied',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be moved',
      one: '1 item couldn\'t be moved',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be moved to the trash',
      one: '1 item couldn\'t be moved to the trash',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be deleted',
      one: '1 item couldn\'t be deleted',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items couldn\'t be restored',
      one: '1 item couldn\'t be restored',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items failed',
      one: '1 item failed',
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
    return 'A folder named \"$name\" is already here';
  }

  @override
  String filesConflictItem(String name) {
    return 'An item named \"$name\" is already here';
  }

  @override
  String get filesConflictForAll => 'Do this for all conflicts';

  @override
  String get filesSkip => 'Skip';

  @override
  String get filesKeepBoth => 'Keep both';

  @override
  String get filesMerge => 'Merge';

  @override
  String get filesReplace => 'Replace';

  @override
  String get filesMergeHint =>
      'Merging puts the items of both folders together. Files with the same name are asked about one by one.';

  @override
  String get filesReplaceHint =>
      'Replacing moves the item that is there now to the trash when it can.';

  @override
  String get filesIncoming => 'Incoming';

  @override
  String get filesIncomingNewer => 'Incoming · newer';

  @override
  String get filesAlreadyHere => 'Already here';

  @override
  String get filesAlreadyHereNewer => 'Already here · newer';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copying \"$name\"',
      'copied': 'Copied \"$name\"',
      'moving': 'Moving \"$name\"',
      'moved': 'Moved \"$name\"',
      'trashing': 'Moving \"$name\" to the trash',
      'trashed': 'Moved \"$name\" to the trash',
      'deleting': 'Deleting \"$name\"',
      'deleted': 'Deleted \"$name\"',
      'restoring': 'Restoring \"$name\"',
      'restored': 'Restored \"$name\"',
      'other': '\"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copying \"$name\" to $target',
      'copied': 'Copied \"$name\" to $target',
      'moving': 'Moving \"$name\" to $target',
      'moved': 'Moved \"$name\" to $target',
      'other': '\"$name\" → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copying $count items',
      one: 'Copying 1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count items',
      one: 'Copied 1 item',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moving $count items',
      one: 'Moving 1 item',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count items',
      one: 'Moved 1 item',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moving $count items to the trash',
      one: 'Moving 1 item to the trash',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count items to the trash',
      one: 'Moved 1 item to the trash',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleting $count items',
      one: 'Deleting 1 item',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count items',
      one: 'Deleted 1 item',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restoring $count items',
      one: 'Restoring 1 item',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count items',
      one: 'Restored 1 item',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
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
      other: 'Copying $count items to $target',
      one: 'Copying 1 item to $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count items to $target',
      one: 'Copied 1 item to $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moving $count items to $target',
      one: 'Moving 1 item to $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count items to $target',
      one: 'Moved 1 item to $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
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
      other: '$selected of $count items selected',
      one: '$selected of 1 item selected',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hidden',
      one: '1 hidden',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtered';

  @override
  String get filesReadOnly => 'Read only';

  @override
  String get filesSomeFailed => 'Some items failed';

  @override
  String get filesOperationsDone => 'Done';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operations',
      one: '1 operation',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'File operations: $status';
  }

  @override
  String get filesOperations => 'File operations';

  @override
  String get filesOperationsHeading => 'Operations';

  @override
  String get filesClearFinished => 'Clear finished';

  @override
  String filesProgressItems(int done, int total) {
    return '$done of $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done of $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stopped after $count items',
      one: 'Stopped after 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Finished';

  @override
  String get filesStop => 'Stop';

  @override
  String get filesShowDetails => 'Details';

  @override
  String get filesKindFolder => 'Folder';

  @override
  String get filesKindFile => 'File';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': '$ext text',
      'code': '$ext source file',
      'image': '$ext image',
      'audio': '$ext audio',
      'video': '$ext video',
      'archive': '$ext archive',
      'document': '$ext document',
      'other': '$ext file',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Item actions';

  @override
  String get filesFolderActions => 'Folder actions';

  @override
  String filesNeedsPermission(String place) {
    return '$place needs your permission';
  }

  @override
  String filesNotConnected(String place) {
    return '$place isn\'t connected';
  }

  @override
  String get filesAllowAccessHint =>
      'Allow access so Files can show and change the files here.';

  @override
  String get filesReconnectHint => 'Reconnect to see its files again.';

  @override
  String get filesFix => 'Fix';

  @override
  String get filesTryAgain => 'Try again';

  @override
  String get filesNoPermissionFolder =>
      'You don\'t have permission to open this folder';

  @override
  String get filesFolderGone => 'This folder no longer exists';

  @override
  String get filesFolderGoneHint =>
      'It may have been moved, renamed or deleted.';

  @override
  String get filesCantBrowse => 'This place can\'t be browsed';

  @override
  String get filesCantOpenFolder => 'Couldn\'t open this folder';

  @override
  String get filesCantOpenFolderHint =>
      'Check that it is still available, then try again.';

  @override
  String get filesGoBack => 'Go back';

  @override
  String filesGoTo(String place) {
    return 'Go to $place';
  }

  @override
  String get filesTrashEmpty => 'The trash is empty';

  @override
  String get filesTrashEmptyHint =>
      'Items you move to the trash stay here until you empty it.';

  @override
  String filesNoMatches(String filter) {
    return 'Nothing matches \"$filter\"';
  }

  @override
  String get filesFolderEmpty => 'This folder is empty';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hidden items not shown.',
      one: '1 hidden item not shown.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, sorted ascending';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, sorted descending';
  }

  @override
  String get filesColumnFrom => 'From';

  @override
  String get filesColumnDeleted => 'Deleted';

  @override
  String get filesItemCut => 'cut';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, deleted from $place';
  }

  @override
  String get filesTrash => 'Trash';

  @override
  String filesFilterNamed(String folder) {
    return 'Filter $folder';
  }

  @override
  String get filesCloseFilter => 'Close filter';

  @override
  String get filesHideSidebar => 'Hide sidebar';

  @override
  String get filesShowSidebar => 'Show sidebar';

  @override
  String get filesLocation => 'Location';

  @override
  String get filesEditLocation => 'Edit location';

  @override
  String filesFoldersIn(String folder) {
    return 'Folders in $folder';
  }

  @override
  String get filesCantList => 'Couldn\'t list this folder';

  @override
  String get filesNoFoldersInside => 'No folders inside';

  @override
  String get filesNoMatchingFolders => 'No matching folders';

  @override
  String get filesFilterFolders => 'Filter folders';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Close others';

  @override
  String get filesCloseTabsRight => 'Close tabs to the right';

  @override
  String get filesCloseAllTabs => 'Close all';

  @override
  String get filesCloseThisTab => 'Close this tab';

  @override
  String get filesTab => 'Tab';

  @override
  String get filesTabs => 'Tabs';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tabs',
      one: '1 tab',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, tab $number of $total';
  }

  @override
  String get filesPlaces => 'Places';

  @override
  String filesPreviewOf(String name) {
    return 'Preview of $name';
  }

  @override
  String get filesClosePreview => 'Close preview';

  @override
  String filesModifiedAt(String date) {
    return 'Modified $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Showing the first $size.';
  }

  @override
  String get filesEditCopy => 'Edit a copy';

  @override
  String get filesCantPreview => 'Can\'t preview this file';

  @override
  String get filesCantShowImage => 'This image can\'t be shown';

  @override
  String get filesPlaceHome => 'Home';

  @override
  String get filesPlaceDesktop => 'Desktop';

  @override
  String get filesPlaceDocuments => 'Documents';

  @override
  String get filesPlaceDownloads => 'Downloads';

  @override
  String get filesPlacePictures => 'Pictures';

  @override
  String get filesPlaceMusic => 'Music';

  @override
  String get filesPlaceVideos => 'Videos';

  @override
  String get filesPlace => 'Place';

  @override
  String get filesMoveUp => 'Move up';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, collapsed';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, expanded';
  }

  @override
  String get filesClosePlaces => 'Close places';

  @override
  String get filesPinned => 'Pinned';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place needs your permission before Files can show it.';
  }

  @override
  String get filesAllFiles => 'All files';

  @override
  String get filesCantOpenRetry => 'Couldn\'t open this folder. Try again';

  @override
  String get filesCantOpenShort => 'Couldn\'t open';

  @override
  String get editorQuickNote => 'Quick note';

  @override
  String get editorUndo => 'Undo';

  @override
  String get editorRedo => 'Redo';

  @override
  String get editorTextSize => 'Text size';

  @override
  String get editorSizeSmall => 'Small';

  @override
  String get editorSizeDefault => 'Default';

  @override
  String get editorSizeLarge => 'Large';

  @override
  String get editorSizeExtraLarge => 'Extra large';

  @override
  String get editorNewNote => 'New note';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '1 character',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'In memory';

  @override
  String get editorInMemoryHint => 'Closing this window clears the draft.';

  @override
  String get editorHint => 'Start writing…';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsDockWindows => 'Dock & windows';

  @override
  String get settingsShortcuts => 'Shortcuts';

  @override
  String get settingsLanguageKeywords => 'translate';

  @override
  String get settingsModifiedKeyword => 'modified';

  @override
  String get settingsDarkTheme => 'Dark theme';

  @override
  String get settingsDarkThemeKeywords => 'light mode color';

  @override
  String get settingsAccentColor => 'Accent color';

  @override
  String get settingsAccentColorKeywords => 'highlight';

  @override
  String get settingsWallpaper => 'Wallpaper';

  @override
  String get settingsWallpaperKeywords =>
      'background picture photo image custom fill fit';

  @override
  String get settingsTransparency => 'Transparency';

  @override
  String get settingsTransparencyKeywords => 'blur frosted glass';

  @override
  String get settingsGlassWindows => 'Glass windows';

  @override
  String get settingsGlassWindowsKeywords =>
      'liquid glass transparent title bar blur';

  @override
  String get settingsIslands => 'Islands';

  @override
  String get settingsIslandsKeywords => 'rounded panels cards gaps layout';

  @override
  String get settingsCornerRadius => 'Corner radius';

  @override
  String get settingsCornerRadiusKeywords => 'rounded corners windows';

  @override
  String get settingsSpacing => 'Spacing';

  @override
  String get settingsSpacingKeywords => 'gap between islands padding';

  @override
  String get settingsReduceMotion => 'Reduce motion';

  @override
  String get settingsReduceMotionKeywords => 'disable animations accessibility';

  @override
  String get settingsShowClock => 'Show clock';

  @override
  String get settingsShowClockKeywords => 'date time';

  @override
  String get settingsDockBehavior => 'When windows cover the dock';

  @override
  String get settingsDockBehaviorKeywords => 'auto hide taskbar';

  @override
  String get settingsDockActiveOnly => 'Only for the active window';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock cover focused';

  @override
  String get settingsDockEdge => 'Dock edge';

  @override
  String get settingsDockEdgeKeywords => 'position';

  @override
  String get settingsDockSize => 'Dock size';

  @override
  String get settingsDockSizeKeywords => 'icons bigger smaller';

  @override
  String get settingsIndicator => 'Open app mark';

  @override
  String get settingsIndicatorKeywords =>
      'indicator dot bar running active app width length';

  @override
  String get settingsIndicatorDot => 'Dot';

  @override
  String get settingsDockedSize => 'Docked icon size';

  @override
  String get settingsDockedSizeKeywords => 'strip small';

  @override
  String get settingsDockedStyle => 'Docked style';

  @override
  String get settingsDockedStyleKeywords => 'strip length';

  @override
  String get settingsMagnify => 'Magnify on hover';

  @override
  String get settingsMagnifyKeywords => 'dock zoom enlarge icons';

  @override
  String get settingsSingleClick => 'Open files with one click';

  @override
  String get settingsSingleClickKeywords =>
      'single click double click explorer folders tap';

  @override
  String get settingsExpandOnGo => 'Open folders in the sidebar as you go';

  @override
  String get settingsExpandOnGoKeywords =>
      'expand tree sidebar folders click navigate';

  @override
  String get settingsEdgeSnap => 'Snap at screen edges';

  @override
  String get settingsEdgeSnapKeywords => 'tile drag corners';

  @override
  String get settingsLayout => 'Layout';

  @override
  String get settingsLayoutKeywords => 'save restore window positions';

  @override
  String get settingsRestoreOnStart => 'Open saved layout at startup';

  @override
  String get settingsRestoreOnStartKeywords => 'restore on start resume';

  @override
  String get settingsPinnedApps => 'Pinned apps';

  @override
  String get settingsPinnedAppsKeywords => 'pin unpin taskbar';

  @override
  String get settingsChooseSection => 'Choose section';

  @override
  String get settingsSearch => 'Search settings';

  @override
  String get settingsNoMatches => 'No matching settings';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Modified · Select to reset';

  @override
  String settingsResetToDefault(String setting) {
    return 'Reset $setting to default';
  }

  @override
  String get settingsReset => 'Reset';

  @override
  String settingsResetPage(String page) {
    return 'Reset $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Reset $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Put back the default for $setting.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Put back the defaults for the $count settings you changed on this page.',
      one: 'Put back the default for the setting you changed on this page.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Layout saved';

  @override
  String get settingsLayoutNotSaved => 'Could not save layout';

  @override
  String get settingsLayoutRestored => 'Layout restored';

  @override
  String get settingsLayoutNotRestored => 'Could not restore layout';

  @override
  String get settingsLayoutUnreadable =>
      'Could not read layout. Select Restore layout to retry.';

  @override
  String get settingsWindowLayout => 'Window layout';

  @override
  String get settingsLayoutHint =>
      'Save open apps and window positions. Drafts stay in memory.';

  @override
  String get settingsSaveLayout => 'Save layout';

  @override
  String get settingsRestoreLayout => 'Restore layout';

  @override
  String get settingsPictureUnusable => 'That picture can\'t be used.';

  @override
  String get settingsChooseAnother => 'Choose another';

  @override
  String get settingsPictureHint =>
      'To use a picture, open it in Files and choose Set as wallpaper.';

  @override
  String get settingsChoosePicture => 'Choose a picture';

  @override
  String get settingsPicture => 'Picture';

  @override
  String get settingsPictureMore => 'Picture…';

  @override
  String get shortcutsConflicts => 'Conflicts';

  @override
  String get shortcutsConflictsKeywords =>
      'shortcuts keyboard keymap conflict conflicts';

  @override
  String get shortcutsKeyboard => 'Keyboard';

  @override
  String get shortcutsKeyboardKeywords =>
      'keymap profile standard navigation preset';

  @override
  String get shortcutsCommandKeywords => 'keyboard keymap';

  @override
  String get shortcutsCustomKeyword => 'custom';

  @override
  String get shortcutsReset => 'Reset shortcuts';

  @override
  String get shortcutsResetKeywords => 'keyboard keymap defaults';

  @override
  String get shortcutsProfile => 'Keymap profile';

  @override
  String get shortcutsStandardHint =>
      'Use letters and numbers. Select any command to edit it.';

  @override
  String get shortcutsNavigationHint =>
      'Use the arrow keys for snapping and Page Up or Page Down for switching.';

  @override
  String get shortcutsPromptDesktop =>
      'Press a shortcut with Ctrl or Alt, or a function key, or choose one below.';

  @override
  String get shortcutsPromptApp => 'Press a shortcut or choose one below.';

  @override
  String get shortcutsPromptMany =>
      'Press a shortcut. Apply makes it the only one, Add keeps the others.';

  @override
  String get shortcutsEditCustom => 'Edit custom shortcut';

  @override
  String get shortcutsEdit => 'Edit shortcut';

  @override
  String get shortcutsResetTitle => 'Reset shortcuts?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Remove your changes to the $profile profile and to app shortcuts. Other profiles keep their shortcuts.';
  }

  @override
  String get shortcutsAdd => 'Add';

  @override
  String get shortcutsApply => 'Apply';

  @override
  String get shortcutsMoveHere => 'Move it here';

  @override
  String get shortcutsChoose => 'Choose shortcut';

  @override
  String get shortcutsUnassign => 'Unassign';

  @override
  String get shortcutsUseDefault => 'Use default';

  @override
  String shortcutsRemove(String keys) {
    return 'Remove $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shortcuts run more than one command',
      one: 'A shortcut runs two commands',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Change';

  @override
  String get notificationSendFailed => 'Couldn\'t send. Try again.';

  @override
  String get filesDriveLocal => 'Local disk';

  @override
  String get filesDriveUsb => 'USB drive';

  @override
  String get filesDriveNetwork => 'Network drive';

  @override
  String get filesDriveDisc => 'Disc drive';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
