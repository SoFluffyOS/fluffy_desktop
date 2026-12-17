import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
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

  Future<void> start(WidgetTester t, {Size size = const Size(800, 600)}) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: MediaQueryData(size: size),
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

  /// Opens a small window in the top left corner, clear of the dock.
  Future<WindowId> small(WidgetTester t) async {
    final id = controller.open(
      notes,
      layout: const LayoutRecord(
        notes,
        Bounds(20, 20, 300, 200),
        Placement.floating,
        false,
      ),
    )!;
    await settleDock(t);
    return id;
  }

  group('covering', () {
    testWidgets('a maximized window docks the dock; minimizing floats it', (
      t,
    ) async {
      final id = controller.open(files)!;
      controller.minimize(id);
      await start(t);
      expect(dock(t).height, 60);
      expect(dock(t).bottom, 588);
      final area = controller.workArea;
      controller.maximize(id);
      await settleDock(t);
      expect(dock(t).height, 36);
      expect(dock(t).bottom, 600);
      // The work area leaves the strip free either way.
      expect(controller.workArea, area);
      expect(area.height, 564);
      expect(controller.active!.bounds.height, 564);

      controller.minimize(id);
      await t.pump();
      await t.pump(const Duration(milliseconds: 100));
      expect(dock(t).height, 36, reason: 'waits before floating back');
      await settleDock(t);
      expect(dock(t).height, 60);
    });

    testWidgets('a snapped window docks it, a closed one floats it back', (
      t,
    ) async {
      final id = await small(t);
      await start(t);
      expect(dock(t).height, 60);
      controller.snap(id, left: true);
      await settleDock(t);
      expect(dock(t).height, 36);
      controller.close(id);
      await settleDock(t);
      expect(dock(t).height, 60);
    });

    testWidgets('dragging a window over the dock waits for the release', (
      t,
    ) async {
      final id = await small(t);
      await start(t);
      expect(dock(t).height, 60);
      final gesture = await t.startGesture(
        const Offset(170, 30),
        kind: PointerDeviceKind.mouse,
      );
      for (var i = 0; i < 10; i++) {
        await gesture.moveBy(const Offset(0, 40));
        await t.pump(const Duration(milliseconds: 16));
      }
      await settleDock(t);
      expect(controller.getWindow(id)!.bounds.bottom, greaterThan(500));
      expect(dock(t).height, 60, reason: 'no change during a drag');
      await gesture.up();
      await settleDock(t);
      expect(dock(t).height, 36);
    });

    testWidgets('only the active window counts, when asked', (t) async {
      prefs.dockActiveOnly = true;
      final big = controller.open(files)!;
      controller.maximize(big);
      await start(t);
      expect(dock(t).height, 36);
      await small(t);
      expect(dock(t).height, 60);
      controller.activate(big);
      await settleDock(t);
      expect(dock(t).height, 36);
    });
  });

  group('behaviors', () {
    testWidgets('windows can go over a dock that stays put', (t) async {
      prefs.dockBehavior = DockBehavior.overlap;
      final id = controller.open(files)!;
      controller.maximize(id);
      await start(t);
      expect(controller.workArea.height, 600);
      expect(dock(t).height, 60);
      expect(findTooltip('Launcher').hitTestable(), findsNothing);
    });

    testWidgets('a dock kept docked stays a strip', (t) async {
      prefs.dockBehavior = DockBehavior.docked;
      await start(t);
      expect(dock(t).height, 36);
      expect(dock(t).bottom, 600);
      expect(controller.workArea.height, 564);
    });

    testWidgets('the docked strip can span the edge', (t) async {
      prefs
        ..dockBehavior = DockBehavior.docked
        ..dockedStyle = DockedStyle.full;
      await start(t);
      expect(dock(t), const Rect.fromLTWH(0, 564, 800, 36));
    });

    testWidgets('docked icon sizes set the strip, and a finger gets 40', (
      t,
    ) async {
      prefs
        ..dockBehavior = DockBehavior.docked
        ..dockedSize = 16;
      await start(t);
      expect(dock(t).height, 32);
      prefs.dockedSize = 32;
      await settleDock(t);
      expect(dock(t).height, 44);
      prefs.dockedSize = 16;
      await start(t, size: const Size(500, 800));
      expect(dock(t).height, 44, reason: 'touch targets stay 40 points');
    });

    testWidgets('the floating size follows its setting', (t) async {
      prefs.dockSize = 56;
      await start(t);
      expect(dock(t).height, 76);
    });

    testWidgets('reduced motion swaps the dock without moving it', (t) async {
      prefs.reduceMotion = true;
      final id = controller.open(files)!;
      controller.minimize(id);
      await start(t);
      controller.maximize(id);
      await t.pump();
      await t.pump();
      final panels = find.ancestor(
        of: findTooltip('Launcher'),
        matching: find.byType(GlassPanel),
      );
      // Already in place, fading in, with no frames of it moving.
      expect(
        panels.evaluate().map(
          (e) => (e.renderObject! as RenderBox).size.height,
        ),
        contains(36),
      );
      await t.pumpAndSettle();
      expect(dock(t).height, 36);
    });
  });

  group('edges', () {
    testWidgets('on the left the dock runs down the side', (t) async {
      prefs.dockEdge = DockEdge.left;
      final id = controller.open(files)!;
      controller.minimize(id);
      await start(t);
      expect(dock(t).left, 12);
      expect(dock(t).width, 60);
      expect(dock(t).height, greaterThan(dock(t).width));
      expect(controller.workArea, (width: 764.0, height: 600.0));
      controller.maximize(id);
      await settleDock(t);
      expect(dock(t).left, 0);
      expect(dock(t).width, 36);
      expect(
        t.getTopLeft(find.text('Content ${id.value}')).dx,
        greaterThanOrEqualTo(36),
      );
    });

    testWidgets('on the right with many windows the lane scrolls', (t) async {
      prefs
        ..dockEdge = DockEdge.right
        ..dockBehavior = DockBehavior.docked;
      for (var i = 0; i < 30; i++) {
        controller.open(notes);
      }
      await start(t);
      expect(dock(t).right, 800);
      expect(dock(t).width, 36);
      expect(findTooltip('Launcher').hitTestable(), findsOneWidget);
      expect(findTooltip('Notes · 1').hitTestable(), findsNothing);
      expect(t.takeException(), isNull);
    });
  });

  testWidgets('magnify enlarges the icon under the pointer', (t) async {
    prefs.dockMagnify = true;
    await start(t);
    final big = find.byWidgetPredicate(
      (w) => w is AnimatedScale && w.scale == 1.2,
    );
    expect(big, findsNothing);
    final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: t.getCenter(findTooltip('Open Files')));
    await t.pumpAndSettle();
    expect(
      find.ancestor(of: findTooltip('Open Files'), matching: big),
      findsOneWidget,
    );
    await mouse.removePointer();
  });

  testWidgets('the tray learns where the dock is', (t) async {
    prefs.dockEdge = DockEdge.left;
    DockTray? seen;
    await t.pumpWidget(
      DesktopApp(
        home: FluffyDesktop(
          controller: controller,
          preferences: prefs,
          systemTrayBuilder: (context) {
            seen = DockTray.of(context);
            return const SizedBox.square(dimension: 20);
          },
        ),
      ),
    );
    await settleDock(t);
    expect(seen?.axis, Axis.vertical);
    expect(seen?.docked, isFalse);
    prefs.dockBehavior = DockBehavior.docked;
    await settleDock(t);
    expect(seen?.docked, isTrue);
  });

  test('the old hide switch becomes the hide behavior', () {
    final old = DesktopPreferences(snapshot: '{"version":1,"hide_dock":true}');
    addTearDown(old.dispose);
    expect(old.dockBehavior, DockBehavior.hide);
    final odd = DesktopPreferences(
      snapshot:
          '{"version":1,"dock":{"behavior":"sideways","size":900,'
          '"docked_size":18,"edge":"left"}}',
    );
    addTearDown(odd.dispose);
    expect(odd.dockBehavior, DockBehavior.shrink);
    expect(odd.dockSize, 56);
    expect(odd.dockedSize, 24);
    expect(odd.dockEdge, DockEdge.left);
  });
}
