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

  /// An icon on the wallpaper, by its app's name.
  Finder icon(String name) => find.byWidgetPredicate(
    (w) =>
        w is Semantics &&
        w.properties.label == name &&
        w.properties.button == true,
    description: 'desktop icon "$name"',
  );

  test('icons fill the columns from the top left, swap when one is moved '
      'onto another, and round-trip', () {
    prefs
      ..addDesktopIcon(notes, rows: 2)
      ..addDesktopIcon(files, rows: 2)
      ..addDesktopIcon(const AppId('maps'), rows: 2);
    expect(prefs.desktopIcons.map((i) => (i.column, i.row)), [
      (0, 0),
      (0, 1),
      (1, 0),
    ]);
    prefs.moveDesktopIcon(const AppId('maps'), column: 0, row: 0);
    expect(prefs.desktopIcons.first, (app: notes, column: 1, row: 0));

    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.desktopIcons, prefs.desktopIcons);
    expect(restored.showDesktopIcons, isTrue);

    final other = DesktopPreferences()..addDesktopIcon(files);
    addTearDown(other.dispose);
    other.apply('{"theme": "dark"}');
    expect(
      other.onDesktop(files),
      isTrue,
      reason: 'a snapshot without icons keeps the wallpaper\'s, as the dock',
    );
  });

  testWidgets('an app added from its menu shows on the wallpaper; a click '
      'picks it and a double-click opens it', (t) async {
    await start(t);
    await t.tap(findTooltip('Launcher'));
    await t.pumpAndSettle();
    await t.tap(
      find.text('Files').last,
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Add to desktop'));
    await t.pumpAndSettle();
    expect(prefs.onDesktop(files), isTrue);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();

    expect(icon('Files'), findsOneWidget);
    await t.tap(icon('Files'));
    await t.pumpAndSettle(const Duration(milliseconds: 400));
    expect(controller.windows, isEmpty, reason: 'one click only picks it');
    await t.tap(icon('Files'));
    await t.pump(const Duration(milliseconds: 50));
    await t.tap(icon('Files'));
    await t.pumpAndSettle();
    expect(controller.windows.single.app.id, files);
  });

  testWidgets('an icon dragged to another cell stays there, and its menu '
      'takes it off', (t) async {
    prefs.addDesktopIcon(notes);
    await start(t);
    final from = t.getCenter(icon('Notes'));
    final drag = await t.startGesture(from, kind: PointerDeviceKind.mouse);
    await t.pump(const Duration(milliseconds: 50));
    await drag.moveBy(const Offset(100, 50));
    await t.pump();
    await drag.moveBy(const Offset(100, 60));
    await t.pump();
    await drag.up();
    await t.pumpAndSettle();
    expect(prefs.desktopIcons.single, (app: notes, column: 2, row: 1));

    await t.tap(
      icon('Notes'),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Remove from desktop'));
    await t.pumpAndSettle();
    expect(prefs.desktopIcons, isEmpty);
    expect(icon('Notes'), findsNothing);
  });

  testWidgets('with single-click opening, one click opens it; with the '
      'setting off, the icons hide', (t) async {
    prefs
      ..addDesktopIcon(files)
      ..singleClick = true;
    await start(t);
    await t.tap(icon('Files'));
    await t.pumpAndSettle();
    expect(controller.windows.single.app.id, files);

    prefs.showDesktopIcons = false;
    await t.pumpAndSettle();
    expect(icon('Files'), findsNothing);
    expect(prefs.onDesktop(files), isTrue, reason: 'hidden, not removed');
  });

  testWidgets('the wallpaper\'s menu sets the icons\' size as Windows\' '
      'View menu does, and Ctrl with the wheel steps it', (t) async {
    prefs.addDesktopIcon(files);
    await start(t);
    expect(t.getSize(icon('Files')), const Size(92, 100));

    await t.tapAt(
      const Offset(700, 300),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    await openSubmenu(t, 'View');
    await t.tap(find.text('Large icons'));
    await t.pumpAndSettle();
    expect(prefs.desktopIconSize, DesktopIconSize.large);
    expect(t.getSize(icon('Files')), const Size(112, 120));

    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendEventToBinding(mouse.hover(const Offset(700, 300)));
    await t.sendEventToBinding(mouse.scroll(const Offset(0, 40)));
    await t.sendEventToBinding(mouse.scroll(const Offset(0, 40)));
    await t.sendEventToBinding(mouse.scroll(const Offset(0, 40)));
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(prefs.desktopIconSize, DesktopIconSize.small, reason: 'no smaller');

    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(restored.desktopIconSize, DesktopIconSize.small);
  });

  testWidgets('Refresh, from the menu or F5 on the wallpaper, changes '
      'nothing but pulses the icons softly, never a blink', (t) async {
    prefs.addDesktopIcon(files);
    await start(t);
    double shown() => t
        .widget<AnimatedOpacity>(
          find.descendant(
            of: icon('Files'),
            matching: find.byType(AnimatedOpacity),
          ),
        )
        .opacity;

    await t.tapAt(
      const Offset(700, 300),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    expect(find.text('F5'), findsOneWidget);
    expect(
      t.getTopLeft(find.text('Refresh')).dy,
      lessThan(t.getTopLeft(find.text('Show launcher')).dy),
      reason: 'first, by the pointer',
    );
    await t.tap(find.text('Refresh'));
    await t.pump();
    expect(shown(), .45, reason: 'dimmed, still there');
    final ripple = find.byWidgetPredicate(
      (w) => w is CustomPaint && '${w.painter.runtimeType}' == '_RipplePainter',
    );
    await t.pump(const Duration(milliseconds: 100));
    expect(ripple, findsOneWidget, reason: 'a ring spreads from the pointer');
    await t.pumpAndSettle(const Duration(milliseconds: 100));
    expect(shown(), 1);
    expect(ripple, findsNothing);
    expect(prefs.desktopIcons.single.app, files);

    await t.tapAt(const Offset(700, 300));
    await t.pump();
    await t.sendKeyEvent(LogicalKeyboardKey.f5);
    await t.pump();
    expect(shown(), .45);
    await t.pumpAndSettle(const Duration(milliseconds: 100));
    expect(shown(), 1);
  });

  testWidgets('the wallpaper\'s menu groups its choices in submenus: View '
      'holds the sizes and whether icons show, Desktops the desktops', (
    t,
  ) async {
    prefs.addDesktopIcon(files);
    await start(t);
    Future<void> menu() async {
      await t.tapAt(
        const Offset(700, 300),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await t.pumpAndSettle();
    }

    await menu();
    for (final top in ['Refresh', 'View', 'Desktops', 'Show launcher']) {
      expect(find.text(top), findsOneWidget, reason: top);
    }
    expect(find.text('Large icons'), findsNothing, reason: 'inside View');
    expect(find.text('Arrange'), findsNothing, reason: 'no windows to arrange');

    await openSubmenu(t, 'View');
    expect(
      t.getSemantics(find.bySemanticsLabel('Medium icons')),
      isSemantics(isSelected: true),
    );
    await t.tap(find.text('Show desktop icons'));
    await t.pumpAndSettle();
    expect(prefs.showDesktopIcons, isFalse);
    expect(icon('Files'), findsNothing);

    await menu();
    await openSubmenu(t, 'Desktops');
    expect(find.text('Desktop 1'), findsOneWidget);
    expect(find.text('Task view'), findsOneWidget);
  });
}
