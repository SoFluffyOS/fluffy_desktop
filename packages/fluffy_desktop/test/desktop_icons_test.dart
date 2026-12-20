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
}
