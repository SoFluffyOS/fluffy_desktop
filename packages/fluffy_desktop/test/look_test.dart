import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import 'support.dart';

const notes = AppId('notes');
const files = AppId('files');

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(notes, 'Notes'),
    Application(files, 'Files'),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(Text('Content ${window.value}'), islands: app == files);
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
        home: FluffyDesktop(controller: controller, preferences: prefs),
      ),
    );
    await settleDock(t);
  }

  Finder islandOf(WindowId id) => find.ancestor(
    of: find.text('Content ${id.value}'),
    matching: find.byType(DesktopIsland),
  );

  test('the look round-trips and odd values keep the defaults', () {
    prefs
      ..islands = false
      ..cornerRadius = 26
      ..spacing = 12
      ..glassWindows = false
      ..singleClick = true;
    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(
      restored.look,
      const DesktopLook(islands: false, radius: 26, spacing: 12, glass: false),
    );
    expect(restored.singleClick, isTrue);

    final odd = DesktopPreferences(
      snapshot:
          '{"version":1,"look":{"radius":13,"spacing":-4,"islands":"yes"}}',
    );
    addTearDown(odd.dispose);
    expect(odd.look, const DesktopLook());
    prefs.cornerRadius = 7;
    expect(prefs.cornerRadius, 26, reason: 'only the listed radii');
  });

  test('islands nest their corners inside the window', () {
    const look = DesktopLook(radius: 20, spacing: 8);
    expect(look.islandRadius, 12);
    expect(const DesktopLook(radius: 12, spacing: 12).islandRadius, 6);
  });

  testWidgets('a window holds its content in an island, the gap in', (t) async {
    final id = controller.open(notes)!;
    await start(t);
    final window = controller.getWindow(id)!.bounds;
    final island = t.getRect(islandOf(id));
    expect(island.left, window.x + DesktopLook.defaultSpacing);
    expect(island.right, window.x + window.width - DesktopLook.defaultSpacing);
    expect(
      island.bottom,
      window.y + window.height - DesktopLook.defaultSpacing,
    );

    prefs.islands = false;
    await t.pumpAndSettle();
    expect(islandOf(id), findsNothing);
  });

  testWidgets('content with its own islands takes the whole body', (t) async {
    final id = controller.open(files)!;
    await start(t);
    expect(islandOf(id), findsNothing);
    final window = controller.getWindow(id)!.bounds;
    expect(t.getRect(find.text('Content ${id.value}')).left, window.x);
  });

  testWidgets('glass windows can be turned off', (t) async {
    controller.open(notes);
    await start(t);
    expect(find.byType(LiquidGlass), findsOneWidget);
    prefs.glassWindows = false;
    await t.pumpAndSettle();
    expect(find.byType(LiquidGlass), findsNothing);
  });

  testWidgets('a phone fills the screen without islands', (t) async {
    t.view.physicalSize = const Size(390, 760);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final id = controller.open(notes)!;
    await start(t);
    expect(islandOf(id), findsNothing);
  });
}
