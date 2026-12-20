import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind, kSecondaryButton;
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
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(Text('Content ${window.value}'));
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  setUp(() {
    controller = DesktopController(Apps());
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

  /// Ctrl + Shift + D, task view's keys in the standard keyboard.
  Future<void> openTaskView(WidgetTester t) async {
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyD);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
  }

  /// A button by what a screen reader calls it.
  Finder button(String name) => find.byWidgetPredicate(
    (w) => w is DesktopButton && w.semanticLabel == name,
    description: 'DesktopButton "$name"',
  );

  testWidgets('task view shows this desktop\'s windows, minimized ones too, '
      'and Escape closes it', (t) async {
    final a = controller.open(notes)!;
    final b = controller.open(notes)!;
    final away = controller.open(files)!;
    controller.moveToDesktop(away, 1);
    controller.minimize(a);
    await start(t);

    await openTaskView(t);
    expect(find.text('Task view'), findsNothing, reason: 'a name, not a title');
    expect(button('Notes · Window ${a.value}'), findsOneWidget);
    expect(button('Notes · Window ${b.value}'), findsOneWidget);
    expect(button('Files'), findsNothing);
    expect(button('Desktop 1'), findsOneWidget);
    expect(button('Desktop 2'), findsOneWidget);

    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(button('Desktop 1'), findsNothing);
    expect(controller.getWindow(a)!.minimized, isTrue);
  });

  testWidgets('a card brings its window back and closes task view', (t) async {
    final a = controller.open(notes)!;
    controller.open(notes);
    controller.minimize(a);
    await start(t);
    await openTaskView(t);

    await t.tap(button('Notes · Window ${a.value}'));
    await t.pumpAndSettle();
    expect(controller.active?.id, a);
    expect(controller.getWindow(a)!.minimized, isFalse);
    expect(button('Desktop 1'), findsNothing);
  });

  testWidgets('a desktop shows its windows, ＋ adds one, and task view stays', (
    t,
  ) async {
    controller.open(notes);
    final away = controller.open(files)!;
    controller.moveToDesktop(away, 1);
    await start(t);
    await openTaskView(t);

    await t.tap(button('Desktop 2'));
    await t.pumpAndSettle();
    expect(controller.desktop, 1);
    expect(button('Files'), findsOneWidget);

    await t.tap(button('New desktop'));
    await t.pumpAndSettle();
    expect(controller.desktops, 3);
    expect(controller.desktop, 2);
    expect(find.text('No windows on this desktop'), findsOneWidget);
  });

  testWidgets('a card dragged onto a desktop moves its window there', (
    t,
  ) async {
    final a = controller.open(notes)!;
    controller.open(notes);
    controller.addDesktop();
    await start(t);
    await openTaskView(t);

    final from = t.getCenter(button('Notes · Window ${a.value}'));
    final to = t.getCenter(button('Desktop 2'));
    final drag = await t.startGesture(from, kind: PointerDeviceKind.mouse);
    await t.pump(const Duration(milliseconds: 50));
    await drag.moveTo(Offset.lerp(from, to, .5)!);
    await t.pump();
    await drag.moveTo(to);
    await t.pump();
    await drag.up();
    await t.pumpAndSettle();
    expect(controller.getWindow(a)!.desktop, 1);
    expect(controller.desktop, 0, reason: 'task view stays where it was');
    expect(button('Notes · Window ${a.value}'), findsNothing);
  });

  testWidgets('the front window\'s card takes the keys: Enter chooses it, '
      'Delete closes it, and a card\'s × closes its window', (t) async {
    final a = controller.open(notes)!;
    final b = controller.open(notes)!;
    final c = controller.open(notes)!;
    await start(t);

    await openTaskView(t);
    controller.activate(a);
    await t.pumpAndSettle();
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    await openTaskView(t);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(button('Desktop 1'), findsNothing);
    expect(controller.active?.id, a);

    await openTaskView(t);
    await t.sendKeyEvent(LogicalKeyboardKey.delete);
    await t.pumpAndSettle();
    expect(controller.getWindow(a), isNull);

    await t.tap(
      find.descendant(
        of: button('Notes · Window ${b.value}'),
        matching: findTooltip('Close'),
      ),
    );
    await t.pumpAndSettle();
    expect(controller.getWindow(b), isNull);
    expect(controller.windows.single.id, c);
  });

  testWidgets('two fingers swiped up on the wallpaper open task view', (
    t,
  ) async {
    await start(t);
    final pad = TestPointer(1, PointerDeviceKind.trackpad);
    const at = Offset(400, 200);
    await t.sendEventToBinding(pad.panZoomStart(at));
    await t.sendEventToBinding(
      pad.panZoomUpdate(at, pan: const Offset(4, -200)),
    );
    await t.sendEventToBinding(pad.panZoomEnd());
    await t.pumpAndSettle();
    expect(button('Desktop 1'), findsOneWidget);
  });

  testWidgets('the windows make way for task view, and come back as it '
      'closes', (t) async {
    final a = controller.open(notes)!;
    await start(t);
    double windows() => t
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.text('Content ${a.value}'),
                matching: find.byType(AnimatedOpacity),
              )
              .last,
        )
        .opacity;
    expect(windows(), 1);

    await openTaskView(t);
    expect(windows(), 0);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(windows(), 1);
  });

  testWidgets('a desktop left behind shows its windows\' pictures in its '
      'card; one not seen yet, their icons', (t) async {
    controller.open(notes);
    final away = controller.open(files)!;
    controller.moveToDesktop(away, 1);
    await start(t);
    Finder pictures(String desktop) =>
        find.descendant(of: button(desktop), matching: find.byType(RawImage));

    await openTaskView(t);
    expect(pictures('Desktop 1'), findsOneWidget);
    expect(pictures('Desktop 2'), findsNothing, reason: 'never shown yet');
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    controller.showDesktop(1);
    await t.pumpAndSettle();
    controller.showDesktop(0);
    await t.pumpAndSettle();
    await openTaskView(t);
    expect(pictures('Desktop 2'), findsOneWidget, reason: 'kept as it left');
  });

  testWidgets('opened from the wallpaper\'s menu, task view takes the keys: '
      'the arrows move between cards and Enter chooses', (t) async {
    final a = controller.open(notes)!;
    controller.open(notes);
    controller.open(notes);
    await start(t);
    await t.tapAt(
      const Offset(790, 10),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    await openSubmenu(t, 'Desktops');
    await t.tap(find.text('Task view'));
    await t.pumpAndSettle();
    expect(button('Desktop 1'), findsOneWidget);

    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.pump();
    expect(
      t
          .widget<Semantics>(
            find
                .ancestor(
                  of: button('Notes · Window ${a.value}'),
                  matching: find.byType(Semantics),
                )
                .first,
          )
          .properties
          .selected,
      isTrue,
      reason: 'the back window\'s card, the last, and no further',
    );
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(button('Desktop 1'), findsNothing);
    expect(controller.active?.id, a);
  });

  testWidgets('a dragged card\'s picture sits centred on the pointer', (
    t,
  ) async {
    final a = controller.open(notes)!;
    await start(t);
    await openTaskView(t);
    final from = t.getCenter(button('Notes · Window ${a.value}'));
    final drag = await t.startGesture(from, kind: PointerDeviceKind.mouse);
    await t.pump(const Duration(milliseconds: 50));
    const at = Offset(300, 120);
    await drag.moveTo(Offset.lerp(from, at, .5)!);
    await t.pump();
    await drag.moveTo(at);
    await t.pump();
    final picture = find.byWidgetPredicate(
      (w) => w is Opacity && w.opacity == .85,
    );
    final centre = t.getCenter(picture);
    expect((centre - at).distance, lessThan(1));
    await drag.up();
    await t.pumpAndSettle();
  });
}
