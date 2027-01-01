import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A key by its place on the keyboard, so W, A, S and D stay under the same
/// fingers in any keyboard layout.
@immutable
class GameKey {
  const GameKey(this.usage, this.label);

  /// The key that [event] is about, or null for one that has no place on a
  /// real keyboard, as the phone's own keyboard sends, or that the controls
  /// and the system need.
  static GameKey? of(KeyEvent event) {
    final place = event.physicalKey;
    if (place.usbHidUsage >> 16 != _keyboardPage || _reserved.contains(place)) {
      return null;
    }
    return GameKey(place.usbHidUsage, _nameOf(event.logicalKey));
  }

  static GameKey? fromJson(Object? json) => switch (json) {
    {'usage': final int usage, 'label': final String label}
        when label.isNotEmpty =>
      GameKey(usage, String.fromCharCodes(label.runes.take(_longest))),
    _ => null,
  };

  /// The mouse's buttons, which press controls while the mouse turns the
  /// view.
  static const mouseLeft = GameKey(0x90001, 'Left');
  static const mouseRight = GameKey(0x90002, 'Right');
  static const mouseMiddle = GameKey(0x90003, 'Middle');

  bool get isMouse => usage >> 16 == _buttonPage;

  /// USB's page for buttons.
  static const _buttonPage = 9;

  /// USB's page for the places on a real keyboard.
  static const _keyboardPage = 7;
  static const _longest = 10;

  /// Turns the controls off and on.
  static const toggle = PhysicalKeyboardKey.f12;

  static final _reserved = {
    toggle,
    PhysicalKeyboardKey.escape,
    PhysicalKeyboardKey.metaLeft,
    PhysicalKeyboardKey.metaRight,
  };

  /// The USB HID usage, with its page.
  final int usage;

  /// What was printed on the key when it was chosen.
  final String label;

  Map<String, Object?> toJson() => {'usage': usage, 'label': label};

  static String _nameOf(LogicalKeyboardKey key) => switch (key) {
    LogicalKeyboardKey.space => 'Space',
    LogicalKeyboardKey.arrowUp => '↑',
    LogicalKeyboardKey.arrowDown => '↓',
    LogicalKeyboardKey.arrowLeft => '←',
    LogicalKeyboardKey.arrowRight => '→',
    LogicalKeyboardKey.shiftLeft || LogicalKeyboardKey.shiftRight => 'Shift',
    LogicalKeyboardKey.controlLeft || LogicalKeyboardKey.controlRight => 'Ctrl',
    LogicalKeyboardKey.altLeft || LogicalKeyboardKey.altRight => 'Alt',
    // A backquote alone is hard to see.
    LogicalKeyboardKey.backquote => '~',
    LogicalKeyboardKey.capsLock => 'Caps',
    LogicalKeyboardKey.backspace => 'Bksp',
    LogicalKeyboardKey.pageUp => 'PgUp',
    LogicalKeyboardKey.pageDown => 'PgDn',
    _ when key.keyLabel.startsWith('Numpad ') =>
      'Num ${key.keyLabel.substring(7)}',
    _ when key.keyLabel.isEmpty => '?',
    _ => String.fromCharCodes(key.keyLabel.runes.take(_longest)),
  };

  @override
  bool operator ==(Object other) => other is GameKey && other.usage == usage;

  @override
  int get hashCode => usage.hashCode;
}
