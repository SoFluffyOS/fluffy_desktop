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
  bool titled = false;
  String name = 'Program';

  @override
  Iterable<Application> get applications => [Application(program, name)];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      surface = WindowSurface(
        const ColoredBox(key: content, color: Color(0xff336699)),
        frameless: true,
        titled: titled,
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

  testWidgets('a window opens at the size its content wants, once', (t) async {
    final window = await start(t);
    final surface = programs.surface!;
    final before = window.bounds, area = controller.workArea;
    programs.sizes.clear();
    surface.openingSize.value = const Size(402, 316);
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 100));
    expect(window.bounds, Bounds(before.x, before.y, 402, 316));
    expect(programs.sizes, [const Size(402, 316)], reason: 'told once');
    surface.openingSize.value = const Size(500, 300);
    await t.pumpAndSettle();
    expect(window.bounds.width, 402, reason: 'it has opened');

    // One that wants more than there is leaves a gap all around.
    controller
      ..close(window.id)
      ..open(program);
    await t.pumpAndSettle();
    programs.surface!.openingSize.value = const Size(9000, 9000);
    await t.pumpAndSettle();
    expect(
      controller.windows.last.bounds,
      Bounds(16, 16, area.width - 32, area.height - 32),
    );

    // Nor does it change one the person sized or snapped meanwhile.
    controller
      ..close(controller.windows.last.id)
      ..open(program);
    await t.pumpAndSettle();
    final third = controller.windows.last;
    controller.snap(third.id, left: true);
    await t.pumpAndSettle();
    final half = third.bounds;
    programs.surface!.openingSize.value = const Size(402, 316);
    await t.pumpAndSettle();
    expect(third.bounds, half);
  });

  testWidgets('a window grows with its content, as far as there is room, '
      'while it floats', (t) async {
    final window = await start(t);
    final surface = programs.surface!;
    final before = window.bounds, area = controller.workArea;
    final body = t.getSize(find.byKey(content));
    expect(surface.actions!.grow(body), isFalse, reason: 'it fits');
    expect(surface.actions!.grow(Size(body.width + 30, 50)), isTrue);
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 100));
    expect(
      window.bounds,
      Bounds(before.x, before.y, before.width + 30, before.height),
    );
    expect(programs.sizes.last, Size(body.width + 30, body.height));

    expect(surface.actions!.grow(const Size(9000, 9000)), isTrue);
    expect(window.bounds, Bounds(0, 0, area.width, area.height));
    expect(surface.actions!.grow(const Size(9000, 9000)), isFalse);

    controller.snap(window.id, left: true);
    await t.pumpAndSettle();
    final half = window.bounds;
    expect(surface.actions!.grow(const Size(9000, 9000)), isFalse);
    expect(window.bounds, half);
  });

  testWidgets('a window is never smaller than its content can be, and goes '
      'back to its own size when that needs less', (t) async {
    final window = await start(t);
    final surface = programs.surface!;
    final body = find.byKey(content);
    final own = window.bounds;
    surface.minimumSize.value = Size(own.width + 40, 100);
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 100));
    expect(window.bounds.width, own.width + 40);
    expect(window.bounds.height, own.height);
    expect(
      window.bounds.x + window.bounds.width / 2,
      own.x + own.width / 2,
      reason: 'around its centre',
    );
    expect(programs.sizes.last.width, own.width + 40);

    // The frame around the content comes on top.
    surface.frameless.value = false;
    await t.pumpAndSettle();
    expect(t.getSize(body).width, own.width + 40);

    final right = window.bounds.right;
    final gesture = await t.startGesture(t.getCenter(body));
    surface.actions!.beginResize(-1, -1);
    await gesture.moveBy(const Offset(200, 900));
    await gesture.up();
    await t.pumpAndSettle();
    expect(t.getSize(body).width, own.width + 40);
    expect(t.getSize(body).height, greaterThanOrEqualTo(100));
    expect(window.bounds.right, right, reason: 'the other edge stays');

    surface.minimumSize.value = const Size(5000, 100);
    await t.pumpAndSettle();
    expect(window.bounds.width, controller.workArea.width);
    expect(window.bounds.x, 0);
    surface.minimumSize.value = Size.zero;
    await t.pumpAndSettle();
    expect(window.bounds.width, lessThan(own.width + 100));
  });

  testWidgets('its content maximizes, restores, minimizes and activates it, '
      'and hears of each placement', (t) async {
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
    actions.activate();
    await t.pumpAndSettle();
    expect(window.minimized, isFalse);
    expect(window.active, isTrue);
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

  testWidgets('the title bar names what a program has open', (t) async {
    programs.titled = true;
    await start(t);
    final surface = programs.surface!..frameless.value = false;
    await t.pumpAndSettle();
    expect(find.text('Program'), findsOneWidget);
    surface.title.value = 'notes.txt';
    await t.pumpAndSettle();
    expect(find.text('Program — notes.txt'), findsOneWidget);
    // Many say their own name.
    surface.title.value = 'notes.txt - program';
    await t.pumpAndSettle();
    expect(find.text('notes.txt - program'), findsOneWidget);
    surface.title.value = '';
    await t.pumpAndSettle();
    expect(find.text('Program'), findsOneWidget);
  });

  testWidgets('a program that says a short name of its own isn\'t named '
      'twice', (t) async {
    programs
      ..titled = true
      ..name = 'mpv Media Player';
    await start(t);
    final surface = programs.surface!..frameless.value = false;
    for (final (title, shown) in const [
      ('song.mp3 - mpv', 'song.mp3 - mpv'),
      ('mpv — song.mp3', 'mpv — song.mp3'),
      // Only where names stand.
      ('mpv.conf', 'mpv Media Player — mpv.conf'),
      ('a - mpv - b', 'mpv Media Player — a - mpv - b'),
      ('song.mp3 - media', 'mpv Media Player — song.mp3 - media'),
    ]) {
      surface.title.value = title;
      await t.pumpAndSettle();
      expect(find.text(shown), findsOneWidget, reason: title);
    }
  });

  testWidgets('content with a heading of its own leaves the title bar to the '
      'app', (t) async {
    await start(t);
    programs.surface!
      ..frameless.value = false
      ..title.value = 'notes.txt';
    await t.pumpAndSettle();
    expect(find.text('Program'), findsOneWidget);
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

  testWidgets('content puts Back first, its own buttons apart from the '
      'window\'s, and what is used less in the window menu', (t) async {
    final window = await start(t);
    final surface = programs.surface!..frameless.value = false;
    final pressed = <String>[];
    CaptionButton button(String name, CaptionPlacement placement) =>
        CaptionButton(
          icon: const IconData(0x41),
          label: () => name,
          onPressed: () => pressed.add(name),
          placement: placement,
        );
    surface.captionButtons.value = [
      button('Back', CaptionPlacement.leading),
      button('Screenshot', CaptionPlacement.trailing),
      button('Move to phone', CaptionPlacement.menu),
    ];
    await t.pumpAndSettle();

    final title = t.getTopLeft(find.text(window.app.title)).dx;
    expect(t.getTopRight(findTooltip('Back')).dx, lessThan(title));
    final shot = t.getRect(findTooltip('Screenshot'));
    final menu = t.getRect(findTooltip('Window menu'));
    expect(menu.left - shot.right, 8, reason: 'a gap between the groups');
    expect(findTooltip('Move to phone'), findsNothing);

    await t.tap(findTooltip('Window menu'));
    await t.pumpAndSettle();
    final moved = find.text('Move to phone');
    expect(moved, findsOneWidget);
    expect(
      t.getTopLeft(moved).dy,
      lessThan(t.getTopLeft(find.text('Minimize')).dy),
    );
    await t.tap(moved);
    await t.pumpAndSettle();
    expect(pressed, ['Move to phone']);
  });

  testWidgets('the close button is as far from the window\'s top as from '
      'its right, and its corners nest in the window\'s', (t) async {
    for (final radius in DesktopLook.radii) {
      prefs.cornerRadius = radius;
      final window = await start(t);
      programs.surface!.frameless.value = false;
      await t.pumpAndSettle();
      final close = t.getRect(findTooltip('Close'));
      final bounds = window.bounds;
      final top = close.top - bounds.y;
      final right = bounds.x + bounds.width - close.right;
      expect(top, right, reason: 'radius $radius');
      final button = t.widget<DesktopIconButton>(
        find.ancestor(
          of: findTooltip('Close'),
          matching: find.byType(DesktopIconButton),
        ),
      );
      expect(
        button.radius,
        (radius - top).clamp(6.0, close.height / 2),
        reason: 'radius $radius',
      );
      controller.close(window.id);
      await t.pumpAndSettle();
    }
  });
}
