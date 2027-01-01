import 'dart:async';

import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../l10n.dart';
import 'shortcuts.dart';
import 'file_browser.dart';
import 'file_commands.dart';

/// The keyboard: the commands a person can rebind, then the fixed keys for
/// selecting, moving around and the clipboard.
extension FileKeys on FileBrowserState {
  /// Whether a text field has the keys. Its focus node sits inside the
  /// EditableText, so look up from it.
  bool get _typing {
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused == null) return false;
    return focused.widget is EditableText ||
        focused.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  /// Without a desktop around it, Files keeps its usual keys.
  static final _usualKeys = DesktopKeymap()..register(FileShortcuts.all);

  DesktopKeymap get _keys => KeymapScope.maybeOf(context) ?? _usualKeys;

  /// [command]'s shortcut, as menus show it, or null when it has none.
  String? shortcutOf(AppShortcut command) =>
      _keys.appLabel(command, compact: true);

  /// [label] with [command]'s shortcut after it, for a tooltip.
  String withShortcut(String label, AppShortcut command) =>
      switch (shortcutOf(command)) {
        final key? => filesL10n().withKeys(label, key),
        null => label,
      };

  /// Runs a command a person can rebind. False when it doesn't apply here.
  bool _runShortcut(AppShortcut command) {
    final tab = this.tab;
    if (tab == null) return false;
    switch (command) {
      case FileShortcuts.newTab:
        openTab(tab.place);
      case FileShortcuts.closeTab:
        closeTab(tab);
      case FileShortcuts.reopenTab:
        reopenTab();
      case FileShortcuts.nextTab:
        cycleTab(1);
      case FileShortcuts.previousTab:
        cycleTab(-1);
      case FileShortcuts.openInTab:
        for (final item in tab.selected.where((i) => i.entry.folder)) {
          openInTab(item);
        }
      case FileShortcuts.newFolder:
        unawaited(newFolder());
      case FileShortcuts.rename:
        renameSelected();
      case FileShortcuts.properties:
        if (tab.place.trash) return false;
        showPropertiesOf(tab);
      case FileShortcuts.refresh:
        unawaited(tab.refresh());
      case FileShortcuts.preview:
        update(() => previewing = !previewing);
      case FileShortcuts.filter:
        if (tab.place.trash) return false;
        openFilter();
      case FileShortcuts.location:
        editPath();
      case FileShortcuts.hidden:
        applySettings(
          tab.settings.copyWith(showHidden: !tab.settings.showHidden),
        );
      case FileShortcuts.back:
        tab.back();
      case FileShortcuts.forward:
        tab.forward();
      case FileShortcuts.up:
        tab.up();
      default:
        return false;
    }
    return true;
  }

  KeyEventResult onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final tab = this.tab;
    if (tab == null) return KeyEventResult.ignored;
    final keys = HardwareKeyboard.instance;
    final ctrl = keys.isControlPressed || keys.isMetaPressed;
    final shift = keys.isShiftPressed;
    final alt = keys.isAltPressed;
    final key = event.logicalKey;

    bool handled(VoidCallback action) {
      action();
      return true;
    }

    if (_typing) {
      if (key == LogicalKeyboardKey.escape && filtering) {
        toggleFilter();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    // The commands a person can rebind come first.
    final command = _keys.appCommand(FileShortcuts.all, KeyChords.of(event));
    if (command != null && _runShortcut(command)) {
      return KeyEventResult.handled;
    }

    final done = switch (key) {
      LogicalKeyboardKey.digit9 when ctrl => handled(
        () => selectTab(tabs.length - 1),
      ),
      final digit when ctrl && _digit(digit) != null => handled(
        () => selectTab(_digit(digit)! - 1),
      ),
      LogicalKeyboardKey.keyA when ctrl => handled(tab.selectAll),
      LogicalKeyboardKey.keyC when ctrl => handled(copySelection),
      LogicalKeyboardKey.keyX when ctrl => handled(
        () => copySelection(cut: true),
      ),
      LogicalKeyboardKey.keyV when ctrl => handled(paste),
      LogicalKeyboardKey.keyZ when ctrl => handled(() => unawaited(undo())),
      LogicalKeyboardKey.delete when shift => handled(
        () => unawaited(deleteForever()),
      ),
      LogicalKeyboardKey.delete => handled(
        () => unawaited(tab.place.trash ? deleteForever() : trashSelection()),
      ),
      LogicalKeyboardKey.enter => handled(() {
        final items = tab.selected;
        if (items.length == 1) unawaited(openItem(items.single));
      }),
      LogicalKeyboardKey.escape => handled(() {
        if (previewing) {
          update(() => previewing = false);
        } else {
          tab.clearSelection();
        }
      }),
      LogicalKeyboardKey.space when ctrl => handled(tab.toggleFocused),
      LogicalKeyboardKey.arrowDown => handled(
        () => tab.moveFocus(columns, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowUp => handled(
        () => tab.moveFocus(-columns, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowRight when columns > 1 => handled(
        () => tab.moveFocus(1, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.arrowLeft when columns > 1 => handled(
        () => tab.moveFocus(-1, extend: shift, focusOnly: ctrl),
      ),
      LogicalKeyboardKey.home => handled(
        () => tab.focusEdge(end: false, extend: shift),
      ),
      LogicalKeyboardKey.end => handled(
        () => tab.focusEdge(end: true, extend: shift),
      ),
      _ => false,
    };
    if (done) return KeyEventResult.handled;

    final character = event.character;
    if (!ctrl && !alt && character != null && character.trim().isNotEmpty) {
      tab.type(character);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  static int? _digit(LogicalKeyboardKey key) {
    const digits = [
      LogicalKeyboardKey.digit1,
      LogicalKeyboardKey.digit2,
      LogicalKeyboardKey.digit3,
      LogicalKeyboardKey.digit4,
      LogicalKeyboardKey.digit5,
      LogicalKeyboardKey.digit6,
      LogicalKeyboardKey.digit7,
      LogicalKeyboardKey.digit8,
    ];
    final index = digits.indexOf(key);
    return index < 0 ? null : index + 1;
  }
}
