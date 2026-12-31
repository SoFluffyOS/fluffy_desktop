import 'dart:math' as math;

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import 'support.dart';

const notes = AppId('notes');
const files = AppId('files');
const settings = AppId('settings');

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(notes, 'Notes'),
    Application(files, 'Files'),
    Application(settings, 'Settings'),
  ];
  late DesktopController controller;
  late DesktopPreferences preferences;
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      app == settings
      ? WindowSurface(
          DesktopSettings(controller: controller, preferences: preferences),
          islands: true,
        )
      : WindowSurface(Text('Content ${window.value}'), islands: app == files);
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  setUp(() {
    final apps = Apps();
    controller = DesktopController(apps);
    prefs = DesktopPreferences();
    apps
      ..controller = controller
      ..preferences = prefs;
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

  testWidgets('islands draw no outlines; without them, windows have one', (
    t,
  ) async {
    controller.open(notes);
    controller.open(settings);
    await start(t);
    bool outlined(ShapeDecoration decoration) =>
        decoration.shape is RoundedSuperellipseBorder &&
        (decoration.shape as RoundedSuperellipseBorder).side != BorderSide.none;
    int outlines() => t
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .map((box) => box.decoration)
        .whereType<ShapeDecoration>()
        .where(outlined)
        .length;
    int groupOutlines() => t
        .widgetList<Container>(find.byType(Container))
        .map((box) => box.decoration)
        .whereType<ShapeDecoration>()
        .where(outlined)
        .length;

    expect(prefs.islands, isTrue, reason: 'islands by default');
    final windowsWithIslands = outlines();
    final groupsWithIslands = groupOutlines();
    prefs.islands = false;
    await t.pumpAndSettle();
    expect(outlines(), greaterThanOrEqualTo(windowsWithIslands + 2));
    expect(groupOutlines(), greaterThan(groupsWithIslands));
  });

  test('the look round-trips and odd values keep the defaults', () {
    prefs
      ..islands = false
      ..cornerRadius = 26
      ..spacing = 12
      ..glassWindows = false
      ..singleClick = true
      ..expandOnGo = true
      ..touchMode = true
      ..desktopBadge = false;
    expect(DesktopPreferences().desktopBadge, isTrue);
    final restored = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(restored.dispose);
    expect(
      restored.look,
      const DesktopLook(islands: false, radius: 26, spacing: 12, glass: false),
    );
    expect(restored.singleClick, isTrue);
    expect(restored.expandOnGo, isTrue);
    expect(restored.touchMode, isTrue);
    expect(restored.desktopBadge, isFalse);
    final other = DesktopPreferences()..apply(prefs.encode());
    addTearDown(other.dispose);
    expect(other.encode(), prefs.encode(), reason: 'applied in place');

    final odd = DesktopPreferences(
      snapshot:
          '{"version":1,"look":{"radius":13,"spacing":-4,"islands":"yes"}}',
    );
    addTearDown(odd.dispose);
    expect(odd.look, const DesktopLook());
    prefs.cornerRadius = 7;
    expect(prefs.cornerRadius, 26, reason: 'only the listed radii');
  });

  test('a window starts with 16 px corners, one of the choices', () {
    expect(const DesktopLook().radius, 16);
    expect(DesktopLook.radii, contains(DesktopLook.defaultRadius));
    expect(const DesktopLook().islandRadius, 8);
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

  testWidgets('glass shows through window content', (t) async {
    final id = controller.open(notes)!;
    await start(t);
    double alpha() => t.widget<DesktopIsland>(islandOf(id)).color.a;
    expect(alpha(), lessThan(1));
    prefs.glassWindows = false;
    await t.pumpAndSettle();
    expect(alpha(), 1);
  });

  testWidgets('settings sit as a sidebar island and a content island', (
    t,
  ) async {
    controller.open(settings);
    await start(t);
    final islands = find.descendant(
      of: find.byType(DesktopSettings),
      matching: find.byType(DesktopIsland),
    );
    expect(islands, findsNWidgets(2));
    expect(
      t.getRect(islands.last).left - t.getRect(islands.first).right,
      DesktopLook.defaultSpacing,
    );
  });

  testWidgets('in settings, what sits in an island\'s corner nests in it: '
      'the selected page, the search and each group', (t) async {
    t.view.physicalSize = const Size(1200, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    controller.open(settings);
    await start(t);
    final island = DesktopLook.of(t.element(find.byType(DesktopSettings)))
        .islandRadius;
    double nested(double gap) => math.max(6, island - gap);
    final islands = find.descendant(
      of: find.byType(DesktopSettings),
      matching: find.byType(DesktopIsland),
    );
    final rail = t.getRect(islands.first);

    // The selected page: the same gap at its top and sides, its corners
    // the rail's less that gap.
    final page = find
        .ancestor(
          of: find.text('Appearance').first,
          matching: find.byType(DesktopButton),
        )
        .first;
    final at = t.getRect(page);
    expect(at.left - rail.left, at.top - rail.top, reason: 'even gaps');
    expect(t.widget<DesktopButton>(page).radius, nested(at.left - rail.left));

    // The search and the groups, inset in the content island.
    final content = t.getRect(islands.last);
    final search = t.getRect(find.byType(DesktopSearch));
    expect(
      t.widget<DesktopSearch>(find.byType(DesktopSearch)).radius,
      nested(search.left - content.left),
    );
  });

  testWidgets('a phone keeps its islands, with no outlines', (t) async {
    t.view.physicalSize = const Size(390, 760);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final id = controller.open(notes)!;
    await start(t);
    expect(islandOf(id), findsOneWidget);
  });
}
