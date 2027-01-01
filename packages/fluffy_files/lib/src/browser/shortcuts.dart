import 'package:fluffy_window_manager/fluffy_window_manager.dart';

import '../l10n.dart';

/// The Files commands a person can rebind in Settings. Selecting, copying,
/// pasting and deleting keep their usual keys.
abstract final class FileShortcuts {
  static const newTab = AppShortcut('files.newTab', _newTab, [
    'ctrl+t',
    // Browsers keep Ctrl + T for themselves.
    'alt+t',
  ]);
  static const closeTab = AppShortcut('files.closeTab', _closeTab, [
    'ctrl+w',
    'alt+w',
  ]);
  static const reopenTab = AppShortcut('files.reopenTab', _reopenTab, [
    'ctrl+shift+t',
  ]);
  static const nextTab = AppShortcut('files.nextTab', _nextTab, [
    'ctrl+tab',
    'ctrl+pagedown',
  ]);
  static const previousTab = AppShortcut('files.previousTab', _previousTab, [
    'ctrl+shift+tab',
    'ctrl+pageup',
  ]);
  static const openInTab = AppShortcut('files.openInTab', _openInTab, [
    'ctrl+enter',
  ]);
  static const newFolder = AppShortcut('files.newFolder', _newFolder, [
    'ctrl+shift+n',
  ]);
  static const rename = AppShortcut('files.rename', _rename, ['f2']);
  static const properties = AppShortcut('files.properties', _properties, [
    'alt+enter',
  ]);
  static const refresh = AppShortcut('files.refresh', _refresh, ['f5']);
  static const preview = AppShortcut('files.preview', _preview, ['space']);
  static const filter = AppShortcut('files.filter', _filter, ['ctrl+f']);
  static const location = AppShortcut('files.location', _location, ['ctrl+l']);
  static const hidden = AppShortcut('files.hidden', _hidden, ['ctrl+h']);
  static const back = AppShortcut('files.back', _back, ['alt+left']);
  static const forward = AppShortcut('files.forward', _forward, ['alt+right']);
  static const up = AppShortcut('files.up', _up, ['alt+up', 'backspace']);

  static const all = AppShortcuts('files', _files, [
    newTab,
    closeTab,
    reopenTab,
    nextTab,
    previousTab,
    openInTab,
    newFolder,
    rename,
    properties,
    refresh,
    preview,
    filter,
    location,
    hidden,
    back,
    forward,
    up,
  ]);
}

// Names looked up each time they show, so they follow the language.
String _files() => filesL10n().filesTitle;
String _newTab() => filesL10n().filesNewTab;
String _closeTab() => filesL10n().filesCloseTab;
String _reopenTab() => filesL10n().filesReopenTab;
String _nextTab() => filesL10n().filesNextTab;
String _previousTab() => filesL10n().filesPreviousTab;
String _openInTab() => filesL10n().filesOpenFolderInNewTab;
String _newFolder() => filesL10n().filesNewFolder;
String _rename() => filesL10n().filesRename;
String _properties() => filesL10n().filesProperties;
String _refresh() => filesL10n().filesRefresh;
String _preview() => filesL10n().filesPreview;
String _filter() => filesL10n().filesFilterFolder;
String _location() => filesL10n().filesTypeLocation;
String _hidden() => filesL10n().filesShowHidden;
String _back() => filesL10n().filesBack;
String _forward() => filesL10n().filesForward;
String _up() => filesL10n().filesUpOneLevel;
