import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';

String _newTab() => 'New tab';
String _rename() => 'Rename';
String _filter() => 'Filter';
String _files() => 'Files';
String _notes() => 'Notes';
String _renameNote() => 'Rename note';

const newTab = AppShortcut('files.newTab', _newTab, ['ctrl+t', 'alt+t']);
const rename = AppShortcut('files.rename', _rename, ['f2']);
const filter = AppShortcut('files.filter', _filter, ['ctrl+f']);
const files = AppShortcuts('files', _files, [newTab, rename, filter]);

void main() {
  group('chords', () {
    test('read the same however they are written', () {
      expect(KeyChords.normalize('Shift + Ctrl + T'), 'ctrl+shift+t');
      expect(KeyChords.normalize('meta+alt+left'), 'ctrl+alt+left');
      expect(KeyChords.normalize('ctrl++'), 'ctrl++');
      expect(KeyChords.describe('alt+left'), 'Alt + Left');
      expect(KeyChords.describe('ctrl+shift+t', compact: true), 'Ctrl+Shift+T');
      expect(KeyChords.describe('f2'), 'F2');
    });

    test('keep typing, editing and the system for themselves', () {
      for (final chord in [
        't',
        'shift+t',
        'enter',
        'left',
        'escape',
        'ctrl+c',
        'ctrl+v',
        'ctrl+alt+e',
        'alt+tab',
        'alt+f4',
        'alt+space',
        'ctrl+alt+delete',
      ]) {
        expect(KeyChords.reserved(chord), isTrue, reason: chord);
      }
      for (final chord in [
        'f2',
        'shift+f10',
        'space',
        'ctrl+t',
        'ctrl+shift+c',
        'alt+left',
        'ctrl+tab',
        'ctrl+alt+left',
      ]) {
        expect(KeyChords.reserved(chord), isFalse, reason: chord);
      }
      expect(KeyChords.choices.where(KeyChords.reserved), isEmpty);
    });

    testWidgets('come from key presses', (t) async {
      final chords = <String?>[];
      await t.pumpWidget(
        Focus(
          autofocus: true,
          onKeyEvent: (_, event) {
            chords.add(KeyChords.of(event));
            return KeyEventResult.handled;
          },
          child: const SizedBox(),
        ),
      );
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyT);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.f2);
      expect(chords.whereType<String>(), ['ctrl+shift+t', 'f2']);
    });

    testWidgets('desktop chords take function keys without Ctrl', (t) async {
      final chords = <String?>[];
      await t.pumpWidget(
        Focus(
          autofocus: true,
          onKeyEvent: (_, event) {
            chords.add(DesktopKeymap.chord(event));
            return KeyEventResult.handled;
          },
          child: const SizedBox(),
        ),
      );
      await t.sendKeyEvent(LogicalKeyboardKey.f9);
      await t.sendKeyEvent(LogicalKeyboardKey.keyA);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.f3);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(chords.whereType<String>(), ['f9', 'shift+f3']);
    });
  });

  group('desktop chords', () {
    test('take any safe chord, not only a list', () {
      for (final chord in [
        'alt+j',
        'alt+shift+k',
        'ctrl+alt+home',
        'ctrl+shift+f3',
        'f7',
        'ctrl+.',
        'ctrl+alt+shift+pageup',
      ]) {
        expect(DesktopKeymap.reserved(chord), isFalse, reason: chord);
      }
      // One letter alone is shorthand for Ctrl + Shift and it.
      expect(DesktopKeymap.reserved('k'), isFalse);
      for (final chord in [
        'shift+k',
        'space',
        'ctrl+f',
        'ctrl+1',
        'ctrl+shift+t',
        'ctrl+left',
        'ctrl+shift+right',
        'shift+home',
        'ctrl+backspace',
        'ctrl+space',
        'ctrl+alt+k',
        'alt+tab',
        'alt+f4',
      ]) {
        expect(DesktopKeymap.reserved(chord), isTrue, reason: chord);
      }
    });

    test('every chord the old list offered still loads', () {
      const old = 'abcdefghijklmnopqrstuvwxyz0123456789';
      final before = [
        for (final key in old.split(''))
          if (!'ntwqrijpuzxcv'.contains(key)) 'ctrl+shift+$key',
        'ctrl+shift+space',
        for (final key in ['left', 'right', 'up', 'down', 'pageup', 'pagedown'])
          'ctrl+alt+$key',
        'ctrl+,',
      ];
      expect(before.where(DesktopKeymap.reserved), isEmpty);
      // A version 1 save from before app shortcuts existed.
      final keys = DesktopKeymap()
        ..restore({
          'version': 1,
          'profile': 'navigation',
          'overrides': {
            'standard': {'close': 'ctrl+shift+g', 'launcher': null},
            'navigation': {'cycle': 'ctrl+alt+pagedown'},
          },
        });
      addTearDown(keys.dispose);
      expect(keys.profile, ShortcutProfile.navigation);
      keys.profile = ShortcutProfile.standard;
      expect(keys.binding(DesktopCommand.close), 'ctrl+shift+g');
      expect(keys.binding(DesktopCommand.launcher), isNull);
      expect(keys.apps, isEmpty);
    });

    testWidgets('a key press reaches the desktop only with Ctrl, Alt or as '
        'a function key', (t) async {
      final chords = <String?>[];
      await t.pumpWidget(
        Focus(
          autofocus: true,
          onKeyEvent: (_, event) {
            chords.add(DesktopKeymap.chord(event));
            return KeyEventResult.handled;
          },
          child: const SizedBox(),
        ),
      );
      await t.sendKeyEvent(LogicalKeyboardKey.keyA);
      await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.comma);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(chords.whereType<String>(), ['alt+j', 'ctrl+,']);
    });
  });

  group('app shortcuts', () {
    late DesktopKeymap keys;
    setUp(() => keys = DesktopKeymap()..register(files));
    tearDown(() => keys.dispose());

    test('run their commands by any default chord', () {
      expect(keys.appCommand(files, 'ctrl+t'), newTab);
      expect(keys.appCommand(files, 'alt+t'), newTab);
      expect(keys.appCommand(files, 'f2'), rename);
      expect(keys.appCommand(files, 'ctrl+w'), isNull);
      expect(keys.appLabel(newTab), 'Ctrl + T');
      expect(keys.appLabel(newTab, compact: true), 'Ctrl+T');
    });

    test('take a new chord only when nothing else has it', () {
      expect(
        keys.appProblem(files, rename, 'ctrl+f'),
        const TakenChord(AppOwner(files, filter)),
      );
      expect(
        keys.appProblem(files, rename, keys.binding(DesktopCommand.close)!),
        const TakenChord(DesktopOwner(DesktopCommand.close)),
      );
      expect(keys.appProblem(files, rename, 'ctrl+c'), const ReservedChord());
      expect(keys.assignApp(files, rename, 'ctrl+f'), isFalse);
      expect(keys.assignApp(files, rename, 'ctrl+r'), isTrue);
      expect(keys.appBindings(rename), ['ctrl+r']);
      expect(keys.appCommand(files, 'f2'), isNull);
      expect(keys.isAppCustom(rename), isTrue);
    });

    test('a desktop command can\'t take an app\'s chord', () {
      keys.profile = ShortcutProfile.standard;
      expect(keys.assignApp(files, filter, 'ctrl+shift+l'), isFalse);
      expect(keys.owner('ctrl+t'), const AppOwner(files, newTab));
      expect(keys.problem(DesktopCommand.close, 'ctrl+shift+a'), isNull);
      expect(keys.assignApp(files, filter, 'ctrl+shift+a'), isTrue);
      expect(
        keys.problem(DesktopCommand.close, 'ctrl+shift+a'),
        const TakenChord(AppOwner(files, filter)),
      );
      expect(
        keys.problem(DesktopCommand.close, 'ctrl+t'),
        const ReservedChord(),
      );
      expect(keys.assign(DesktopCommand.close, 'ctrl+shift+a'), isFalse);
      expect(keys.binding(DesktopCommand.close), isNot('ctrl+shift+a'));
    });

    test('unassign, reset and keep across a restart', () {
      keys
        ..unbindApp(newTab)
        ..assignApp(files, rename, 'ctrl+r');
      expect(keys.appLabel(newTab), isNull);
      final restored = DesktopKeymap()
        ..register(files)
        ..restore(keys.toJson());
      addTearDown(restored.dispose);
      expect(restored.appBindings(newTab), isEmpty);
      expect(restored.appBindings(rename), ['ctrl+r']);

      expect(restored.resetApp(files, newTab), isTrue);
      expect(restored.appBindings(newTab), ['ctrl+t', 'alt+t']);
      restored.resetApps(files);
      expect(restored.appsCustomized(files), isFalse);
      expect(restored.appBindings(rename), ['f2']);
    });

    test('a reset waits while another command holds the chord', () {
      keys
        ..assignApp(files, rename, 'ctrl+r')
        ..assignApp(files, filter, 'f2');
      expect(keys.resetApp(files, rename), isFalse);
      expect(keys.appBindings(rename), ['ctrl+r']);
    });

    test('saved chords that are reserved are dropped', () {
      final restored = DesktopKeymap()
        ..register(files)
        ..restore({
          ...keys.toJson(),
          'apps': {'files.rename': 'ctrl+c', 'files.filter': 'f3'},
        });
      addTearDown(restored.dispose);
      expect(restored.appBindings(rename), ['f2']);
      expect(restored.appBindings(filter), ['f3']);
    });

    test('a command can have more than one shortcut', () {
      expect(keys.addApp(files, rename, 'f6'), isTrue);
      expect(keys.appBindings(rename), ['f2', 'f6']);
      expect(keys.appCommand(files, 'f6'), rename);
      expect(keys.addApp(files, rename, 'ctrl+f'), isFalse);
      expect(keys.addApp(files, rename, 'f6'), isTrue, reason: 'already there');
      expect(keys.appBindings(rename), ['f2', 'f6']);

      keys.removeApp(rename, 'f2');
      expect(keys.appBindings(rename), ['f6']);
      keys.removeApp(newTab, 'alt+t');
      expect(keys.appBindings(newTab), ['ctrl+t']);

      final restored = DesktopKeymap()
        ..register(files)
        ..restore(keys.toJson());
      addTearDown(restored.dispose);
      expect(restored.appBindings(rename), ['f6']);
      expect(restored.appBindings(newTab), ['ctrl+t']);

      // Removing what was added brings back the command's own shortcuts.
      keys
        ..removeApp(rename, 'f6')
        ..addApp(files, rename, 'f2');
      expect(keys.isAppCustom(rename), isFalse);
    });

    test('reads one saved chord as well as a list', () {
      final restored = DesktopKeymap()
        ..register(files)
        ..restore({
          ...keys.toJson(),
          'apps': {
            'files.rename': 'f3',
            'files.filter': ['f4', 'ctrl+c', 'F4'],
            'files.newTab': null,
          },
        });
      addTearDown(restored.dispose);
      expect(restored.appBindings(rename), ['f3']);
      expect(restored.appBindings(filter), ['f4']);
      expect(restored.appBindings(newTab), isEmpty);
    });

    test('a profile switch can leave two commands on one chord', () {
      expect(keys.conflicts(), isEmpty);
      // Fine in Standard, where the arrows are free.
      keys.profile = ShortcutProfile.standard;
      expect(keys.assignApp(files, filter, 'ctrl+alt+left'), isTrue);
      keys.profile = ShortcutProfile.navigation;
      final conflict = keys.conflicts().single;
      expect(conflict.chord, 'ctrl+alt+left');
      expect(conflict.owners, [
        const DesktopOwner(DesktopCommand.left),
        const AppOwner(files, filter),
      ]);
      expect(keys.conflicts(include: (c) => !c.isSnap), isEmpty);

      // Another app may use the same chord.
      keys.register(
        const AppShortcuts('notes', _notes, [
          AppShortcut('notes.rename', _renameNote, ['f2']),
        ]),
      );
      expect(keys.conflicts().map((c) => c.chord), ['ctrl+alt+left']);
    });

    test('function keys can run desktop commands', () {
      expect(DesktopKeymap.reserved('f9'), isFalse);
      expect(DesktopKeymap.reserved('ctrl+shift+f9'), isFalse);
      expect(DesktopKeymap.reserved('alt+f4'), isTrue);
      expect(keys.assign(DesktopCommand.launcher, 'f9'), isTrue);
      expect(keys.lookup('f9'), DesktopCommand.launcher);
      expect(
        keys.assign(DesktopCommand.close, 'f2'),
        isFalse,
        reason: 'Files renames with F2',
      );
    });

    testWidgets('reach apps through the scope', (t) async {
      DesktopKeymap? found;
      await t.pumpWidget(
        KeymapScope(
          keymap: keys,
          child: Builder(
            builder: (context) {
              found = KeymapScope.maybeOf(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(found, same(keys));
    });
  });

  test('a chord becomes a key a menu can show, or null for one it cannot', () {
    String? keys(SingleActivator? key) => key?.debugDescribeKeys();

    expect(
      keys(KeyChords.activator('ctrl+shift+d')),
      keys(
        const SingleActivator(
          LogicalKeyboardKey.keyD,
          control: true,
          shift: true,
        ),
      ),
    );
    expect(
      keys(KeyChords.activator('alt+space')),
      keys(const SingleActivator(LogicalKeyboardKey.space, alt: true)),
    );
    expect(
      keys(KeyChords.activator('ctrl+alt+shift+up')),
      keys(
        const SingleActivator(
          LogicalKeyboardKey.arrowUp,
          control: true,
          alt: true,
          shift: true,
        ),
      ),
    );
    expect(
      keys(KeyChords.activator('ctrl+,')),
      keys(const SingleActivator(LogicalKeyboardKey.comma, control: true)),
    );
    expect(KeyChords.activator('f13'), isNull);
  });
}
