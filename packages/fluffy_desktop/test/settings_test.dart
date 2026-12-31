import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart' show FluffySlider;

import 'support.dart';

const docs = AppId('docs');
const preferences = AppId('prefs');
const program = AppId('program');

class UnreliableStore extends MemoryLayoutStore {
  bool readable = true;
  bool writable = true;

  @override
  String? read() {
    if (!readable) throw StateError('private adapter message');
    return super.read();
  }

  @override
  void write(String layout) {
    if (!writable) throw StateError('private adapter message');
    super.write(layout);
  }
}

class Catalog implements ApplicationProvider {
  @override
  Iterable<Application> get applications => const [
    Application(docs, 'Docs'),
    Application(preferences, 'Preferences'),
    Application(program, 'Installed program', pinnedByDefault: false),
  ];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(const SizedBox());
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController desktop;
  late MemoryLayoutStore store;

  setUp(() {
    prefs = DesktopPreferences();
    store = MemoryLayoutStore();
    desktop = DesktopController(Catalog(), store: store);
  });

  tearDown(() {
    prefs.dispose();
    desktop.dispose();
  });

  Future<void> mount(
    WidgetTester t, {
    double scale = 1,
    bool features = true,
  }) async {
    await t.pumpWidget(
      DesktopApp(
        style: prefs.style,
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: KeyedSubtree(
            child: DesktopSettings(
              controller: desktop,
              preferences: prefs,
              allowSnap: features,
              allowWallpaper: features,
              showClock: features,
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> tap(WidgetTester t, Finder item) async {
    await t.ensureVisible(item);
    await t.pumpAndSettle();
    await t.tap(item);
    await t.pumpAndSettle();
  }

  Future<void> search(WidgetTester t, String query) async {
    await t.enterText(find.byType(EditableText), query);
    await t.pumpAndSettle();
  }

  Future<void> combo(WidgetTester t, LogicalKeyboardKey key) async {
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(key);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
  }

  testWidgets('layout errors preserve live windows and allow a retry', (
    t,
  ) async {
    desktop.dispose();
    final adapter = UnreliableStore();
    desktop = DesktopController(Catalog(), store: adapter);
    final first = desktop.open(docs)!;
    expect(desktop.saveLayout(), isTrue);
    desktop.maximize(first);
    adapter.readable = false;
    expect(desktop.restoreLayout(), isFalse);
    await mount(t);
    await tap(t, find.text('Dock & windows'));
    expect(find.textContaining('Could not read layout'), findsOneWidget);
    expect(find.textContaining('private adapter message'), findsNothing);
    expect(desktop.active?.placement, Placement.maximized);
    adapter.readable = true;
    await tap(t, find.text('Restore layout'));
    expect(desktop.active?.id, first);
    expect(desktop.active?.placement, Placement.floating);
    adapter.writable = false;
    await tap(t, find.text('Save layout'));
    expect(find.text('Could not save layout'), findsOneWidget);
    adapter.writable = true;
    await tap(t, find.text('Save layout'));
    expect(find.text('Layout saved'), findsOneWidget);
  });

  testWidgets('a slider dragged off its default keeps the drag as the '
      'setting is marked changed', (t) async {
    await mount(t);
    await tap(t, find.text('Dock & windows'));
    final slider = find.descendant(
      of: find.ancestor(
        of: find.text('Dock size'),
        matching: find.byType(SettingsField),
      ),
      matching: find.byType(FluffySlider),
    );
    await t.ensureVisible(slider);
    await t.pumpAndSettle();
    final start = prefs.dockSize;
    final from = t.getCenter(slider);

    final drag = await t.startGesture(from);
    for (var i = 1; i <= 6; i++) {
      await drag.moveTo(from + Offset(i * 30, 0));
      await t.pump();
    }
    final dragged = prefs.dockSize;
    for (var i = 5; i >= 0; i--) {
      await drag.moveTo(from + Offset(i * 30, 0));
      await t.pump();
    }
    await drag.up();
    await t.pumpAndSettle();

    expect(t.takeException(), isNull);
    expect(
      dragged,
      greaterThan(start + 4),
      reason: 'more than one step, in one drag',
    );
    expect(prefs.dockSize, closeTo(start, 4), reason: 'and back, still held');
  });

  testWidgets('apps that start out of the dock list among pins only once '
      'pinned', (t) async {
    await mount(t);
    await tap(t, find.text('Dock & windows'));
    expect(find.text('Docs'), findsOneWidget);
    expect(find.text('Installed program'), findsNothing);
    prefs.pin(program, pinned: true);
    await t.pumpAndSettle();
    expect(find.text('Installed program'), findsOneWidget);
    await tap(t, find.text('Installed program'));
    expect(prefs.isPinned(program, byDefault: false), isFalse);
  });

  testWidgets('appearance, dock, layout and pins update the same instance', (
    t,
  ) async {
    desktop.open(docs);
    await mount(t);
    await tap(t, find.text('Light'));
    await tap(t, findTooltip('Violet'));
    await tap(t, find.text('Shore'));
    await tap(t, find.text('Reduce motion'));
    await tap(t, find.text('Transparency'));
    expect(prefs.dark, isFalse);
    expect(prefs.accent, DesktopAccent.violet);
    expect(prefs.wallpaper, DesktopWallpaper.shore);
    expect(prefs.reduceMotion, isTrue);
    expect(prefs.translucent, isFalse);
    await tap(t, find.text('Dock & windows'));
    await tap(t, find.text('Docs'));
    expect(prefs.isPinned(docs), isFalse);
    await tap(t, find.text('Show clock'));
    await tap(t, find.text('Snap at screen edges'));
    await tap(t, find.text('Hide until the pointer reaches the edge'));
    await tap(t, find.text('Right'));
    await tap(t, find.text('16 px'));
    expect(prefs.showClock, isFalse);
    expect(prefs.edgeSnap, isFalse);
    expect(prefs.dockBehavior, DockBehavior.hide);
    expect(prefs.dockEdge, DockEdge.right);
    expect(prefs.dockedSize, 16);
    await tap(t, find.text('Save layout'));
    expect(find.text('Layout saved'), findsOneWidget);
    expect(LayoutRecord.decode(store.read()).single.app, docs);
    desktop.close(desktop.active!.id);
    await tap(t, find.text('Restore layout'));
    expect(find.text('Layout restored'), findsOneWidget);
    expect(desktop.active!.app.id, docs);
  });

  testWidgets(
    'search includes keys, matches across groups, and omits disabled features',
    (t) async {
      await mount(t, features: false);
      await search(t, 'wallpaper');
      expect(find.text('No matching settings'), findsOneWidget);
      for (final query in ['snap', 'clock']) {
        await search(t, query);
        expect(find.text('No matching settings'), findsOneWidget);
      }
      await search(t, 'WINDOW KEYMAP Next');
      expect(find.text('Next window'), findsOneWidget);
      await search(t, 'nẽxt window');
      expect(find.text('Next window'), findsOneWidget);
      await search(t, 'ctrl+Shift+L');
      expect(find.text('Show launcher'), findsOneWidget);
      expect(find.text('Close window'), findsNothing);
      await search(t, 'win');
      expect(find.text('Save layout'), findsOneWidget);
      expect(find.text('Next window'), findsOneWidget);
      await tap(t, findTooltip('Clear search'));
      expect(find.text('Theme'), findsOneWidget);
    },
  );

  testWidgets('recording validates, cancels, applies and resets by profile', (
    t,
  ) async {
    final keys = prefs.keymap;
    const command = DesktopCommand.cycle;
    await mount(t);
    await tap(t, find.text('Shortcuts'));
    await tap(t, find.text('Next window'));
    await combo(t, LogicalKeyboardKey.keyK);
    expect(find.textContaining('Already used by Close window'), findsOneWidget);
    await combo(t, LogicalKeyboardKey.keyT);
    expect(find.textContaining('Reserved shortcut'), findsOneWidget);
    await combo(t, LogicalKeyboardKey.keyF);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(keys.letter(command), 'Y');
    await tap(t, find.text('Next window'));
    await combo(t, LogicalKeyboardKey.keyF);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(keys.letter(command), 'F');
    await tap(t, find.text('Navigation'));
    expect(keys.label(command), 'Ctrl + Alt + Page Down');
    await tap(t, find.text('Next window'));
    await tap(t, find.text('Unassign'));
    await tap(t, find.text('Apply'));
    expect(keys.binding(command), isNull);
    await tap(t, find.text('Reset shortcuts'));
    await tap(t, find.text('Reset'));
    expect(keys.label(command), 'Ctrl + Alt + Page Down');
    await tap(t, find.text('Standard'));
    expect(keys.letter(command), 'F');
    await tap(t, find.text('Next window'));
    await tap(t, find.text('Use default'));
    await tap(t, find.text('Apply'));
    expect(keys.letter(command), 'Y');
    expect(keys.customized, isFalse);
  });

  testWidgets('the shortcut picker also works without a keyboard', (t) async {
    await mount(t);
    await search(t, 'close window');
    await tap(t, find.text('Close window'));
    await tap(t, find.text('Choose shortcut'));
    await tap(t, find.text('Ctrl + Shift + F').last);
    await tap(t, find.text('Apply'));
    expect(prefs.keymap.letter(DesktopCommand.close), 'F');
  });

  testWidgets('settings stay scrollable with large print and little space', (
    t,
  ) async {
    await t.binding.setSurfaceSize(const Size(264, 210));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await mount(t, scale: 1.85);
    await tap(t, find.text('Reduce motion'));
    expect(prefs.reduceMotion, isTrue);
    await t.ensureVisible(find.byType(EditableText));
    await search(t, 'keymap');
    await tap(t, find.text('Close window'));
    await tap(t, find.text('Unassign'));
    await tap(t, find.text('Apply'));
    expect(prefs.keymap.binding(DesktopCommand.close), isNull);
    expect(t.takeException(), isNull);
  });

  group('changes', () {
    Finder mark(String title) =>
        find.bySemanticsLabel('Reset $title to default');

    testWidgets('a changed setting is marked, and the mark puts it back', (
      t,
    ) async {
      await mount(t);
      final row = find.ancestor(
        of: find.text('Reduce motion'),
        matching: find.byType(SettingsToggle),
      );
      // Where the label sits within its row, which scrolling doesn't change.
      (Size, Offset) layout() => (
        t.getSize(row),
        t.getTopLeft(find.text('Reduce motion')) - t.getTopLeft(row),
      );
      await t.ensureVisible(row);
      await t.pumpAndSettle();
      final before = layout();
      expect(mark('Reduce motion'), findsNothing);
      await tap(t, find.text('Reduce motion'));
      expect(prefs.reduceMotion, isTrue);
      expect(mark('Reduce motion'), findsOneWidget);
      expect(layout(), before, reason: 'the mark moves nothing');
      await tap(t, mark('Reduce motion'));
      expect(prefs.reduceMotion, isFalse);
      expect(mark('Reduce motion'), findsNothing);
    });

    testWidgets('a page puts back its defaults after asking', (t) async {
      await mount(t);
      await tap(t, find.text('Light'));
      await tap(t, find.text('26 px'));
      expect(prefs.cornerRadius, 26);
      await tap(t, find.text('Reset Appearance'));
      expect(find.text('Reset Appearance?'), findsOneWidget);
      await tap(t, find.text('Cancel'));
      expect(prefs.dark, isFalse);
      await tap(t, find.text('Reset Appearance'));
      await tap(t, find.text('Reset'));
      expect(prefs.dark, isTrue);
      expect(prefs.cornerRadius, DesktopLook.defaultRadius);
      expect(find.text('Reset Shortcuts'), findsNothing);
    });

    testWidgets('search knows the other words people use', (t) async {
      await mount(t);
      for (final (word, finds) in [
        ('colour', 'Accent color'),
        ('night', 'Theme'),
        ('hotkey', 'Show launcher'),
        ('tiling', 'Snap at screen edges'),
        ('border', 'Islands'),
      ]) {
        await search(t, word);
        expect(find.text('No results'), findsNothing, reason: word);
        expect(find.text(finds), findsWidgets, reason: word);
      }
    });

    testWidgets('search finds what was changed', (t) async {
      await mount(t);
      await tap(t, find.text('Islands'));
      await search(t, 'modified');
      expect(find.text('1 result'), findsOneWidget);
      expect(find.text('Islands'), findsOneWidget);
    });

    testWidgets(
      'a command keeps several shortcuts, and takes one from another',
      (t) async {
        final keys = prefs.keymap;
        await mount(t);
        await tap(t, find.text('Shortcuts'));

        await tap(t, find.text('Rename'));
        expect(findTooltip('Remove F2'), findsOneWidget);
        await t.sendKeyEvent(LogicalKeyboardKey.f6);
        await t.pumpAndSettle();
        await tap(t, find.text('Add'));
        expect(keys.appBindings(FileShortcuts.rename), ['f2', 'f6']);
        expect(find.text('F2, F6'), findsOneWidget);

        await tap(t, find.text('Rename'));
        await tap(t, findTooltip('Remove F2'));
        expect(keys.appBindings(FileShortcuts.rename), ['f6']);
        expect(findTooltip('Remove F2'), findsNothing);
        await t.sendKeyEvent(LogicalKeyboardKey.escape);
        await t.pumpAndSettle();

        // A chord another command has moves over when asked.
        await tap(t, find.text('Rename'));
        await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await t.sendKeyEvent(LogicalKeyboardKey.keyF);
        await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await t.pumpAndSettle();
        expect(find.textContaining('Already used by Filter'), findsOneWidget);
        await tap(t, find.text('Move it here'));
        expect(keys.appBindings(FileShortcuts.rename), ['ctrl+f']);
        expect(keys.appBindings(FileShortcuts.filter), isEmpty);

        // Reserved keys never move.
        await tap(t, find.text('Rename'));
        await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await t.sendKeyEvent(LogicalKeyboardKey.keyC);
        await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await t.pumpAndSettle();
        expect(find.textContaining('Reserved'), findsOneWidget);
        expect(find.text('Move it here'), findsNothing);
        await t.sendKeyEvent(LogicalKeyboardKey.escape);
        await t.pumpAndSettle();

        // Between desktop commands too.
        await tap(t, find.text('Close window'));
        await combo(t, LogicalKeyboardKey.keyY);
        expect(
          find.textContaining('Already used by Next window'),
          findsOneWidget,
        );
        await tap(t, find.text('Move it here'));
        expect(keys.letter(DesktopCommand.close), 'Y');
        expect(keys.binding(DesktopCommand.cycle), isNull);
      },
    );

    testWidgets('a banner names shortcuts two commands share', (t) async {
      final keys = prefs.keymap;
      expect(
        keys.assignApp(
          FileShortcuts.all,
          FileShortcuts.filter,
          'ctrl+alt+left',
        ),
        isTrue,
      );
      await mount(t);
      await tap(t, find.text('Shortcuts'));
      expect(find.text('A shortcut runs two commands'), findsNothing);
      await tap(t, find.text('Navigation'));
      expect(find.text('A shortcut runs two commands'), findsOneWidget);
      expect(
        find.text('Ctrl + Alt + Left: Snap left, Files: Filter this folder'),
        findsOneWidget,
      );
      await tap(t, find.text('Change'));
      expect(find.text('Filter this folder'), findsWidgets);
      await t.sendKeyEvent(LogicalKeyboardKey.f4);
      await t.pumpAndSettle();
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      expect(keys.appBindings(FileShortcuts.filter), ['f4']);
      expect(find.text('A shortcut runs two commands'), findsNothing);
    });

    testWidgets('commands sit under their sections, in order', (t) async {
      await mount(t);
      await tap(t, find.text('Shortcuts'));
      double top(String text) => t.getTopLeft(find.text(text).first).dy;
      final order = [
        'Desktop',
        'Show launcher',
        'Windows',
        'Next window',
        'Snapping',
        'Snap left',
        'Virtual desktops',
        'Next desktop',
      ];
      for (final text in order) {
        await t.scrollUntilVisible(
          find.text(text).first,
          200,
          scrollable: find.byType(Scrollable).last,
        );
      }
      await t.scrollUntilVisible(
        find.text('Desktop').first,
        -200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(top('Desktop'), lessThan(top('Show launcher')));
      expect(top('Show launcher'), lessThan(top('Windows')));
      expect(top('Windows'), lessThan(top('Next window')));
    });

    testWidgets('a desktop command takes a function key', (t) async {
      await mount(t);
      await tap(t, find.text('Shortcuts'));
      await tap(t, find.text('Show launcher'));
      await t.sendKeyEvent(LogicalKeyboardKey.f9);
      await t.pumpAndSettle();
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      expect(prefs.keymap.binding(DesktopCommand.launcher), 'f9');
      expect(find.text('F9'), findsOneWidget);
    });

    testWidgets('a changed shortcut is marked, and the mark puts it back', (
      t,
    ) async {
      final keys = prefs.keymap;
      await mount(t);
      await tap(t, find.text('Shortcuts'));
      await tap(t, find.text('Close window'));
      await combo(t, LogicalKeyboardKey.keyF);
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      expect(keys.letter(DesktopCommand.close), 'F');
      await tap(t, mark('Close window'));
      expect(keys.letter(DesktopCommand.close), 'K');
    });

    testWidgets('Files\' shortcuts can be changed like the desktop\'s', (
      t,
    ) async {
      final keys = prefs.keymap;
      final files = FileShortcuts.all;
      await mount(t);
      await tap(t, find.text('Shortcuts'));
      expect(find.text('Files'), findsOneWidget);
      expect(find.text('Ctrl + T, Alt + T'), findsOneWidget);

      await tap(t, find.text('Rename'));
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyF);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
      expect(
        find.textContaining('Already used by Filter this folder'),
        findsOneWidget,
      );
      await t.sendKeyEvent(LogicalKeyboardKey.keyR);
      await t.pumpAndSettle();
      expect(find.textContaining('Reserved shortcut'), findsOneWidget);
      await t.sendKeyEvent(LogicalKeyboardKey.f3);
      await t.pumpAndSettle();
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      expect(keys.appBindings(FileShortcuts.rename), ['f3']);
      expect(find.text('F3'), findsOneWidget);

      // A desktop command can't take a chord Files uses.
      expect(
        keys.assignApp(files, FileShortcuts.filter, 'ctrl+shift+g'),
        isTrue,
      );
      await t.pumpAndSettle();
      await tap(t, find.text('Close window'));
      await combo(t, LogicalKeyboardKey.keyG);
      expect(
        find.textContaining('Already used by Files: Filter this folder'),
        findsOneWidget,
      );
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pumpAndSettle();

      await tap(t, find.text('New tab'));
      await tap(t, find.text('Unassign'));
      await tap(t, find.text('Apply'));
      expect(keys.appLabel(FileShortcuts.newTab), isNull);
      expect(find.text('Unassigned'), findsOneWidget);

      await search(t, 'modified');
      expect(find.text('3 results'), findsOneWidget);
      await search(t, 'f3');
      expect(find.text('Rename'), findsOneWidget);
      await tap(t, findTooltip('Clear search'));

      await tap(t, mark('Rename'));
      expect(keys.appBindings(FileShortcuts.rename), ['f2']);
      await tap(t, find.text('Reset shortcuts'));
      await tap(t, find.text('Reset'));
      expect(keys.appsCustomized(files), isFalse);
      expect(keys.appBindings(FileShortcuts.newTab), ['ctrl+t', 'alt+t']);
    });
  });

  testWidgets('a host adds a page of its own', (t) async {
    final open = ValueNotifier(true);
    addTearDown(open.dispose);
    final section = SettingsSection(
      label: 'Monitor',
      icon: const IconData(0x41),
      listenable: open,
      items: () => [
        SettingsItem(
          title: 'Open on the monitor',
          keywords: 'display hdmi',
          modified: !open.value,
          reset: () => open.value = true,
          builder: (_) => SettingsToggle(
            label: 'Open on the monitor',
            icon: const IconData(0x42),
            value: open.value,
            onChange: (v) => open.value = v,
          ),
        ),
      ],
    );
    await t.pumpWidget(
      DesktopApp(
        home: DesktopSettings(
          controller: desktop,
          preferences: prefs,
          sections: [section],
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('Open on the monitor'), findsNothing);
    await tap(t, find.text('Monitor'));
    await tap(t, find.text('Open on the monitor'));
    expect(open.value, isFalse);
    expect(
      find.bySemanticsLabel('Reset Open on the monitor to default'),
      findsOneWidget,
    );
    await tap(t, find.text('Reset Monitor'));
    await tap(t, find.text('Reset'));
    expect(open.value, isTrue);

    await search(t, 'hdmi');
    expect(find.text('1 result'), findsOneWidget);
    expect(find.text('Monitor'), findsWidgets);
  });

  testWidgets('a host takes Settings to a page of its own', (t) async {
    final route = SettingsRoute();
    addTearDown(route.dispose);
    SettingsSection section(String label) => SettingsSection(
      label: label,
      id: label.toLowerCase(),
      icon: const IconData(0x41),
      items: () => [
        SettingsItem(title: label, builder: (_) => Text('About $label')),
      ],
    );
    route.show('updates');
    await t.pumpWidget(
      DesktopApp(
        home: DesktopSettings(
          controller: desktop,
          preferences: prefs,
          sections: [section('Monitor'), section('Updates')],
          route: route,
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('About Updates'), findsOneWidget);

    await search(t, 'theme');
    route.show('monitor');
    await t.pumpAndSettle();
    expect(find.text('About Monitor'), findsOneWidget);

    route.show('gone');
    await t.pumpAndSettle();
    expect(find.text('About Monitor'), findsOneWidget);
  });

  testWidgets('the host\'s own starting values count as defaults', (t) async {
    prefs.dispose();
    prefs = DesktopPreferences(accent: DesktopAccent.mint, dark: false);
    await mount(t);
    expect(
      find.bySemanticsLabel('Reset Accent color to default'),
      findsNothing,
    );
    expect(find.bySemanticsLabel('Reset Theme to default'), findsNothing);
    await tap(t, findTooltip('Violet'));
    await tap(t, find.bySemanticsLabel('Reset Accent color to default'));
    expect(prefs.accent, DesktopAccent.mint);
  });

  testWidgets('the selected page shows its name in the text colour and its '
      'icon in the accent, readable on the tint', (t) async {
    await mount(t);
    final row = t.widget<DesktopButton>(
      find
          .ancestor(
            of: find.text('Appearance').first,
            matching: find.byType(DesktopButton),
          )
          .first,
    );
    final palette = DesktopPalette(prefs.style.theme);
    expect(row.color, palette.onSurface);
    expect(row.background, palette.selected);
    final icon = t.widget<Icon>(
      find
          .descendant(
            of: find
                .ancestor(
                  of: find.text('Appearance').first,
                  matching: find.byType(DesktopButton),
                )
                .first,
            matching: find.byType(Icon),
          )
          .first,
    );
    expect(icon.color, palette.primary);
  });
}
