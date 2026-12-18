import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

const program = AppId('program');
const content = Key('content');

/// One app whose content draws its own title bar.
class Programs implements ApplicationProvider {
  final sizes = <Size>[];
  final placements = <Placement>[];
  WindowSurface? surface;

  @override
  Iterable<Application> get applications => const [
    Application(program, 'Program'),
  ];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      surface = WindowSurface(
        const ColoredBox(key: content, color: Color(0xff336699)),
        frameless: true,
        onSize: (size, _) => sizes.add(size),
        onPlacement: placements.add,
      );
}

void main() {
  late Programs programs;
  late DesktopController controller;
  late DesktopPreferences prefs;

  setUp(() {
    programs = Programs();
    controller = DesktopController(programs);
    prefs = DesktopPreferences();
  });
  tearDown(() {
    controller.dispose();
    prefs.dispose();
  });

  Future<DesktopWindow> start(WidgetTester t) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(800, 600)),
          child: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            settingsId: const AppId('settings'),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    controller.open(program);
    await t.pumpAndSettle();
    return controller.windows.single;
  }

  testWidgets('a window whose content draws its title bar has none of its '
      'own, and gives the content all of it', (t) async {
    final window = await start(t);
    expect(findTooltip('Close'), findsNothing);
    final bounds = window.bounds;
    expect(programs.sizes.last, Size(bounds.width, bounds.height));
    expect(t.getSize(find.byKey(content)), Size(bounds.width, bounds.height));
    expect(programs.placements, [Placement.floating]);
  });

  testWidgets('its content moves and sizes it with the pointer that is down', (
    t,
  ) async {
    final window = await start(t);
    final before = window.bounds;
    final body = find.byKey(content);
    var gesture = await t.startGesture(
      t.getTopLeft(body) + const Offset(60, 10),
    );
    programs.surface!.actions!.beginMove();
    await gesture.moveBy(const Offset(40, 30));
    await gesture.moveBy(const Offset(10, 0));
    await gesture.up();
    await t.pumpAndSettle();
    expect(window.bounds.x, before.x + 50);
    expect(window.bounds.y, before.y + 30);
    expect(window.bounds.width, before.width);

    final moved = window.bounds;
    // Away from the window's own corner handles.
    gesture = await t.startGesture(t.getCenter(body));
    programs.surface!.actions!.beginResize(1, 1);
    await gesture.moveBy(const Offset(-30, -20));
    await gesture.up();
    await t.pumpAndSettle();
    expect(window.bounds.width, moved.width - 30);
    expect(window.bounds.height, moved.height - 20);
    expect(window.bounds.x, moved.x);

    // Without a pointer down, nothing follows.
    programs.surface!.actions!.beginMove();
    await t.pumpAndSettle();
    expect(window.bounds.x, moved.x);
  });

  testWidgets('a window fits content of a fixed size, keeping its centre, '
      'and can\'t be resized', (t) async {
    final window = await start(t);
    final surface = programs.surface!..frameless.value = false;
    await t.pumpAndSettle();
    final body = find.byKey(content);
    Future<void> dragCorner() async {
      await t.dragFrom(
        t.getBottomRight(body) + const Offset(4, 4),
        const Offset(-20, -20),
      );
      await t.pumpAndSettle();
    }

    var before = window.bounds;
    await dragCorner();
    expect(window.bounds.width, before.width - 20, reason: 'resizable');

    before = window.bounds;
    surface.fixedSize.value = const Size(300, 200);
    await t.pumpAndSettle();
    // Sizes reach the content at most every 80 ms while they change.
    await t.pump(const Duration(milliseconds: 100));
    expect(t.getSize(body), const Size(300, 200));
    expect(programs.sizes.last, const Size(300, 200));
    final after = window.bounds;
    expect(after.x + after.width / 2, before.x + before.width / 2);
    expect(after.y + after.height / 2, before.y + before.height / 2);

    await dragCorner();
    expect(window.bounds, after, reason: 'no resize handles');
    expect(findTooltip('Maximize'), findsNothing);
    expect(findTooltip('Minimize'), findsOneWidget);
    // It isn't maximized or snapped by shortcut or menu either.
    controller
      ..maximize(window.id)
      ..snap(window.id, left: true);
    await t.pumpAndSettle();
    expect(window.placement, Placement.floating);
    await t.tap(findTooltip('Window menu'));
    await t.pumpAndSettle();
    expect(find.text('Minimize'), findsOneWidget);
    expect(find.text('Maximize'), findsNothing);
    expect(find.text('Snap left'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();

    surface.fixedSize.value = null;
    await t.pumpAndSettle();
    await dragCorner();
    expect(window.bounds.width, after.width - 20, reason: 'resizable again');
    expect(findTooltip('Maximize'), findsOneWidget);
  });

  testWidgets('its content maximizes, restores and minimizes it, and hears '
      'of each placement', (t) async {
    final window = await start(t);
    final actions = programs.surface!.actions!;
    actions.maximize();
    await t.pumpAndSettle();
    expect(window.placement, Placement.maximized);
    expect(programs.placements.last, Placement.maximized);
    final area = controller.workArea;
    expect(programs.sizes.last, Size(area.width, area.height));
    actions.maximize(maximized: false);
    await t.pumpAndSettle();
    expect(window.placement, Placement.floating);
    expect(programs.placements, [
      Placement.floating,
      Placement.maximized,
      Placement.floating,
    ]);
    actions.minimize();
    await t.pumpAndSettle();
    expect(window.minimized, isTrue);
  });

  testWidgets('a window can become frameless once its content knows, and '
      'its content opens the window menu where the pointer went down', (
    t,
  ) async {
    final window = await start(t);
    final surface = programs.surface!;
    // Sizes reach the content at most every 80 ms while they change.
    const settle = Duration(milliseconds: 100);
    surface.frameless.value = false;
    await t.pumpAndSettle();
    await t.pump(settle);
    expect(findTooltip('Close'), findsOneWidget);
    expect(programs.sizes.last.height, lessThan(window.bounds.height));
    surface.frameless.value = true;
    await t.pumpAndSettle();
    await t.pump(settle);
    expect(findTooltip('Close'), findsNothing);
    expect(programs.sizes.last.height, window.bounds.height);

    await t.tapAt(t.getCenter(find.byKey(content)));
    surface.actions!.showMenu();
    await t.pumpAndSettle();
    expect(find.text('Minimize'), findsOneWidget);
    expect(find.text('Maximize'), findsOneWidget);
  });

  testWidgets('content adds buttons to its title bar, before the window\'s '
      'own, and takes them away', (t) async {
    await start(t);
    final surface = programs.surface!..frameless.value = false;
    var pressed = 0;
    surface.captionButtons.value = [
      CaptionButton(
        icon: const IconData(0x41),
        label: () => 'Keyboard',
        onPressed: () => pressed++,
        selected: true,
      ),
    ];
    await t.pumpAndSettle();
    expect(findTooltip('Keyboard'), findsOneWidget);
    expect(
      t.getTopLeft(findTooltip('Keyboard')).dx,
      lessThan(t.getTopLeft(findTooltip('Window menu')).dx),
    );
    expect(
      t.getSize(findTooltip('Keyboard')),
      t.getSize(findTooltip('Window menu')),
      reason: 'the same size as the window\'s own',
    );
    await t.tap(findTooltip('Keyboard'));
    expect(pressed, 1);

    surface.captionButtons.value = const [];
    await t.pumpAndSettle();
    expect(findTooltip('Keyboard'), findsNothing);
  });
}
