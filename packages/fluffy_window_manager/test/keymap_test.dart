import 'dart:convert';

import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DesktopKeymap keys;
  setUp(() => keys = DesktopKeymap());
  tearDown(() => keys.dispose());

  test('each preset has one valid distinct binding per command', () {
    for (final profile in ShortcutProfile.values) {
      keys.profile = profile;
      final current = DesktopCommand.values.map(keys.binding).toSet();
      expect(current.length, DesktopCommand.values.length);
      for (final command in DesktopCommand.values) {
        expect(keys.lookup(keys.label(command)), command);
        expect(keys.label(command), isNotNull);
        expect(DesktopKeymap.reserved(keys.binding(command)!), isFalse);
      }
    }
  });

  test('rejected edits keep prior bindings and per-profile overrides', () {
    expect(keys.assign(DesktopCommand.launcher, 'B'), isTrue);
    expect(keys.assign(DesktopCommand.cycle, 'B'), isFalse);
    expect(keys.lookup('B'), DesktopCommand.launcher);
    for (final blocked in [
      'ctrl+c',
      'ctrl+shift+v',
      'ctrl+shift+t',
      'meta+q',
      'alt+f4',
      'alt+tab',
      'ctrl+alt+h',
      'ctrl+tab',
      'ctrl+shift+left',
      'ctrl+shift+z',
    ]) {
      expect(keys.assign(DesktopCommand.close, blocked), isFalse);
    }
    expect(keys.lookup('K'), DesktopCommand.close);
    keys.profile = ShortcutProfile.navigation;
    expect(keys.lookup('B'), isNull);
    expect(keys.lookup('Ctrl + Alt + Left'), DesktopCommand.left);
    keys.unbind(DesktopCommand.left);
    expect(keys.lookup('ctrl+alt+left'), isNull);
    expect(keys.label(DesktopCommand.left), isNull, reason: 'unassigned');
    keys.profile = ShortcutProfile.standard;
    expect(keys.lookup('B'), DesktopCommand.launcher);
    keys.reset();
    expect(keys.lookup('L'), DesktopCommand.launcher);
    keys.profile = ShortcutProfile.navigation;
    expect(keys.binding(DesktopCommand.left), isNull);
    expect(keys.resetCommand(DesktopCommand.left), isTrue);
    expect(keys.customized, isFalse);
  });

  test('swaps and disabled actions round-trip through plain JSON', () {
    keys.unbind(DesktopCommand.cycle);
    keys.assign(DesktopCommand.launcher, 'Y');
    keys.assign(DesktopCommand.cycle, 'L');
    keys.unbind(DesktopCommand.close);
    expect(keys.resetCommand(DesktopCommand.cycle), isFalse);
    final restored = DesktopKeymap();
    addTearDown(restored.dispose);
    restored.restore(jsonDecode(jsonEncode(keys.toJson())));
    expect(restored.lookup('L'), DesktopCommand.cycle);
    expect(restored.lookup('Y'), DesktopCommand.launcher);
    expect(restored.binding(DesktopCommand.close), isNull);
    restored.reset();
    expect(keys.binding(DesktopCommand.close), isNull);
  });

  test('malformed or conflicting saved chords never hijack input', () {
    keys.restore({
      'version': 1,
      'profile': 'standard',
      'overrides': {
        'standard': {'launcher': 'ctrl+alt+h', 'cycle': 'K', 'close': 'K'},
        'navigation': {'left': false, 'right': 42, 'unknown': 'L'},
      },
    });
    expect(keys.customized, isFalse);
    expect(keys.lookup('K'), DesktopCommand.close);
    keys.restore({'version': 2, 'profile': 'navigation', 'overrides': {}});
    expect(keys.profile, ShortcutProfile.standard);
  });

  test('a default added later yields to a saved override', () {
    // Saved before Show notifications claimed Ctrl + Shift + O.
    keys.restore({
      'version': 1,
      'profile': 'standard',
      'overrides': {
        'standard': {'launcher': 'O'},
      },
    });
    expect(keys.lookup('O'), DesktopCommand.launcher);
    expect(keys.binding(DesktopCommand.notifications), isNull);
    expect(keys.binding(DesktopCommand.close), DesktopKeymap.normalize('K'));
    expect(keys.resetCommand(DesktopCommand.notifications), isFalse);
    keys.reset();
    expect(keys.lookup('O'), DesktopCommand.notifications);
    expect(keys.lookup('L'), DesktopCommand.launcher);
  });

  testWidgets(
    'translated events ignore modifier-only presses and printable AltGr input',
    (tester) async {
      final handled = <DesktopCommand>[];
      keys.profile = ShortcutProfile.navigation;
      await tester.pumpWidget(
        Focus(
          autofocus: true,
          onKeyEvent: (_, event) {
            final command = keys.lookup(DesktopKeymap.chord(event));
            if (command == null) return KeyEventResult.ignored;
            handled.add(command);
            return KeyEventResult.handled;
          },
          child: const SizedBox(),
        ),
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.comma);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(handled, [DesktopCommand.left, DesktopCommand.settings]);
    },
  );

  group('on a Mac', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.macOS);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('Option + Space and Tab, and Control + Option with a letter, are '
        'free; Option with a letter types', () {
      expect(keys.assign(DesktopCommand.launcher, 'alt+space'), isTrue);
      expect(keys.assign(DesktopCommand.cycle, 'alt+tab'), isTrue);
      expect(keys.assign(DesktopCommand.topLeft, 'ctrl+alt+u'), isTrue);
      expect(keys.lookup('Alt + Space'), DesktopCommand.launcher);
      // Option + N starts an ñ.
      expect(keys.assign(DesktopCommand.notifications, 'alt+n'), isFalse);
      expect(KeyChords.reserved('alt+shift+n'), isTrue);
      for (final kept in ['ctrl+c', 'ctrl+z', 'escape', 'a', 'left']) {
        expect(KeyChords.reserved(kept), isTrue, reason: kept);
      }
    });

    test('shortcuts show as the symbols on a Mac\'s keys, and read back', () {
      expect(KeyChords.describe('alt+space'), '⌥Space');
      expect(KeyChords.describe('ctrl+alt+n'), '⌃⌥N');
      expect(KeyChords.describe('ctrl+shift+left'), '⌃⇧←');
      expect(KeyChords.describe('escape'), 'Esc');
      for (final chord in ['alt+space', 'ctrl+alt+n', 'ctrl+shift+left']) {
        expect(
          KeyChords.normalize(KeyChords.describe(chord)),
          chord,
          reason: chord,
        );
      }
      expect(KeyChords.normalize('⌘⇧L'), 'ctrl+shift+l');
    });
  });

  group('on a Mac by default', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.macOS);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('Option opens the launcher and cycles windows, and Control + '
        'Option + N the notifications, in both profiles', () {
      final mac = DesktopKeymap();
      addTearDown(mac.dispose);
      for (final profile in ShortcutProfile.values) {
        mac.profile = profile;
        expect(mac.lookup('alt+space'), DesktopCommand.launcher);
        expect(mac.lookup('alt+tab'), DesktopCommand.cycle);
        expect(mac.lookup('alt+shift+tab'), DesktopCommand.previous);
        expect(mac.lookup('ctrl+alt+n'), DesktopCommand.notifications);
        expect(mac.conflicts(), isEmpty);
        for (final command in DesktopCommand.values) {
          expect(
            DesktopKeymap.reserved(command.defaultBinding(profile)),
            isFalse,
            reason: '$command in $profile',
          );
        }
      }
    });
  });

  test('elsewhere Alt + Space and Tab stay the system\'s, and Ctrl + Alt '
      'with a letter types with AltGr', () {
    expect(keys.assign(DesktopCommand.launcher, 'alt+space'), isFalse);
    expect(keys.assign(DesktopCommand.cycle, 'alt+tab'), isFalse);
    expect(keys.assign(DesktopCommand.topLeft, 'ctrl+alt+u'), isFalse);
    expect(KeyChords.reserved('alt+n'), isFalse);
  });

  testWidgets('Ctrl + Shift + [ and ] go between desktops, a brace too, '
      'and Alt with a digit goes straight to one', (tester) async {
    final handled = <DesktopCommand>[];
    await tester.pumpWidget(
      Focus(
        autofocus: true,
        onKeyEvent: (_, event) {
          final command = keys.lookup(DesktopKeymap.chord(event));
          if (command == null) return KeyEventResult.ignored;
          handled.add(command);
          return KeyEventResult.handled;
        },
        child: const SizedBox(),
      ),
    );
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.bracketRight);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    expect(handled, [
      DesktopCommand.previousDesktop,
      DesktopCommand.nextDesktop,
      DesktopCommand.desktop3,
    ]);
    // With Shift, a Mac and Linux name the key by its brace.
    expect(
      KeyChords.of(
        const KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.bracketRight,
          logicalKey: LogicalKeyboardKey.braceRight,
          timeStamp: Duration.zero,
        ),
      ),
      ']',
    );
    expect(DesktopCommand.desktop3.desktopIndex, 2);
    expect(DesktopCommand.overview.desktopIndex, isNull);
  });

  test('on a Mac a desktop\'s number takes Control + Option, as Option '
      'with a digit types', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final mac = DesktopKeymap();
    addTearDown(mac.dispose);
    expect(mac.lookup('ctrl+alt+3'), DesktopCommand.desktop3);
    expect(mac.lookup('alt+3'), isNull);
    expect(KeyChords.describe(mac.binding(DesktopCommand.nextDesktop)!), '⌃⇧]');
  });
}
