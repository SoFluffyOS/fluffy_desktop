import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'app_shortcuts.dart';

/// Standard keeps the desktop usable without a full-sized keyboard.
/// Navigation adds the arrow cluster and the numeric layout grid. The UI
/// names them in the person's language.
enum ShortcutProfile { standard, navigation }

/// The commands a desktop shortcut can run. The UI names them in the
/// person's language.
enum DesktopCommand {
  launcher('L', 'ctrl+shift+space'),
  notifications('O', 'O'),

  /// The texts copied last. Ctrl + Shift + V pastes in terminals, and
  /// Ctrl + Alt with a letter types on keyboards that have AltGr.
  clipboard('ctrl+alt+space', 'ctrl+alt+space'),

  /// A picture of the desktop, with the key Chrome OS has for it. Programs
  /// save under another name with Ctrl + Shift + S.
  screenshot('ctrl+shift+f5', 'ctrl+shift+f5'),
  cycle('Y', 'ctrl+alt+pagedown'),
  previous('E', 'ctrl+alt+pageup'),
  close('K', 'K'),
  minimize('2', 'ctrl+alt+down'),
  maximize('8', 'ctrl+alt+up'),
  restore('5', '5'),
  left('H', 'ctrl+alt+left'),
  right('M', 'ctrl+alt+right'),
  topLeft('7', '7'),
  topRight('9', '9'),
  bottomLeft('1', '1'),
  bottomRight('3', '3'),
  leftThird('4', '4'),
  middleThird('0', '0'),
  rightThird('6', '6'),
  settings('ctrl+,', 'ctrl+,'),
  // Ctrl + Shift + [ and ], as Chrome OS goes between its desks.
  previousDesktop('ctrl+shift+[', 'ctrl+shift+['),
  nextDesktop('ctrl+shift+]', 'ctrl+shift+]'),
  moveToPreviousDesktop('ctrl+alt+shift+pageup', 'ctrl+alt+shift+pageup'),
  moveToNextDesktop('ctrl+alt+shift+pagedown', 'ctrl+alt+shift+pagedown'),

  /// Task view: every window of this desktop, and the desktops.
  overview('D', 'ctrl+alt+shift+up'),

  /// Straight to a desktop by its number, as tiling window managers do
  /// with their modifier and a digit.
  desktop1('alt+1', 'alt+1'),
  desktop2('alt+2', 'alt+2'),
  desktop3('alt+3', 'alt+3'),
  desktop4('alt+4', 'alt+4'),
  desktop5('alt+5', 'alt+5'),
  desktop6('alt+6', 'alt+6'),
  desktop7('alt+7', 'alt+7'),
  desktop8('alt+8', 'alt+8'),
  desktop9('alt+9', 'alt+9');

  const DesktopCommand(this.letter, this._navigation);
  final String letter, _navigation;

  String defaultBinding(ShortcutProfile profile) => DesktopKeymap.normalize(
    _onMac ?? (profile == ShortcutProfile.standard ? letter : _navigation),
  );

  /// The desktop this goes straight to, counted from 0, or null for any
  /// other command.
  int? get desktopIndex => switch (this) {
    desktop1 => 0,
    desktop2 => 1,
    desktop3 => 2,
    desktop4 => 3,
    desktop5 => 4,
    desktop6 => 5,
    desktop7 => 6,
    desktop8 => 7,
    desktop9 => 8,
    _ => null,
  };

  /// On a Mac the launcher and the switcher take Option, as Spotlight-like
  /// launchers and switchers there do, in both profiles. Option + N types
  /// the start of ñ, so notifications take Control + Option + N, and a
  /// desktop's number Control + Option + its digit.
  String? get _onMac {
    if (defaultTargetPlatform != TargetPlatform.macOS) return null;
    if (desktopIndex case final index?) return 'ctrl+alt+${index + 1}';
    return switch (this) {
      launcher => 'alt+space',
      cycle => 'alt+tab',
      previous => 'alt+shift+tab',
      notifications => 'ctrl+alt+n',
      _ => null,
    };
  }

  bool get isSnap => switch (this) {
    left ||
    right ||
    topLeft ||
    topRight ||
    bottomLeft ||
    bottomRight ||
    leftThird ||
    middleThird ||
    rightThird => true,
    _ => false,
  };
}

/// A per-desktop keymap. Bindings use stable names such as ctrl+alt+left.
/// The compact one-letter API remains shorthand for Ctrl + Shift + a letter.
class DesktopKeymap extends ChangeNotifier {
  static const _letters = 'abcdefghijklmnopqrstuvwxyz0123456789';
  static const _reservedLetters = 'ntwqrijpuzxcv';
  static final _simple = RegExp(r'^[a-z0-9]$');
  static final List<String> choices = List.unmodifiable([
    for (final key in _letters.split(''))
      if (!_reservedLetters.contains(key)) 'ctrl+shift+$key',
    'ctrl+shift+space',
    'ctrl+alt+space',
    for (final key in const [
      'left',
      'right',
      'up',
      'down',
      'pageup',
      'pagedown',
    ]) ...['ctrl+alt+$key', 'ctrl+alt+shift+$key'],
    'ctrl+,',
    // Function keys type nothing, so they work alone too.
    for (var n = 1; n <= 12; n++) ...[
      'f$n',
      'shift+f$n',
      'ctrl+f$n',
      'ctrl+shift+f$n',
      if (n != 4) 'alt+f$n',
    ],
  ]);

  /// [text] with its modifiers in one order. One letter or digit alone is
  /// shorthand for Ctrl + Shift and it.
  static String normalize(String text) {
    final key = text.toLowerCase().replaceAll(' ', '');
    return _simple.hasMatch(key) ? 'ctrl+shift+$key' : KeyChords.normalize(key);
  }

  /// Keys text fields use to move and select with Ctrl and Shift.
  static const _editing = {
    'left',
    'right',
    'up',
    'down',
    'home',
    'end',
    'backspace',
    'delete',
    'insert',
    'enter',
    'tab',
  };

  /// Whether [input] is kept from desktop commands. On top of what
  /// [KeyChords.reserved] keeps for typing, editing and the system:
  /// Ctrl with a letter or digit belongs to apps and browsers, as do the
  /// Ctrl + Shift letters browsers claim; Ctrl and Shift with the keys that
  /// move through text select it; and a key alone runs a desktop command
  /// only when it is a function key.
  static bool reserved(String input) {
    final chord = normalize(input);
    if (KeyChords.reserved(chord)) return true;
    final parts = chord.split('+');
    final key = parts.removeLast();
    final ctrl = parts.contains('ctrl');
    final alt = parts.contains('alt');
    final shift = parts.contains('shift');
    if (_function.hasMatch(key)) return false;
    if (!ctrl && !alt) return true;
    if (ctrl && !alt && _simple.hasMatch(key)) {
      return !shift || _reservedLetters.contains(key);
    }
    if (!alt && _editing.contains(key)) return true;
    if (ctrl && !alt && !shift && key == 'space') return true;
    return false;
  }

  static String describe(String input) => KeyChords.describe(normalize(input));

  static final _function = RegExp(r'^f([1-9]|1[0-9]|2[0-4])$');

  /// Captures an attempted chord, including blocked ones, so recorders can
  /// explain rejection: anything with Ctrl or Alt, and function keys.
  /// Routing still requires a successful [lookup].
  static String? chord(KeyEvent event) {
    if (event is! KeyDownEvent) return null;
    if (HardwareKeyboard.instance.isMetaPressed) return null;
    final chord = KeyChords.of(event);
    if (chord == null) return null;
    final parts = chord.split('+');
    final key = parts.last;
    // Typing never reaches the desktop.
    if (!parts.contains('ctrl') &&
        !parts.contains('alt') &&
        !_function.hasMatch(key)) {
      return null;
    }
    return chord;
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

  /// [command]'s shortcut as a person reads it, such as `Ctrl + Shift + L`,
  /// or null when it has none.
  String? label(DesktopCommand command) {
    final key = binding(command);
    return key == null ? null : describe(key);
  }

  DesktopCommand? lookup(String? input) {
    if (input == null) return null;
    final key = normalize(input);
    return DesktopCommand.values
        .where((command) => binding(command) == key)
        .firstOrNull;
  }

  /// What else [chord] runs, leaving out [except]: a desktop command, or
  /// an app's command such as Files' New tab.
  ShortcutOwner? owner(String chord, {Object? except}) {
    final desktop = lookup(chord);
    if (desktop != null && desktop != except) return DesktopOwner(desktop);
    final key = KeyChords.normalize(chord);
    for (final app in _apps) {
      final command = appCommand(app, key);
      if (command != null && command != except) {
        return AppOwner(app, command);
      }
    }
    return null;
  }

  /// Why [chord] can't run [command], or null when it can.
  ShortcutProblem? problem(DesktopCommand command, String chord) {
    final key = normalize(chord);
    if (reserved(key)) return const ReservedChord();
    if (owner(key, except: command) case final other?) {
      return TakenChord(other);
    }
    return null;
  }

  /// Conflict checking and updates are atomic. A rejected edit leaves the
  /// previous shortcut live. A null override explicitly disables an action.
  bool assign(DesktopCommand command, String input) {
    final key = normalize(input);
    if (problem(command, key) != null) return false;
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

  final _apps = <AppShortcuts>[];

  /// A person's own chords for app commands; an empty list unassigns one.
  final _appOverrides = <String, List<String>>{};

  /// The apps whose commands follow this keymap, in Settings' order.
  List<AppShortcuts> get apps => List.unmodifiable(_apps);

  /// Lets [app]'s commands follow this keymap and show in Settings. An app
  /// registered already stays as it is.
  void register(AppShortcuts app) {
    if (_apps.any((a) => a.id == app.id)) return;
    _apps.add(app);
    notifyListeners();
  }

  /// The chords that run [command], first the one to show.
  List<String> appBindings(AppShortcut command) {
    if (_appOverrides[command.id] case final chords?) return [...chords];
    return _defaultsOf(command);
  }

  static List<String> _defaultsOf(AppShortcut command) => [
    for (final chord in command.defaults) KeyChords.normalize(chord),
  ];

  /// Makes [chords] what runs [command], forgetting the override when they
  /// are its own.
  void _setApp(AppShortcut command, List<String> chords) {
    if (listEquals(chords, appBindings(command))) return;
    if (listEquals(chords, _defaultsOf(command))) {
      _appOverrides.remove(command.id);
    } else {
      _appOverrides[command.id] = chords;
    }
    notifyListeners();
  }

  bool isAppCustom(AppShortcut command) =>
      _appOverrides.containsKey(command.id);

  bool appsCustomized(AppShortcuts app) => app.commands.any(isAppCustom);

  /// [command]'s shortcut as a person reads it, or null when it has none.
  String? appLabel(AppShortcut command, {bool compact = false}) {
    final chords = appBindings(command);
    if (chords.isEmpty) return null;
    return KeyChords.describe(chords.first, compact: compact);
  }

  /// The command of [app] that [chord] runs.
  AppShortcut? appCommand(AppShortcuts app, String? chord) {
    if (chord == null) return null;
    final key = KeyChords.normalize(chord);
    for (final command in app.commands) {
      if (appBindings(command).contains(key)) return command;
    }
    return null;
  }

  /// Why [chord] can't run [command] of [app], or null when it can.
  ShortcutProblem? appProblem(
    AppShortcuts app,
    AppShortcut command,
    String chord,
  ) {
    final key = KeyChords.normalize(chord);
    if (KeyChords.reserved(key)) return const ReservedChord();
    final desktop = lookup(key);
    if (desktop != null) return TakenChord(DesktopOwner(desktop));
    final other = appCommand(app, key);
    if (other != null && other != command) {
      return TakenChord(AppOwner(app, other));
    }
    return null;
  }

  /// Gives [command] of [app] the one shortcut [chord]. False, and nothing
  /// changes, when [appProblem] has a reason against it.
  bool assignApp(AppShortcuts app, AppShortcut command, String chord) {
    if (appProblem(app, command, chord) != null) return false;
    final key = KeyChords.normalize(chord);
    final defaults = command.defaults.map(KeyChords.normalize);
    // A command's first own chord brings back all of them.
    if (defaults.firstOrNull == key) return resetApp(app, command);
    _setApp(command, [key]);
    return true;
  }

  /// Lets [chord] run [command] of [app] too, beside its other shortcuts.
  /// False, and nothing changes, when [appProblem] has a reason against it.
  bool addApp(AppShortcuts app, AppShortcut command, String chord) {
    if (appProblem(app, command, chord) != null) return false;
    final key = KeyChords.normalize(chord);
    final chords = appBindings(command);
    if (!chords.contains(key)) _setApp(command, [...chords, key]);
    return true;
  }

  /// Stops [chord] from running [command], keeping its other shortcuts.
  void removeApp(AppShortcut command, String chord) {
    final key = KeyChords.normalize(chord);
    _setApp(command, [...appBindings(command).where((c) => c != key)]);
  }

  void unbindApp(AppShortcut command) => _setApp(command, const []);

  /// Puts back [command]'s own shortcuts. False when another command took
  /// one of them meanwhile.
  bool resetApp(AppShortcuts app, AppShortcut command) {
    if (!isAppCustom(command)) return true;
    for (final chord in command.defaults) {
      final other = appCommand(app, chord);
      if (other != null && other != command) return false;
      if (lookup(chord) != null) return false;
    }
    _appOverrides.remove(command.id);
    notifyListeners();
    return true;
  }

  /// Chords that more than one command has, as can happen after a profile
  /// switch or when an app's new default meets a saved shortcut. Desktop
  /// commands [include] leaves out don't count.
  List<KeyConflict> conflicts({bool Function(DesktopCommand)? include}) {
    final desktop = <String, List<DesktopCommand>>{};
    for (final command in DesktopCommand.values) {
      if (include != null && !include(command)) continue;
      final chord = binding(command);
      if (chord != null) desktop.putIfAbsent(chord, () => []).add(command);
    }
    final apps = <String, List<(AppShortcuts, AppShortcut)>>{};
    for (final app in _apps) {
      for (final command in app.commands) {
        for (final chord in appBindings(command)) {
          apps.putIfAbsent(chord, () => []).add((app, command));
        }
      }
    }
    // Two apps may share a chord: each hears keys only while it's in front.
    bool clash(String chord) {
      final mine = desktop[chord] ?? const [];
      final theirs = apps[chord] ?? const [];
      if (mine.length + (theirs.isEmpty ? 0 : 1) > 1) return true;
      final ids = theirs.map((pair) => pair.$1.id);
      return ids.toSet().length < ids.length;
    }

    return [
      for (final chord in {...desktop.keys, ...apps.keys})
        if (clash(chord))
          KeyConflict(
            chord,
            desktop[chord] ?? const [],
            apps[chord] ?? const [],
          ),
    ];
  }

  /// Takes [chord] from whichever desktop or app command has it, so another
  /// command can have it.
  void release(String chord) {
    final desktop = lookup(chord);
    if (desktop != null) unbind(desktop);
    final key = KeyChords.normalize(chord);
    for (final app in _apps) {
      final command = appCommand(app, key);
      if (command != null) removeApp(command, key);
    }
  }

  /// Puts back the shortcuts of every command of [app].
  void resetApps(AppShortcuts app) {
    final before = _appOverrides.length;
    for (final command in app.commands) {
      _appOverrides.remove(command.id);
    }
    if (_appOverrides.length != before) notifyListeners();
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
    if (_appOverrides.isNotEmpty)
      'apps': {
        for (final MapEntry(:key, :value) in _appOverrides.entries)
          key: [...value],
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
      _appOverrides.clear();
      if (raw['apps'] case Map apps) {
        for (final MapEntry(:key, :value) in apps.entries) {
          if (key is! String || key.isEmpty) continue;
          // One chord, a list of them, or null for none.
          final saved = switch (value) {
            null => const <Object?>[],
            String chord => [chord],
            List chords => chords,
            _ => null,
          };
          if (saved == null) continue;
          final chords = <String>[];
          for (final chord in saved) {
            if (chord is! String || KeyChords.reserved(chord)) continue;
            final normal = KeyChords.normalize(chord);
            if (!chords.contains(normal)) chords.add(normal);
          }
          // A list of chords that are all refused keeps the defaults.
          if (chords.isEmpty && saved.isNotEmpty) continue;
          _appOverrides[key] = chords;
        }
      }
      _profile = next;
      notifyListeners();
    }
  }
}

/// A chord that more than one command has.
@immutable
class KeyConflict {
  const KeyConflict(this.chord, this.desktop, this.apps);

  final String chord;
  final List<DesktopCommand> desktop;
  final List<(AppShortcuts, AppShortcut)> apps;

  /// Who has it: the desktop's commands first, then the apps'.
  List<ShortcutOwner> get owners => [
    for (final command in desktop) DesktopOwner(command),
    for (final (app, command) in apps) AppOwner(app, command),
  ];
}

/// A command that has a chord: the desktop's or an app's. The UI names it.
@immutable
sealed class ShortcutOwner {
  const ShortcutOwner();
}

/// A desktop command, such as Snap left.
final class DesktopOwner extends ShortcutOwner {
  const DesktopOwner(this.command);
  final DesktopCommand command;

  @override
  bool operator ==(Object other) =>
      other is DesktopOwner && other.command == command;

  @override
  int get hashCode => command.hashCode;
}

/// A command of a registered app, such as Files' New tab.
final class AppOwner extends ShortcutOwner {
  const AppOwner(this.app, this.command);
  final AppShortcuts app;
  final AppShortcut command;

  @override
  bool operator ==(Object other) =>
      other is AppOwner &&
      other.app.id == app.id &&
      other.command.id == command.id;

  @override
  int get hashCode => Object.hash(app.id, command.id);
}

/// Why a chord can't be a command's shortcut. The UI words it.
@immutable
sealed class ShortcutProblem {
  const ShortcutProblem();
}

/// The chord belongs to typing, editing or the system.
final class ReservedChord extends ShortcutProblem {
  const ReservedChord();

  @override
  bool operator ==(Object other) => other is ReservedChord;

  @override
  int get hashCode => (ReservedChord).hashCode;
}

/// Another command has the chord.
final class TakenChord extends ShortcutProblem {
  const TakenChord(this.owner);
  final ShortcutOwner owner;

  @override
  bool operator ==(Object other) => other is TakenChord && other.owner == owner;

  @override
  int get hashCode => owner.hashCode;
}
