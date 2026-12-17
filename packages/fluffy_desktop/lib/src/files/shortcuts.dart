import 'package:fluffy_window_manager/fluffy_window_manager.dart';

/// The Files commands a person can rebind in Settings. Selecting, copying,
/// pasting and deleting keep their usual keys.
abstract final class FileShortcuts {
  static const newTab = AppShortcut('files.newTab', 'New tab', [
    'ctrl+t',
    // Browsers keep Ctrl + T for themselves.
    'alt+t',
  ]);
  static const closeTab = AppShortcut('files.closeTab', 'Close tab', [
    'ctrl+w',
    'alt+w',
  ]);
  static const reopenTab = AppShortcut('files.reopenTab', 'Reopen closed tab', [
    'ctrl+shift+t',
  ]);
  static const nextTab = AppShortcut('files.nextTab', 'Next tab', [
    'ctrl+tab',
    'ctrl+pagedown',
  ]);
  static const previousTab = AppShortcut('files.previousTab', 'Previous tab', [
    'ctrl+shift+tab',
    'ctrl+pageup',
  ]);
  static const openInTab = AppShortcut(
    'files.openInTab',
    'Open folder in new tab',
    ['ctrl+enter'],
  );
  static const newFolder = AppShortcut('files.newFolder', 'New folder', [
    'ctrl+shift+n',
  ]);
  static const rename = AppShortcut('files.rename', 'Rename', ['f2']);
  static const refresh = AppShortcut('files.refresh', 'Refresh', ['f5']);
  static const preview = AppShortcut('files.preview', 'Preview', ['space']);
  static const filter = AppShortcut('files.filter', 'Filter this folder', [
    'ctrl+f',
  ]);
  static const location = AppShortcut('files.location', 'Type a location', [
    'ctrl+l',
  ]);
  static const hidden = AppShortcut('files.hidden', 'Show hidden files', [
    'ctrl+h',
  ]);
  static const back = AppShortcut('files.back', 'Back', ['alt+left']);
  static const forward = AppShortcut('files.forward', 'Forward', ['alt+right']);
  static const up = AppShortcut('files.up', 'Up one level', [
    'alt+up',
    'backspace',
  ]);

  static const all = AppShortcuts('Files', [
    newTab,
    closeTab,
    reopenTab,
    nextTab,
    previousTab,
    openInTab,
    newFolder,
    rename,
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
