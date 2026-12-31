import 'dart:ui' show PointerDeviceKind;

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

const app = AppId('draft');

class FakeApps implements ApplicationProvider {
  int builds = 0;
  bool fail = false;
  @override
  Iterable<Application> get applications => const [
    Application(app, 'Draft', multiple: true),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async {
    if (fail) throw StateError('Denied');
    return WindowSurface(
      Builder(
        builder: (_) {
          if (window.value == 1) builds++;
          return InputText(key: ValueKey(window.value));
        },
      ),
    );
  }
}

void main() {
  late FakeApps apps;
  late DesktopController c;
  late DesktopKeymap keys;
  setUp(() {
    apps = FakeApps();
    c = DesktopController(apps);
    keys = DesktopKeymap();
  });
  tearDown(() {
    c.dispose();
    keys.dispose();
  });
  Future<void> boot(WidgetTester t) async {
    await t.pumpWidget(
      DesktopApp(
        home: FluffyDesktop(controller: c, keymap: keys),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets(
    'mouse drag, edge resize, failure and retry isolate other content',
    (t) async {
      c.open(app);
      await boot(t);
      final before = apps.builds;
      apps.fail = true;
      final id = c.open(app)!;
      await t.pumpAndSettle();
      expect(find.text('Could not launch app'), findsOneWidget);
      apps.fail = false;
      await t.tap(find.text('Retry'));
      await t.pumpAndSettle();
      final w = c.getWindow(id)!;
      final x = w.bounds.x;
      await t.drag(
        find.text('Draft').last,
        const Offset(70, 0),
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
      expect(w.bounds.x, greaterThan(x));
      final b = w.bounds;
      await t.dragFrom(
        Offset(b.x + b.width - 2, b.y + 100),
        const Offset(-100, 0),
      );
      await t.pumpAndSettle();
      expect(w.bounds.width, lessThan(b.width));
      expect(apps.builds, before);
    },
  );
  testWidgets(
    'editing, keyboard shortcut, menu and geometry survive minimize',
    (t) async {
      final id = c.open(app)!;
      await boot(t);
      await t.enterText(find.byType(EditableText), 'K');
      await t.sendKeyEvent(LogicalKeyboardKey.keyK);
      expect(c.active?.id, id);
      await t.tap(findTooltip('Window menu'));
      await t.pumpAndSettle();
      await openSubmenu(t, 'Snap');
      expect(find.text('Snap top left'), findsOneWidget);
      await t.tap(find.text('Snap right'));
      await t.pumpAndSettle();
      expect(c.active?.bounds.x, 400);
      await t.tap(findTooltip('Maximize'));
      await t.pumpAndSettle();
      await t.tap(findTooltip('Restore'));
      await t.pumpAndSettle();
      expect(c.active?.bounds.x, 400);
      c.restore(id);
      expect(c.active?.bounds.x, 28);
      c.minimize(id);
      await t.pumpAndSettle();
      await t.tap(findTooltip('Draft · 1'));
      await t.pumpAndSettle();
      expect(find.text('K'), findsOneWidget);
      expect(keys.assign(DesktopCommand.launcher, 'B'), isTrue);
      expect(keys.assign(DesktopCommand.close, 'B'), isFalse);
      await t.tap(find.byType(EditableText));
      await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyEvent(LogicalKeyboardKey.keyB);
      await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await t.pumpAndSettle();
      expect(find.text('Search apps'), findsOneWidget);
    },
  );
  testWidgets('a window brought back from the dock has the keyboard, where it '
      'was', (t) async {
    c.open(app);
    final id = c.open(app)!;
    await boot(t);
    final field = find.descendant(
      of: find.byWidgetPredicate(
        (widget) =>
            widget is FocusScope && widget.focusNode == c.getWindow(id)!.focus,
      ),
      matching: find.byType(EditableText),
    );
    bool typing() =>
        t.state<EditableTextState>(field).widget.focusNode.hasFocus;
    await t.tap(field);
    await t.pump();
    expect(typing(), isTrue);

    c.minimize(id);
    await t.pumpAndSettle();
    expect(c.active!.focus.hasFocus, isTrue, reason: 'the one behind has it');
    c.activate(id);
    await t.pumpAndSettle();
    expect(typing(), isTrue);

    // Also when no other window took the keyboard meanwhile.
    c.close(c.windows.first.id);
    c.minimize(id);
    await t.pumpAndSettle();
    expect(c.active, isNull);
    c.activate(id);
    await t.pumpAndSettle();
    expect(typing(), isTrue);

    // And coming back from another desktop.
    c.addDesktop();
    c.showDesktop(1);
    await t.pumpAndSettle();
    expect(c.active, isNull);
    c.showDesktop(0);
    await t.pumpAndSettle();
    expect(typing(), isTrue);
  });
  testWidgets('launcher search, close and cycling keep input local', (t) async {
    final one = c.open(app)!;
    await boot(t);
    await t.tap(findTooltip('Launcher'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText).last, 'draft');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    expect(c.windows.length, 2);
    await t.tap(find.byType(EditableText).last);
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyY);
    await t.pumpAndSettle();
    expect(c.active?.id, isNot(one), reason: 'chosen, not yet in front');
    // The close keys close the window the switch has chosen.
    await t.sendKeyEvent(LogicalKeyboardKey.keyK);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(c.windows.length, 1);
    expect(c.active?.id, isNot(one));
    await t.binding.setSurfaceSize(const Size(216, 165));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpAndSettle();
    expect(findTooltip('Close').hitTestable(), findsOneWidget);
    expect(c.active!.bounds.width, 216);
  });
  testWidgets('two hosts reuse IDs independently', (t) async {
    final other = DesktopController(FakeApps());
    addTearDown(other.dispose);
    final id = c.open(app)!;
    expect(other.open(app), id);
    await t.pumpWidget(
      DesktopApp(
        home: Row(
          children: [
            Expanded(
              child: FluffyDesktop(controller: c, keymap: keys),
            ),
            Expanded(
              child: FluffyDesktop(
                controller: other,
                style: const DesktopStyle(dark: false),
              ),
            ),
          ],
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(
      FluffyTheme.of(t.element(find.text('Draft').first)).brightness,
      Brightness.dark,
    );
    expect(
      FluffyTheme.of(t.element(find.text('Draft').last)).brightness,
      Brightness.light,
    );
    await t.tap(find.byType(EditableText).first);
    await t.pump();
    expect(c.active!.focus.hasFocus, isTrue);
    expect(other.active!.focus.hasFocus, isFalse);
    c.setAccess(Access.denied);
    await t.pumpAndSettle();
    expect(find.text('Access denied'), findsOneWidget);
    expect(other.active!.id, id);
  });
}
