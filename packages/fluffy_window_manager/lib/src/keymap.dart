import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Standard keeps the desktop usable without a full-sized keyboard.
/// Navigation adds the arrow cluster and the numeric layout grid.
enum ShortcutProfile {
  standard('Standard'),
  navigation('Navigation');

  const ShortcutProfile(this.label);
  final String label;
}

enum DesktopCommand {
  launcher('Show launcher', 'L', 'ctrl+shift+space'),
  notifications('Show notifications', 'O', 'O'),
  cycle('Next window', 'Y', 'ctrl+alt+pagedown'),
  previous('Previous window', 'E', 'ctrl+alt+pageup'),
  close('Close window', 'K', 'K'),
  minimize('Minimize window', '2', 'ctrl+alt+down'),
  maximize('Toggle maximize', '8', 'ctrl+alt+up'),
  restore('Restore window', '5', '5'),
  left('Snap left', 'H', 'ctrl+alt+left'),
  right('Snap right', 'M', 'ctrl+alt+right'),
  topLeft('Snap top left', '7', '7'),
  topRight('Snap top right', '9', '9'),
  bottomLeft('Snap bottom left', '1', '1'),
  bottomRight('Snap bottom right', '3', '3'),
  settings('Open settings', 'ctrl+,', 'ctrl+,');

  const DesktopCommand(this.label, this.letter, this._navigation);
  final String label, letter, _navigation;

  String defaultBinding(ShortcutProfile profile) => DesktopKeymap.normalize(
    profile == ShortcutProfile.standard ? letter : _navigation,
  );

  bool get isSnap => switch (this) {
    left || right || topLeft || topRight || bottomLeft || bottomRight => true,
    _ => false,
  };
}

/// A per-desktop keymap. Bindings use stable names such as ctrl+alt+left.
/// The compact one-letter API remains shorthand for Ctrl + Shift + a letter.
class DesktopKeymap extends ChangeNotifier {
  static const _keyLabels = <String, String>{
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
  };
  static const _letters = 'abcdefghijklmnopqrstuvwxyz0123456789';
  static const _reservedLetters = 'ntwqrijpuzxcv';
  static final _simple = RegExp(r'^[a-z0-9]$');
  static final List<String> choices = List.unmodifiable([
    for (final key in _letters.split(''))
      if (!_reservedLetters.contains(key)) 'ctrl+shift+$key',
    'ctrl+shift+space',
    for (final key in const [
      'left',
      'right',
      'up',
      'down',
      'pageup',
      'pagedown',
    ])
      'ctrl+alt+$key',
    'ctrl+,',
  ]);

  static String normalize(String text) {
    final key = text.toLowerCase().replaceAll(' ', '');
    return _simple.hasMatch(key) ? 'ctrl+shift+$key' : key;
  }

  /// Don't let ordinary typing, common editing commands, OS switching keys,
  /// Meta chords or Ctrl+Alt printable input (AltGr) become shell actions.
  static bool reserved(String input) => !choices.contains(normalize(input));

  static String describe(String input) =>
      normalize(input)
          .split('+')
          .map((part) => _keyLabels[part] ?? part.toUpperCase())
          .join(' + ');

  /// Captures an attempted Ctrl chord including blocked keys, so recorders can
  /// explain rejection. Routing still requires a successful [lookup].
  static String? chord(KeyEvent event) {
    if (event is! KeyDownEvent) return null;
    final keyboard = HardwareKeyboard.instance;
    if (!keyboard.isControlPressed || keyboard.isMetaPressed) return null;
    final key = event.logicalKey;
    final name = switch (key) {
      LogicalKeyboardKey.controlLeft ||
      LogicalKeyboardKey.controlRight ||
      LogicalKeyboardKey.metaLeft ||
      LogicalKeyboardKey.metaRight ||
      LogicalKeyboardKey.altLeft ||
      LogicalKeyboardKey.altRight ||
      LogicalKeyboardKey.shiftLeft ||
      LogicalKeyboardKey.shiftRight => null,
      LogicalKeyboardKey.arrowLeft => 'left',
      LogicalKeyboardKey.arrowRight => 'right',
      LogicalKeyboardKey.arrowUp => 'up',
      LogicalKeyboardKey.arrowDown => 'down',
      LogicalKeyboardKey.pageUp => 'pageup',
      LogicalKeyboardKey.pageDown => 'pagedown',
      LogicalKeyboardKey.space => 'space',
      LogicalKeyboardKey.comma => ',',
      _ => key.keyLabel.toLowerCase(),
    };
    if (name == null || name.isEmpty) return null;
    return [
      'ctrl',
      if (keyboard.isAltPressed) 'alt',
      if (keyboard.isShiftPressed) 'shift',
      name,
    ].join('+');
  }

  final _overrides = <ShortcutProfile, Map<DesktopCommand, String?>>{
    for (final profile in ShortcutProfile.values)
      profile: <DesktopCommand, String?>{},
  };
  ShortcutProfile _profile = ShortcutProfile.standard;
  ShortcutProfile get profile => _profile;
  set profile(ShortcutProfile value) {
    if (value == _profile) return;
    _profile = value;
    notifyListeners();
  }

  Map<DesktopCommand, String?> get _custom => _overrides[_profile]!;
  bool get customized => _custom.isNotEmpty;
  bool isCustom(DesktopCommand command) => _custom.containsKey(command);
  String? binding(DesktopCommand command) =>
      isCustom(command) ? _custom[command] : command.defaultBinding(profile);
  String letter(DesktopCommand command) =>
      binding(command)?.split('+').last.toUpperCase() ?? '';
  String label(DesktopCommand command) {
    final key = binding(command);
    return key == null ? 'Unassigned' : describe(key);
  }

  DesktopCommand? lookup(String? input) {
    if (input == null) return null;
    final key = normalize(input);
    return DesktopCommand.values
        .where((command) => binding(command) == key)
        .firstOrNull;
  }

  /// Conflict checking and updates are atomic. A rejected edit leaves the
  /// previous shortcut live. A null override explicitly disables an action.
  bool assign(DesktopCommand command, String input) {
    final key = normalize(input);
    if (reserved(key)) return false;
    final used = lookup(key);
    if (used != null && used != command) return false;
    if (key == binding(command)) return true;
    if (key == command.defaultBinding(profile)) {
      _custom.remove(command);
    } else {
      _custom[command] = key;
    }
    notifyListeners();
    return true;
  }

  void unbind(DesktopCommand command) {
    if (binding(command) == null) return;
    _custom[command] = null;
    notifyListeners();
  }

  bool resetCommand(DesktopCommand command) =>
      assign(command, command.defaultBinding(profile));

  /// Reset only the selected profile. Switching profiles preserves each set of edits.
  void reset() {
    if (!customized) return;
    _custom.clear();
    notifyListeners();
  }

  Map<String, Object> toJson() => {
    'version': 1,
    'profile': profile.name,
    'overrides': {
      for (final entry in _overrides.entries)
        if (entry.value.isNotEmpty)
          entry.key.name: {
            for (final item in entry.value.entries) item.key.name: item.value,
          },
    },
  };

  /// Merge validated overrides with versioned defaults. Never import duplicate
  /// assignments. Validate each complete profile so swaps can round-trip.
  void restore(Object? raw) {
    if (raw case {
      'version': 1,
      'profile': String selected,
      'overrides': Map values,
    }) {
      final next = ShortcutProfile.values
          .where((p) => p.name == selected)
          .firstOrNull;
      if (next == null) return;
      for (final profile in ShortcutProfile.values) {
        final overrides = <DesktopCommand, String?>{};
        final saved = values[profile.name];
        if (saved is Map) {
          for (final command in DesktopCommand.values) {
            if (!saved.containsKey(command.name)) continue;
            final input = saved[command.name];
            if (input == null) {
              overrides[command] = null;
            } else if (input is String && !reserved(input)) {
              overrides[command] = normalize(input);
            }
          }
        }
        // Saved overrides must not collide with each other. A default added
        // in a later version yields to a saved override and starts unbound.
        final keys = <String>{};
        for (final MapEntry(value: binding) in overrides.entries) {
          if (binding != null && !keys.add(binding)) {
            overrides.clear();
            keys.clear();
            break;
          }
        }
        for (final command in DesktopCommand.values) {
          if (overrides.containsKey(command)) continue;
          if (!keys.add(command.defaultBinding(profile))) {
            overrides[command] = null;
          }
        }
        _overrides[profile] = overrides;
      }
      _profile = next;
      notifyListeners();
    }
  }
}
