import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

const notes = AppId('notes');
const files = AppId('files');

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(notes, 'Notes', multiple: true),
    Application(files, 'Files'),
  ];
  final visibility = <WindowId, bool>{};
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(
        Text('Content ${window.value}'),
        onVisibility: (visible) => visibility[window] = visible,
      );
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  late Apps apps;
  setUp(() {
    apps = Apps();
    controller = DesktopController(apps);
    prefs = DesktopPreferences();
  });
  tearDown(() {
    controller.dispose();
    prefs.dispose();
  });

  Future<void> start(WidgetTester t) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
  }

  /// The dock's panel, as it is drawn now.
  Rect dock(WidgetTester t) => t.getRect(
    find
        .ancestor(
          of: findTooltip('Launcher'),
          matching: find.byType(GlassPanel),
        )
        .first,
  );

  /// Presses Ctrl + Alt + Shift and [key].
  Future<void> chord(WidgetTester t, LogicalKeyboardKey key) async {
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(key);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pump();
  }

  /// Presses [modifiers] and [key].
  Future<void> press(
    WidgetTester t,
    List<LogicalKeyboardKey> modifiers,
    LogicalKeyboardKey key,
  ) async {
    for (final modifier in modifiers) {
      await t.sendKeyDownEvent(modifier);
    }
    await t.sendKeyEvent(key);
    for (final modifier in modifiers.reversed) {
      await t.sendKeyUpEvent(modifier);
    }
    await t.pump();
  }

  /// Ctrl + Shift + [ or ]: the previous or next desktop.
  Future<void> step(WidgetTester t, LogicalKeyboardKey bracket) => press(t, [
    LogicalKeyboardKey.controlLeft,
    LogicalKeyboardKey.shiftLeft,
  ], bracket);

  testWidgets('another desktop\'s windows are hidden, can\'t be seen by their '
      'programs, and never cover the dock', (t) async {
    final big = controller.open(files)!;
    controller.maximize(big);
    await start(t);
    expect(find.text('Content ${big.value}'), findsOneWidget);
    expect(dock(t).height, 40, reason: 'the maximized window docks it');

    controller.moveToDesktop(big, 1);
    await settleDock(t);
    expect(find.text('Content ${big.value}'), findsNothing);
    expect(apps.visibility[big], isFalse);
    expect(dock(t).height, 60, reason: 'it floats over an empty desktop');

    controller.showDesktop(1);
    await settleDock(t);
    expect(find.text('Content ${big.value}'), findsOneWidget);
    expect(apps.visibility[big], isTrue);
    expect(dock(t).height, 40);
    expect(controller.active!.focus.hasFocus, isTrue);
  });

  testWidgets('with two desktops the dock gets a button that names the '
      'current one and lists them', (t) async {
    await start(t);
    expect(findTooltip('Desktop 1 of 2'), findsNothing);
    controller.addDesktop();
    await settleDock(t);
    expect(findTooltip('Desktop 1 of 2'), findsOneWidget);

    await t.tap(findTooltip('Desktop 1 of 2'));
    await t.pumpAndSettle();
    for (final entry in [
      'Desktop 1',
      'Desktop 2',
      'New desktop',
      'Close desktop 1',
    ]) {
      expect(find.text(entry), findsOneWidget, reason: entry);
    }
    await t.tap(find.text('Desktop 2'));
    await settleDock(t);
    expect(controller.desktop, 1);
    expect(findTooltip('Desktop 2 of 2'), findsOneWidget);

    await t.tap(findTooltip('Desktop 2 of 2'));
    await t.pumpAndSettle();
    await t.tap(find.text('Close desktop 2'));
    await settleDock(t);
    expect(controller.desktops, 1);
    expect(findTooltip('Desktop 1 of 1'), findsNothing);
  });

  testWidgets('keys go between desktops and take the window along, and a '
      'badge names the desktop for a moment', (t) async {
    final window = controller.open(notes)!;
    await start(t);
    await chord(t, LogicalKeyboardKey.pageDown);
    expect((controller.desktop, controller.desktops), (1, 2));
    expect(controller.getWindow(window)!.desktop, 1);
    expect(controller.active!.id, window);
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text('Desktop 2'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.liveRegion == true &&
            widget.properties.label == 'Desktop 2 of 2',
      ),
      findsOneWidget,
      reason: 'screen readers hear it',
    );

    await step(t, LogicalKeyboardKey.bracketLeft);
    expect(controller.desktop, 0);
    await step(t, LogicalKeyboardKey.bracketLeft);
    expect(controller.desktop, 0, reason: 'there is none before the first');
    await step(t, LogicalKeyboardKey.bracketRight);
    expect(controller.desktop, 1);
    await step(t, LogicalKeyboardKey.bracketRight);
    expect(controller.desktops, 2, reason: 'switching never adds one');

    await press(t, [LogicalKeyboardKey.altLeft], LogicalKeyboardKey.digit1);
    expect(controller.desktop, 0, reason: 'Alt + 1 goes straight there');
    await press(t, [LogicalKeyboardKey.altLeft], LogicalKeyboardKey.digit5);
    expect(
      (controller.desktop, controller.desktops),
      (0, 2),
      reason: 'there is no fifth, and none is added',
    );
    await press(t, [LogicalKeyboardKey.altLeft], LogicalKeyboardKey.digit2);
    expect(controller.desktop, 1);

    await t.pump(const Duration(seconds: 2));
    await t.pumpAndSettle();
    final badge = t.widget<AnimatedOpacity>(
      find.ancestor(
        of: find.text('Desktop 2'),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    expect(badge.opacity, 0, reason: 'it goes after a moment');
  });

  testWidgets('with the badge turned off a switch shows no name, and a '
      'screen reader still hears it', (t) async {
    prefs.desktopBadge = false;
    controller.addDesktop();
    await start(t);
    await step(t, LogicalKeyboardKey.bracketRight);
    await t.pump(const Duration(milliseconds: 300));
    expect(controller.desktop, 1);
    final badge = t.widget<AnimatedOpacity>(
      find.ancestor(
        of: find.text('Desktop 2'),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    expect(badge.opacity, 0);
    expect(badge.alwaysIncludeSemantics, isTrue);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.liveRegion == true &&
            widget.properties.label == 'Desktop 2 of 2',
      ),
      findsOneWidget,
      reason: 'screen readers hear it',
    );
    await t.pump(const Duration(seconds: 2));
  });

  testWidgets('switching slides the windows in from the desktop\'s side; '
      'with Reduce motion they appear at once', (t) async {
    final window = controller.open(notes)!;
    await start(t);
    final rest = t.getTopLeft(find.text('Content ${window.value}'));
    controller.moveToDesktop(window, 1, follow: true);
    await t.pump();
    await t.pump(const Duration(milliseconds: 50));
    final moving = t.getTopLeft(find.text('Content ${window.value}'));
    expect(moving.dx, greaterThan(rest.dx), reason: 'it comes from the right');
    await t.pumpAndSettle();
    expect(t.getTopLeft(find.text('Content ${window.value}')), rest);

    prefs.reduceMotion = true;
    await t.pumpAndSettle();
    controller.moveToDesktop(window, 0, follow: true);
    await t.pump();
    await t.pump(const Duration(milliseconds: 50));
    expect(t.getTopLeft(find.text('Content ${window.value}')), rest);
  });

  testWidgets('two fingers swiped across the wallpaper go between desktops, '
      'and a swipe up or a short one does nothing', (t) async {
    await start(t);
    controller.addDesktop();
    await t.pumpAndSettle();
    expect(controller.desktop, 0);
    final pad = TestPointer(1, PointerDeviceKind.trackpad);
    Future<void> swipe(Offset pan) async {
      const at = Offset(400, 200);
      await t.sendEventToBinding(pad.panZoomStart(at));
      await t.sendEventToBinding(pad.panZoomUpdate(at, pan: pan));
      await t.sendEventToBinding(pad.panZoomEnd());
      await t.pumpAndSettle();
    }

    await swipe(const Offset(-60, 0));
    expect(controller.desktop, 0, reason: 'too short');
    await swipe(const Offset(-150, -200));
    expect(controller.desktop, 0, reason: 'more up than across');
    await swipe(const Offset(-200, 10));
    expect(controller.desktop, 1);
    await swipe(const Offset(200, 0));
    expect(controller.desktop, 0);
  });

  testWidgets('the window menu keeps a window on top', (t) async {
    final video = controller.open(notes)!;
    await start(t);
    Future<void> choose() async {
      await t.longPress(findTooltip('Notes · 1'));
      await t.pumpAndSettle();
      await t.tap(find.text('Keep on top'));
      await settleDock(t);
    }

    await choose();
    final other = controller.open(notes)!;
    await settleDock(t);
    expect(controller.active!.id, other);
    expect(controller.windows.last.id, video);

    // Chosen again, it is let go.
    await choose();
    controller.activate(other);
    expect(controller.windows.last.id, other);

    // A maximized one gives way, so there is nothing to choose.
    controller.maximize(video);
    await settleDock(t);
    await t.longPress(findTooltip('Notes · 1'));
    await t.pumpAndSettle();
    expect(find.text('Move to'), findsOneWidget);
    expect(find.text('Keep on top'), findsNothing);
  });

  testWidgets('the window menu moves a window to another desktop', (t) async {
    final window = controller.open(notes)!;
    await start(t);
    await t.longPress(findTooltip('Notes · 1'));
    await t.pumpAndSettle();
    await openSubmenu(t, 'Move to');
    expect(find.text('Desktop 1'), findsNothing, reason: 'it is here');
    await t.tap(find.text('Move to a new desktop'));
    await settleDock(t);
    expect(controller.getWindow(window)!.desktop, 1);
    expect(controller.desktop, 0, reason: 'the menu doesn\'t follow it');
    expect(find.text('Content ${window.value}'), findsNothing);

    // The dock still lists it, and choosing it goes to its desktop.
    await t.tap(findTooltip('Notes · 1'));
    await settleDock(t);
    expect(controller.desktop, 1);
    expect(find.text('Content ${window.value}'), findsOneWidget);
  });

  testWidgets('the desktop menu adds desktops and closes the current one', (
    t,
  ) async {
    final window = controller.open(notes)!;
    await start(t);
    Future<void> desktopMenu() async {
      await t.longPressAt(const Offset(780, 20));
      await t.pumpAndSettle();
    }

    await desktopMenu();
    await openSubmenu(t, 'Desktops');
    expect(find.text('Close desktop 1'), findsNothing, reason: 'only one');
    await t.tap(find.text('New desktop'));
    await settleDock(t);
    expect((controller.desktop, controller.desktops), (1, 2));
    await desktopMenu();
    await openSubmenu(t, 'Desktops');
    await t.tap(find.text('Close desktop 2'));
    await settleDock(t);
    expect((controller.desktop, controller.desktops), (0, 1));
    expect(find.text('Content ${window.value}'), findsOneWidget);
  });

  testWidgets('the window switcher lists this desktop\'s windows only', (
    t,
  ) async {
    final a = controller.open(notes)!;
    final b = controller.open(notes)!;
    final away = controller.open(notes)!;
    controller.moveToDesktop(away, 1);
    await start(t);
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyY);
    await t.pumpAndSettle();
    expect(find.text('Notes · ${a.value}'), findsOneWidget);
    expect(find.text('Notes · ${b.value}'), findsOneWidget);
    expect(find.text('Notes · ${away.value}'), findsNothing);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(controller.desktop, 0);
  });
}
