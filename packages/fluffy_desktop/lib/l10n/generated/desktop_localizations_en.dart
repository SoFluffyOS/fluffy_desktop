// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DesktopLocalizationsEn extends DesktopLocalizations {
  DesktopLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appOpen => 'Open';

  @override
  String get appOpenNewWindow => 'Open new window';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Window $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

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
  String get snapLeftThird => 'Left third';

  @override
  String get snapMiddleThird => 'Middle third';

  @override
  String get snapRightThird => 'Right third';

  @override
  String get dockShow => 'Show dock';

  @override
  String get dockPin => 'Pin to dock';

  @override
  String get dockUnpin => 'Unpin from dock';

  @override
  String get launcherShow => 'Show launcher';

  @override
  String get launcherClose => 'Close launcher';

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
  String get desktopIconAdd => 'Add to desktop';

  @override
  String get desktopIconRemove => 'Remove from desktop';

  @override
  String get desktopIconsSmall => 'Small icons';

  @override
  String get desktopIconsMedium => 'Medium icons';

  @override
  String get desktopIconsLarge => 'Large icons';

  @override
  String get desktopRefresh => 'Refresh';

  @override
  String get desktopView => 'View';

  @override
  String get desktopArrange => 'Arrange';

  @override
  String get desktops => 'Desktops';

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
  String get windowMoveToNewDesktop => 'Move to a new desktop';

  @override
  String get windowSnap => 'Snap';

  @override
  String get windowKeepOnTop => 'Keep on top';

  @override
  String get windowMoveTo => 'Move to';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String pixels(int value) {
    return '$value px';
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
  String get clipboardHistory => 'Clipboard history';

  @override
  String get clipboardEmpty => 'Nothing copied yet';

  @override
  String get clipboardRemove => 'Remove a text';

  @override
  String get clipboardClear => 'Clear history';

  @override
  String get shortcutsScreenshot => 'Take a screenshot';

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
  String get cancel => 'Cancel';

  @override
  String get editorQuickNote => 'Quick note';

  @override
  String get editorUndo => 'Undo';

  @override
  String get editorRedo => 'Redo';

  @override
  String get editorFind => 'Find';

  @override
  String get editorFindNext => 'Next match';

  @override
  String get editorFindPrevious => 'Previous match';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString of $totalString';
  }

  @override
  String get editorFindNone => 'No matches';

  @override
  String get editorFindClose => 'Close search';

  @override
  String get editorFindReplace => 'Find and replace';

  @override
  String get editorReplaceWith => 'Replace with';

  @override
  String get editorReplace => 'Replace';

  @override
  String get editorReplaceAll => 'Replace all';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString replaced',
      one: '1 replaced',
    );
    return '$_temp0';
  }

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
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeKeywords =>
      'dark light mode night color appearance automatic system';

  @override
  String get prefsThemeAutomatic => 'Automatic';

  @override
  String get prefsThemeLight => 'Light';

  @override
  String get prefsThemeDark => 'Dark';

  @override
  String get settingsAccentColor => 'Accent color';

  @override
  String get settingsAccentColorKeywords => 'highlight color colour tint';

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
  String get settingsIslandsKeywords =>
      'rounded panels cards gaps layout borders outlines';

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
  String get shortcutsSectionDesktop => 'Desktop';

  @override
  String get shortcutsSectionWindows => 'Windows';

  @override
  String get shortcutsSectionSnap => 'Snapping';

  @override
  String get shortcutsSectionDesktops => 'Virtual desktops';

  @override
  String get shortcutsShowOverview => 'Show task view';

  @override
  String get overview => 'Task view';

  @override
  String get overviewClose => 'Close task view';

  @override
  String get overviewEmpty => 'No windows on this desktop';

  @override
  String get settingsTouchMode => 'Touch mode';

  @override
  String get settingsTouchModeKeywords =>
      'touch screen finger tablet bigger buttons title bar';

  @override
  String get settingsShowClock => 'Show clock';

  @override
  String get settingsShowClockKeywords => 'date time';

  @override
  String get settingsDesktopBadge => 'Name the desktop when switching';

  @override
  String get settingsDesktopBadgeKeywords => 'virtual desktops badge indicator';

  @override
  String get settingsDesktopIcons => 'Show desktop icons';

  @override
  String get settingsDesktopIconsKeywords => 'apps shortcuts';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Media controls';

  @override
  String get widgetClock => 'Clock';

  @override
  String get widgetCalendar => 'Calendar';

  @override
  String get widgetBattery => 'Battery';

  @override
  String get widgetNothingPlaying => 'Nothing playing';

  @override
  String get widgetRemove => 'Remove widget';

  @override
  String get settingsMediaWidget => 'Show media controls';

  @override
  String get settingsMediaWidgetKeywords => 'music song player playing';

  @override
  String get settingsDesktopIconSize => 'Desktop icon size';

  @override
  String get settingsDesktopIconSizeKeywords => 'bigger smaller';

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
  String get settingsEdgeSnapKeywords => 'tile tiling drag corners';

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
  String get settingsRemovePicture => 'Remove picture';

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
      'keymap hotkeys profile standard navigation preset';

  @override
  String get shortcutsCommandKeywords => 'keyboard keymap hotkey keybinding';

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
}
