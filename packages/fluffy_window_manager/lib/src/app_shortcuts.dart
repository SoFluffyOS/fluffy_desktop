import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'keymap.dart';

/// A command an app offers on the keyboard, which a person can rebind in
/// Settings. Chords are written like `ctrl+shift+t`, `alt+left` or `f2`.
@immutable
class AppShortcut {
  const AppShortcut(this.id, this._label, this.defaults);

  /// Unique across all apps, such as `files.newTab`. Saved bindings use it.
  final String id;

  /// Looks up the command's name each time it shows, so it follows the
  /// app's language. A static function, so the shortcut can be const.
  final String Function() _label;

  /// The command's name in the language on screen, such as New tab.
  String get label => _label();

  /// The chords that run it out of the box, the first one shown. Empty
  /// leaves it unassigned.
  final List<String> defaults;
}

/// The rebindable commands of one app, listed under [title] in Settings.
@immutable
class AppShortcuts {
  const AppShortcuts(this.id, this._title, this.commands);

  /// Unique across apps, such as `files`. Registering tells apps apart by
  /// it.
  final String id;

  /// Looks up the app's name each time it shows, so it follows the app's
  /// language.
  final String Function() _title;

  /// The app's name in the language on screen, such as Files.
  String get title => _title();
  final List<AppShortcut> commands;
}

/// Chords for app shortcuts: any key with Ctrl, Alt and Shift, or a key that
/// doesn't type, such as F2.
abstract final class KeyChords {
  static const _modifiers = ['ctrl', 'alt', 'shift'];

  static const _names = <String, String>{
    'ctrl': 'Ctrl',
    'alt': 'Alt',
    'shift': 'Shift',
    'space': 'Space',
    'left': 'Left',
    'right': 'Right',
    'up': 'Up',
    'down': 'Down',
    'pageup': 'Page Up',
    'pagedown': 'Page Down',
    'home': 'Home',
    'end': 'End',
    'enter': 'Enter',
    'tab': 'Tab',
    'delete': 'Delete',
    'backspace': 'Backspace',
    'escape': 'Esc',
    'insert': 'Insert',
  };

  /// Keys that move through a list or edit text on their own.
  static const _plain = {
    'left',
    'right',
    'up',
    'down',
    'pageup',
    'pagedown',
    'home',
    'end',
    'enter',
    'tab',
    'delete',
    'escape',
  };

  /// [text] with its modifiers in one order, so equal chords compare equal.
  static String normalize(String text) {
    // A chord as a Mac shows it, such as ⌃⌥N, reads as one typed out.
    var typed = text;
    for (final MapEntry(:key, :value) in _macNames.entries) {
      final modifier = _modifiers.contains(key) || key == 'meta';
      typed = typed.replaceAll(value, modifier ? '$key+' : key);
    }
    typed = typed.replaceAll('⌘', 'ctrl+');
    final parts = typed.toLowerCase().replaceAll(' ', '').split('+');
    if (parts.length > 1 && parts.last.isEmpty) {
      // `ctrl++` names the plus key.
      parts
        ..removeLast()
        ..last = '+';
    }
    final key = parts.removeLast();
    final mods = {for (final part in parts) part == 'meta' ? 'ctrl' : part};
    return [
      for (final modifier in _modifiers)
        if (mods.contains(modifier)) modifier,
      key,
    ].join('+');
  }

  /// The chord a key press makes, or null for a modifier on its own. The
  /// Mac's Command counts as Ctrl.
  static String? of(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return null;
    final key = event.logicalKey;
    final name = switch (key) {
      LogicalKeyboardKey.controlLeft ||
      LogicalKeyboardKey.controlRight ||
      LogicalKeyboardKey.metaLeft ||
      LogicalKeyboardKey.metaRight ||
      LogicalKeyboardKey.altLeft ||
      LogicalKeyboardKey.altRight ||
      LogicalKeyboardKey.shiftLeft ||
      LogicalKeyboardKey.shiftRight ||
      LogicalKeyboardKey.capsLock => null,
      LogicalKeyboardKey.arrowLeft => 'left',
      LogicalKeyboardKey.arrowRight => 'right',
      LogicalKeyboardKey.arrowUp => 'up',
      LogicalKeyboardKey.arrowDown => 'down',
      LogicalKeyboardKey.pageUp => 'pageup',
      LogicalKeyboardKey.pageDown => 'pagedown',
      LogicalKeyboardKey.home => 'home',
      LogicalKeyboardKey.end => 'end',
      LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter => 'enter',
      LogicalKeyboardKey.tab => 'tab',
      LogicalKeyboardKey.space => 'space',
      LogicalKeyboardKey.delete => 'delete',
      LogicalKeyboardKey.backspace => 'backspace',
      LogicalKeyboardKey.escape => 'escape',
      LogicalKeyboardKey.insert => 'insert',
      // With Shift, a Mac and Linux name the bracket keys by their braces.
      LogicalKeyboardKey.braceLeft => '[',
      LogicalKeyboardKey.braceRight => ']',
      _ => key.keyLabel.toLowerCase(),
    };
    if (name == null || name.isEmpty) return null;
    final keyboard = HardwareKeyboard.instance;
    return [
      if (keyboard.isControlPressed || keyboard.isMetaPressed) 'ctrl',
      if (keyboard.isAltPressed) 'alt',
      if (keyboard.isShiftPressed) 'shift',
      name,
    ].join('+');
  }

  /// [chord] as a key a menu can show and answer, such as a Mac's menu
  /// bar's; null for a key it can't name.
  static SingleActivator? activator(String chord) {
    final parts = normalize(chord).split('+');
    final name = parts.last;
    final key = _keys[name] ?? _printable(name);
    if (key == null) return null;
    return SingleActivator(
      key,
      control: parts.contains('ctrl'),
      alt: parts.contains('alt'),
      shift: parts.contains('shift'),
    );
  }

  static const _keys = <String, LogicalKeyboardKey>{
    'space': LogicalKeyboardKey.space,
    'left': LogicalKeyboardKey.arrowLeft,
    'right': LogicalKeyboardKey.arrowRight,
    'up': LogicalKeyboardKey.arrowUp,
    'down': LogicalKeyboardKey.arrowDown,
    'pageup': LogicalKeyboardKey.pageUp,
    'pagedown': LogicalKeyboardKey.pageDown,
    'home': LogicalKeyboardKey.home,
    'end': LogicalKeyboardKey.end,
    'enter': LogicalKeyboardKey.enter,
    'tab': LogicalKeyboardKey.tab,
    'delete': LogicalKeyboardKey.delete,
    'backspace': LogicalKeyboardKey.backspace,
    'escape': LogicalKeyboardKey.escape,
    'insert': LogicalKeyboardKey.insert,
    'f1': LogicalKeyboardKey.f1,
    'f2': LogicalKeyboardKey.f2,
    'f3': LogicalKeyboardKey.f3,
    'f4': LogicalKeyboardKey.f4,
    'f5': LogicalKeyboardKey.f5,
    'f6': LogicalKeyboardKey.f6,
    'f7': LogicalKeyboardKey.f7,
    'f8': LogicalKeyboardKey.f8,
    'f9': LogicalKeyboardKey.f9,
    'f10': LogicalKeyboardKey.f10,
    'f11': LogicalKeyboardKey.f11,
    'f12': LogicalKeyboardKey.f12,
  };

  /// A letter, digit or sign: its logical key is its character.
  static LogicalKeyboardKey? _printable(String name) {
    if (name.length != 1) return null;
    final code = name.codeUnitAt(0);
    if (code < 0x21 || code > 0x7e) return null;
    return LogicalKeyboardKey(code);
  }

  /// How a person reads [chord], such as `Ctrl + Shift + T`.
  ///
  /// On a Mac, modifiers are the symbols on its keys, run together as its
  /// menus show them: ⌃⌥N, ⌥Space.
  static String describe(String chord, {bool compact = false}) {
    final parts = normalize(chord).split('+');
    if (mac) {
      return parts
          .map((part) => _macNames[part] ?? _names[part] ?? part.toUpperCase())
          .join();
    }
    return parts
        .map((part) => _names[part] ?? part.toUpperCase())
        .join(compact ? '+' : ' + ');
  }

  static const _macNames = <String, String>{
    'ctrl': '⌃',
    'alt': '⌥',
    'shift': '⇧',
    'left': '←',
    'right': '→',
    'up': '↑',
    'down': '↓',
    'enter': '↩',
    'tab': '⇥',
    'delete': '⌦',
    'backspace': '⌫',
  };

  /// Whether this runs on a Mac, where Option types characters and the
  /// system keeps other keys than on Windows and Linux.
  static bool get mac => defaultTargetPlatform == TargetPlatform.macOS;

  /// Whether [chord] is kept from app commands: typing, moving through a
  /// list, editing text and the system's own keys stay theirs.
  static bool reserved(String chord) {
    final parts = normalize(chord).split('+');
    final key = parts.removeLast();
    final ctrl = parts.contains('ctrl');
    final alt = parts.contains('alt');
    if (mac) return _reservedOnMac(key, ctrl: ctrl, alt: alt);
    final shift = parts.contains('shift');
    final types = key.length == 1;
    final function = RegExp(r'^f([1-9]|1[0-9]|2[0-4])$').hasMatch(key);
    if (!ctrl && !alt) {
      // Shift alone types capitals, and the plain keys move and edit.
      if (types || _plain.contains(key)) return true;
      return !(function ||
          key == 'space' ||
          key == 'backspace' ||
          key == 'insert');
    }
    // Text editing.
    if (ctrl && !alt && !shift && 'acvxyz'.contains(key) && types) return true;
    // AltGr types with Ctrl + Alt on many keyboards.
    if (ctrl && alt && types) return true;
    // The system's own.
    return switch (key) {
      'tab' when alt => true,
      'f4' when alt => true,
      'space' when alt && !ctrl => true,
      'delete' when ctrl && alt => true,
      'escape' => true,
      _ => false,
    };
  }

  /// On a Mac, Option with a key types a character (Option + N starts an
  /// ñ), and Control with Option types nothing, so Control + Option + a
  /// letter is free. Option + Space and Option + Tab are free too: the
  /// Mac's own are Command + Space and Command + Tab, which never reach
  /// the desktop.
  static bool _reservedOnMac(
    String key, {
    required bool ctrl,
    required bool alt,
  }) {
    final types = key.length == 1;
    final function = RegExp(r'^f([1-9]|1[0-9]|2[0-4])$').hasMatch(key);
    if (!ctrl && !alt) {
      if (types || _plain.contains(key)) return true;
      return !(function ||
          key == 'space' ||
          key == 'backspace' ||
          key == 'insert');
    }
    if (alt && !ctrl && types) return true;
    if (ctrl && !alt && 'acvxyz'.contains(key) && types) return true;
    return key == 'escape';
  }

  /// Chords to choose from without a keyboard, for touch screens.
  static final List<String> choices = List.unmodifiable([
    for (final key in 'abcdefghijklmnopqrstuvwxyz0123456789'.split(''))
      if (!reserved('ctrl+$key')) 'ctrl+$key',
    for (final key in 'abcdefghijklmnopqrstuvwxyz'.split('')) 'ctrl+shift+$key',
    for (final key in 'abcdefghijklmnopqrstuvwxyz'.split(''))
      if (!reserved('alt+$key')) 'alt+$key',
    for (final key in const ['left', 'right', 'up', 'down']) 'alt+$key',
    for (var n = 1; n <= 12; n++) 'f$n',
    'space',
    'backspace',
  ]);
}

/// Hands a desktop's keymap to the apps in it, so their commands follow the
/// person's shortcuts.
class KeymapScope extends InheritedNotifier<DesktopKeymap> {
  const KeymapScope({
    super.key,
    required DesktopKeymap keymap,
    required super.child,
  }) : super(notifier: keymap);

  static DesktopKeymap? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<KeymapScope>()?.notifier;
}
