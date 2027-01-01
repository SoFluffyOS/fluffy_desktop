import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart'
    show PointerDeviceKind, kSecondaryMouseButton;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:playground/demo.dart';
import 'package:playground/main.dart';
import 'package:playground/sessions.dart';

import 'support.dart';

void main() {
  Future<void> start(
    WidgetTester t, {
    Size size = const Size(1440, 900),
  }) async {
    await t.binding.setSurfaceSize(size);
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const Playground());
    await t.pumpAndSettle();
  }

  Future<void> tap(WidgetTester t, Finder finder) async {
    await t.tap(finder);
    await t.pumpAndSettle();
  }

  /// A tap selects an item and a double tap opens it, as in Explorer.
  Future<void> open(WidgetTester t, Finder finder) async {
    await tap(t, finder);
    await tap(t, finder);
  }

  FluffyDesktop host(WidgetTester t) => t.widget(find.byType(FluffyDesktop));

  testWidgets('both hosts can also run as standalone desktop consumers', (
    t,
  ) async {
    await t.pumpWidget(const DesktopApp(home: DemoHost.local()));
    await t.pumpAndSettle();
    expect(find.byType(DesktopTextEditor), findsOneWidget);
    expect(findTooltip('Switch to Ferret'), findsNothing);
    await t.pumpWidget(const DesktopApp(home: DemoHost.paired()));
    await t.pumpAndSettle();
    expect(find.textContaining('Simulated remote screen'), findsOneWidget);
    expect(findTooltip('Disconnect'), findsOneWidget);
    expect(findTooltip('Switch to Otter'), findsNothing);
  });

  testWidgets(
    'matching IDs have separate providers, themes, bindings, drafts and focus',
    (t) async {
      await start(t);
      final local = host(t);
      final a = local.controller.active!;
      final localPrefs = local.preferences!;
      localPrefs.dark = false;
      localPrefs.keymap.unbind(DesktopCommand.close);
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText), 'Private draft');
      await t.pumpAndSettle();
      expect(a.focus.hasFocus, isTrue);
      await tap(t, findTooltip('Switch to Ferret'));
      final paired = host(t);
      final b = paired.controller.active!;
      expect(b.id, a.id);
      expect(b.focus.hasFocus, isTrue);
      expect(a.focus.hasFocus, isFalse);
      expect(
        paired.controller.provider,
        isNot(same(local.controller.provider)),
      );
      expect(paired.preferences!.dark, isTrue);
      expect(paired.preferences!.keymap.letter(DesktopCommand.close), 'K');
      expect(find.text('Private draft'), findsNothing);
      expect(fileItem('Downloads'), findsOneWidget);
      expect(find.text('Documents'), findsNothing);
      await tap(t, findTooltip('Show demo home screen'));
      await tap(t, find.text('Open paired files'));
      expect(paired.controller.active!.app.id, files);
      await tap(t, findTooltip('Switch to Otter'));
      expect(host(t).controller, same(local.controller));
      expect(host(t).preferences!.dark, isFalse);
      expect(find.text('Private draft'), findsOneWidget);
      expect(a.focus.hasFocus, isTrue);
      expect(b.focus.hasFocus, isFalse);
      expect(host(t).preferences!.keymap.binding(DesktopCommand.close), isNull);
    },
  );

  testWidgets(
    'Ctrl+F searches in the active window even before a toolbar click',
    (t) async {
      await start(t);
      final desktop = host(t).controller;
      final editor = desktop.active!;
      final browser = desktop.windows.first;

      Future<void> search() async {
        await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await t.sendKeyEvent(LogicalKeyboardKey.keyF);
        await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await t.pumpAndSettle();
      }

      Finder searchIn(Type app) => find.descendant(
        of: find.byType(app),
        matching: find.byType(DesktopSearch),
      );

      await t.enterText(find.byType(EditableText), 'Find my draft');
      await search();
      expect(searchIn(DesktopTextEditor), findsOneWidget);
      expect(searchIn(DesktopFileBrowser), findsNothing);
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pumpAndSettle();
      expect(find.byType(DesktopSearch), findsNothing);
      desktop.activate(browser.id);
      await t.pumpAndSettle();
      await search();
      expect(searchIn(DesktopFileBrowser), findsOneWidget);
      expect(searchIn(DesktopTextEditor), findsNothing);
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pumpAndSettle();
      expect(find.byType(DesktopSearch), findsNothing);
      await search();
      expect(find.byType(DesktopSearch), findsOneWidget);
      desktop.activate(editor.id);
      await t.pumpAndSettle();
      expect(editor.focus.hasFocus, isTrue);
      expect(browser.focus.hasFocus, isFalse);
      expect(find.text('Find my draft'), findsOneWidget);
    },
  );

  testWidgets('settings search accepts a chord query and Escape clears it', (
    t,
  ) async {
    await start(t);
    await tap(t, findTooltip('Open Settings'));
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyF);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    final search = find.descendant(
      of: find.byType(DesktopSettings),
      matching: find.byType(EditableText),
    );
    expect(t.widget<EditableText>(search).focusNode.hasFocus, isTrue);
    await t.enterText(search, 'ctrl+shift+l');
    await t.pumpAndSettle();
    expect(find.text('Show launcher'), findsOneWidget);
    expect(find.text('1 result'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.text('Theme'), findsOneWidget);
    expect(t.widget<EditableText>(search).controller.text, isEmpty);
    expect(host(t).controller.active?.app.id, settings);
  });

  testWidgets(
    'edit a copy and arrange, minimize, maximize and restore a live draft',
    (t) async {
      await start(t);
      final desktop = host(t).controller;
      final original = desktop.active!;
      await t.enterText(find.byType(EditableText), 'Original note');
      await open(t, fileItem('Documents'));
      await open(t, fileItem('Ideas.txt'));
      await tap(t, find.text('Edit a copy'));
      final copy = desktop.active!;
      expect(copy.app.id, notes);
      expect(copy, isNot(same(original)));
      expect(find.byType(DesktopTextEditor), findsNWidgets(2));
      final editor = t.widget<EditableText>(find.byType(EditableText).last);
      expect(editor.controller.text, contains('split view'));
      await t.enterText(find.byType(EditableText).last, 'Updated copy');
      final floating = copy.bounds;
      await tap(t, findTooltip('Window menu').last);
      await tap(t, find.text('Snap'));
      await tap(t, find.text('Snap right'));
      expect(copy.placement, Placement.right);
      await tap(t, findTooltip('Maximize').last);
      expect(copy.placement, Placement.maximized);
      await tap(t, findTooltip('Minimize').last);
      expect(copy.minimized, isTrue);
      await tap(t, findTooltip('Notes · ${copy.number}'));
      expect(copy.placement, Placement.maximized);
      await tap(t, findTooltip('Restore').last);
      expect(copy.placement, Placement.right);
      desktop.restore(copy.id);
      await t.pumpAndSettle();
      expect(copy.bounds, floating);
      expect(editor.controller.text, 'Updated copy');
      expect(find.text('Original note'), findsOneWidget);
      expect(find.textContaining('split view'), findsOneWidget);
      await tap(t, findTooltip('Close').last);
      expect(find.text('Updated copy'), findsNothing);
      expect(desktop.active!.app.id, files);
    },
  );

  testWidgets(
    'manual QA menu causes recoverable launch, access and file failures',
    (t) async {
      await start(t);
      await tap(t, findTooltip('Switch to Ferret'));
      final desktop = host(t).controller;
      final other = desktop.windows.first;
      await tap(t, findTooltip('Demo controls'));
      await tap(t, find.text('Fail viewer launch'));
      expect(find.text('Could not launch app'), findsOneWidget);
      final failed = desktop.active!;
      await open(t, fileItem('Downloads'));
      expect(desktop.active, same(other));
      expect(fileItem('Trip notes.txt'), findsOneWidget);
      await tap(t, find.text('Retry'));
      expect(failed.failure, isNull);
      expect(find.textContaining('Simulated remote screen'), findsOneWidget);
      expect(desktop.windows.length, 2);
      for (final (label, error) in const [
        ('Deny file access', "You don't have permission to open this folder"),
        ('Fail a folder request', "Couldn't open this folder"),
      ]) {
        await tap(t, findTooltip('Demo controls'));
        await tap(t, find.text(label));
        expect(find.text(error), findsOneWidget);
        await tap(t, find.text('Try again'));
        expect(fileItem('Downloads'), findsOneWidget);
        expect(desktop.windows.length, 2);
      }
      desktop.close(failed.id);
      await t.pumpAndSettle();
      expect(desktop.access, Access.available);
      expect(findTooltip('Disconnect'), findsOneWidget);
      expect(fileItem('Downloads'), findsOneWidget);
    },
  );

  testWidgets(
    'right-clicking a background window leaves Escape with its menu',
    (t) async {
      await start(t);
      await tap(t, findTooltip('Switch to Ferret'));
      final desktop = host(t).controller;
      expect(desktop.active?.app.id, viewer);

      await t.tapAt(
        const Offset(283, 34),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await t.pumpAndSettle();
      expect(find.text('Snap'), findsOneWidget);
      expect(desktop.active?.app.id, files);
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pumpAndSettle();
      expect(find.text('Snap'), findsNothing);
      expect(desktop.active!.focus.hasFocus, isTrue);
    },
  );

  testWidgets('reconnection leaves the custom layout untouched', (t) async {
    await start(t);
    await tap(t, findTooltip('Switch to Ferret'));
    final desktop = host(t).controller;
    desktop.saveLayout();
    final saved = desktop.store!.read();
    final old = desktop.active!;
    desktop.maximize(old.id);
    await t.pumpAndSettle();
    await tap(t, findTooltip('Disconnect'));
    expect(desktop.windows, isEmpty);
    expect(desktop.store!.read(), saved);
    expect(findTooltip('Demo controls'), findsNothing);
    await tap(t, find.text('Reconnect'));
    await t.pump(PairedSession.setupTime);
    await t.pumpAndSettle();
    expect(desktop.active!.id, isNot(old.id));
    expect(desktop.active!.placement, Placement.maximized);
    desktop.restoreLayout();
    await t.pumpAndSettle();
    expect(desktop.active!.placement, Placement.floating);
    expect(desktop.windows.length, 2);
  });

  testWidgets(
    'an active editor preserves text input while the launcher handles navigation',
    (t) async {
      await start(t);
      final desktop = host(t).controller;
      await t.enterText(find.byType(EditableText), 'HLKYME');
      await t.sendKeyEvent(LogicalKeyboardKey.keyL);
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyA);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyL);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
      expect(find.text('Search apps'), findsOneWidget);
      await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await t.pumpAndSettle();
      await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await t.pumpAndSettle();
      await t.sendKeyEvent(LogicalKeyboardKey.enter);
      await t.pumpAndSettle();
      expect(desktop.active?.app.id, settings);
      expect(find.text('HLKYME'), findsOneWidget);
    },
  );

  testWidgets(
    'touch controls are reachable on a phone with and without the keyboard',
    (t) async {
      // Exercise compact controls selected using MediaQuery as well as
      // the constraints that change when the soft keyboard appears.
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = const Size(412, 836);
      addTearDown(t.view.resetDevicePixelRatio);
      addTearDown(t.view.resetPhysicalSize);
      await start(t, size: const Size(412, 836));
      await tap(t, findTooltip('Open Settings'));
      await tap(t, find.text('Shortcuts'));
      await tap(t, find.text('Navigation'));
      await t.enterText(find.byType(EditableText).last, 'launch');
      await t.pumpAndSettle();
      final field = t.widget<EditableText>(find.byType(EditableText).last);
      expect(field.focusNode.hasFocus, isTrue);
      await t.binding.setSurfaceSize(const Size(412, 315));
      await t.pumpAndSettle();
      expect(field.focusNode.hasFocus, isTrue);
      expect(find.text('Show launcher'), findsOneWidget);
      await t.binding.setSurfaceSize(const Size(412, 836));
      await t.pumpAndSettle();
      await tap(t, findTooltip('Switch to Ferret'));
      expect(
        t.getSemantics(findTooltip('Switch to Otter')),
        isSemantics(
          label: 'Switch to Otter',
          tooltip: '',
          isButton: true,
          hasTapAction: true,
        ),
      );
      await tap(t, findTooltip('Disconnect'));
      await tap(t, findTooltip('Reconnect'));
      await t.pump(PairedSession.setupTime);
      await t.pumpAndSettle();
      await tap(t, findTooltip('Switch to Otter'));
      expect(host(t).preferences!.keymap.profile, ShortcutProfile.navigation);
      expect(find.text('Show launcher'), findsOneWidget);
    },
  );
}
