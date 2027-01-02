import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart'
    show PointerDeviceKind, PointerScrollEvent;
import 'package:flutter/rendering.dart' show SemanticsNode;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:flutter/widgets.dart';

import 'support.dart';

const notes = AppId('notes');
const files = AppId('files');
const options = AppId('options');

class _Full implements ExplainedFailure {
  const _Full();

  @override
  String get title => 'Pixel can\'t send more apps at once';

  @override
  String get detail => 'Close one of its windows to open Maps.';
}

class Apps implements ApplicationProvider {
  /// The next launches fail with this, until it is cleared.
  Object? failWith;

  @override
  Iterable<Application> applications = const [
    Application(notes, 'Notes', multiple: true),
    Application(files, 'Files'),
    Application(options, 'Preferences'),
  ];
  final focus = <WindowId, bool>{};
  final visibility = <WindowId, bool>{};
  final updates = <Size>[];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async {
    if (failWith case final error?) {
      throw error;
    }

    return WindowSurface(
      app == notes ? const InputText() : Text('Content ${window.value}'),
      onFocus: (v) => focus[window] = v,
      onVisibility: (v) => visibility[window] = v,
      onSize: (size, _) => updates.add(size),
    );
  }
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
  Future<void> start(
    WidgetTester t, {
    bool snap = true,
    bool visible = true,
    double scale = 1,
    Size size = const Size(800, 600),
  }) async {
    await t.pumpWidget(
      DesktopApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(scale),
          ),
          child: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            settingsId: options,
            allowSnap: snap,
            visible: visible,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets('a launch that says why it failed shows why, and Retry '
      'tries again', (t) async {
    apps.failWith = const _Full();
    await start(t);

    controller.open(files);
    await t.pumpAndSettle();

    expect(find.text('Pixel can\'t send more apps at once'), findsOne);
    expect(find.text('Close one of its windows to open Maps.'), findsOne);

    apps.failWith = null;
    await t.tap(find.text('Retry'));
    await t.pumpAndSettle();
    expect(find.text('Pixel can\'t send more apps at once'), findsNothing);
    expect(find.textContaining('Content'), findsOne);
  });

  /// The title bar's height on the window last given a size, from what its
  /// content was told it has.
  Future<double> captionOf(WidgetTester t) async {
    controller.open(files);
    await t.pumpAndSettle();
    final window = controller.windows.last;
    return window.bounds.height -
        apps.updates.last.height -
        DesktopLook.defaultSpacing;
  }

  testWidgets('the dock\'s launcher names the keys that open it', (t) async {
    await start(t);
    final keys = prefs.keymap.label(DesktopCommand.launcher);
    expect(keys, isNotNull);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is FluffyTooltip &&
            w.message == 'Launcher (${keys?.replaceAll(' + ', '+')})',
      ),
      findsOne,
    );
  });

  testWidgets('a click in the top-right corner closes a maximized window, '
      'not a floating one', (t) async {
    await start(t);
    controller.open(files);
    await t.pumpAndSettle();
    final window = controller.windows.single;
    // Floating, the corner is the desktop's.
    await t.tapAt(const Offset(799, 1));
    await t.pumpAndSettle();
    expect(controller.windows, hasLength(1));

    controller.maximize(window.id);
    await t.pumpAndSettle();
    await t.tapAt(const Offset(799, 1));
    await t.pumpAndSettle();
    expect(controller.windows, isEmpty);
  });

  testWidgets('Touch mode gives a computer finger-sized title bars', (t) async {
    prefs.touchMode = true;
    await start(t);
    expect(await captionOf(t), 44);
  });

  testWidgets('a small window on a computer keeps mouse sizes', (t) async {
    await start(t, size: const Size(700, 500));
    expect(await captionOf(t), DesktopStyle.captionHeight);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('a phone\'s small screen is finger-sized', (t) async {
    await start(t, size: const Size(700, 500));
    final scope = t.widget<FluffyDensityScope>(
      find.byType(FluffyDensityScope).first,
    );
    expect(scope.density, FluffyDensity.compactTouch);
  });

  Future<void> tap(WidgetTester t, Finder finder) async {
    await t.tap(finder);
    await t.pumpAndSettle();
  }

  Future<void> hold(WidgetTester t) async {
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
  }

  Future<void> release(WidgetTester t) async {
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
  }

  test('a theme is kept by name, and an older snapshot\'s dark switch '
      'still counts', () {
    prefs.theme = DesktopTheme.automatic;
    final again = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(again.dispose);
    expect(again.theme, DesktopTheme.automatic);
    final older = DesktopPreferences(
      theme: DesktopTheme.automatic,
      snapshot: '{"version":1,"dark":false}',
    );
    addTearDown(older.dispose);
    expect(older.theme, DesktopTheme.light);
    expect(DesktopPreferences(dark: false).theme, DesktopTheme.light);
  });

  testWidgets('an automatic theme follows the system\'s, and a chosen one '
      'stays', (t) async {
    final automatic = DesktopPreferences(theme: DesktopTheme.automatic);
    addTearDown(automatic.dispose);
    Future<void> show(Brightness system) async {
      await t.pumpWidget(
        DesktopApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(800, 600),
              platformBrightness: system,
            ),
            child: FluffyDesktop(
              controller: controller,
              preferences: automatic,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
    }

    Brightness shown() {
      final inside = t.element(find.byType(DesktopLookScope));
      final brightness = FluffyTheme.of(inside).brightness;
      // Windows' glass goes by this one.
      expect(MediaQuery.platformBrightnessOf(inside), brightness);
      return brightness;
    }

    await show(Brightness.light);
    expect(shown(), Brightness.light);
    expect(automatic.dark, isFalse);
    await show(Brightness.dark);
    expect(shown(), Brightness.dark);
    automatic.theme = DesktopTheme.light;
    await t.pumpAndSettle();
    expect(shown(), Brightness.light);
    await show(Brightness.dark);
    expect(shown(), Brightness.light, reason: 'the person chose light');
  });

  test(
    'preferences keep a validated keymap, layout separate and hosts isolated',
    () {
      prefs.dark = false;
      prefs.accent = DesktopAccent.honey;
      prefs.wallpaper = DesktopWallpaper.dusk;
      prefs.keymap.profile = ShortcutProfile.navigation;
      prefs.keymap.unbind(DesktopCommand.close);
      prefs.dockBehavior = DockBehavior.hide;
      prefs.dockEdge = DockEdge.left;
      prefs.dockSize = 48;
      prefs.dockedSize = 20;
      expect(prefs.indicator, 4, reason: 'a dot by default');
      prefs.indicator = 99;
      expect(prefs.indicator, 20);
      prefs.indicator = 14;
      expect(prefs.language, 'system', reason: 'follows the system');
      prefs.language = 'xx';
      expect(prefs.language, 'system', reason: 'only shipped languages');
      prefs.language = 'vi-VN';
      expect(prefs.language, 'vi');
      prefs.dockedStyle = DockedStyle.full;
      prefs.dockActiveOnly = true;
      prefs.dockMagnify = true;
      prefs.restoreOnStart = true;
      prefs.pin(notes, pinned: false);
      final encoded = prefs.encode();
      expect(encoded, isNot(contains('"bounds"')));
      final loaded = DesktopPreferences(snapshot: encoded);
      addTearDown(loaded.dispose);
      expect(loaded.dark, isFalse);
      expect(loaded.accent, DesktopAccent.honey);
      expect(loaded.wallpaper, DesktopWallpaper.dusk);
      expect(loaded.keymap.profile, ShortcutProfile.navigation);
      expect(loaded.keymap.binding(DesktopCommand.close), isNull);
      expect(loaded.dockBehavior, DockBehavior.hide);
      expect(loaded.dockEdge, DockEdge.left);
      expect(loaded.dockSize, 48);
      expect(loaded.dockedSize, 20);
      expect(loaded.indicator, 14);
      expect(loaded.language, 'vi');
      expect(loaded.dockedStyle, DockedStyle.full);
      expect(loaded.dockActiveOnly, isTrue);
      expect(loaded.dockMagnify, isTrue);
      expect(loaded.restoreOnStart, isTrue);
      expect(loaded.isPinned(notes), isFalse);
      loaded.pin(notes, pinned: true);
      expect(prefs.isPinned(notes), isFalse);
      for (final invalid in [
        'bad',
        '[]',
        '{"version":2,"dark":false}',
        '{"version":1,"dark":2,"unpinned":[11]}',
      ]) {
        final clean = DesktopPreferences(snapshot: invalid);
        expect(clean.dark, isTrue);
        expect(clean.isPinned(notes), isTrue);
        clean.dispose();
      }
    },
  );

  testWidgets('assistive technology can open the desktop menu', (t) async {
    await start(t);
    final menu = find.semantics.byLabel('Desktop menu');
    expect(menu, findsOneWidget);
    t.semantics.tap(menu);
    await t.pumpAndSettle();
    expect(find.text('Show launcher'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    controller.setAccess(Access.disconnected);
    await t.pumpAndSettle();
    expect(menu, findsNothing);
  });

  testWidgets('dock actions announce their window, selection and next action', (
    t,
  ) async {
    await start(t);
    void check(String name, String action, {bool selected = false}) {
      expect(
        t.getSemantics(findTooltip(name)),
        isSemantics(
          label: name,
          hint: action,
          isButton: true,
          hasTapAction: true,
          hasLongPressAction: true,
          isSelected: selected,
        ),
      );
    }

    check('Open Notes', 'Launch');
    await tap(t, findTooltip('Open Notes'));
    check('Notes · 1', 'Minimize', selected: true);
    controller.open(notes);
    await t.pumpAndSettle();
    check('Notes · 1', 'Activate');
    check('Notes · 2', 'Minimize', selected: true);
    await tap(t, findTooltip('Notes · 2'));
    check('Notes · 2', 'Restore');
    await tap(t, findTooltip('Launcher'));
    check('Notes · 1', 'Activate', selected: true);
  });

  testWidgets('a screen reader switches windows from the dock and opens '
      'the dock\'s and the launcher\'s menus, on the control it reads', (
    t,
  ) async {
    await start(t);
    controller.open(notes);
    controller.open(files);
    await t.pumpAndSettle();
    // Where a screen reader stops: a node not folded into another. A
    // tap or long press goes to that one.
    FinderBase<SemanticsNode> spoken(String label) =>
        find.semantics.byPredicate(
          (node) =>
              !node.isMergedIntoParent &&
              node.getSemanticsData().label == label,
        );

    expect(spoken('Notes · 1'), findsOne);
    expect(controller.active?.app.id, files);
    t.semantics.tap(spoken('Notes · 1'));
    await t.pumpAndSettle();
    expect(controller.active?.app.id, notes);

    t.semantics.longPress(spoken('Notes · 1'));
    await t.pumpAndSettle();
    expect(find.text('Unpin from dock'), findsOne);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();

    await tap(t, findTooltip('Launcher'));
    expect(find.text('Unpin from dock'), findsNothing);
    t.semantics.longPress(spoken('Preferences'));
    await t.pumpAndSettle();
    expect(find.text('Unpin from dock'), findsOne);
  });

  testWidgets('an app\'s windows are numbered among its own, reusing the '
      'number a closed one had', (t) async {
    controller.open(files);
    final first = controller.open(notes)!;
    controller.open(notes);
    await start(t);
    expect(findTooltip('Notes · 1'), findsOneWidget);
    expect(findTooltip('Notes · 2'), findsOneWidget);
    expect(find.text('2'), findsOneWidget, reason: 'the badge');
    controller.close(first);
    controller.open(notes);
    await t.pumpAndSettle();
    expect(findTooltip('Notes · 1'), findsOneWidget);
    expect(findTooltip('Notes · 2'), findsOneWidget);
    expect(findTooltip('Notes · 4'), findsNothing);
  });

  testWidgets('the dock switches accessible controls to the front window', (
    t,
  ) async {
    await start(t);
    final first = controller.open(files)!;
    final second = controller.open(options)!;
    await t.pumpAndSettle();
    final close = find.semantics.byLabel('Close');
    final firstContent = find.semantics.byLabel('Content ${first.value}');
    final secondContent = find.semantics.byLabel('Content ${second.value}');

    expect(close, findsOneWidget);
    expect(firstContent, findsNothing);
    expect(secondContent, findsOneWidget);
    // No pointer down is sent by assistive technology.
    t.semantics.tap(find.semantics.byLabel('Files · ${first.value}'));
    await t.pumpAndSettle();
    expect(controller.active?.id, first);
    expect(firstContent, findsOneWidget);
    expect(secondContent, findsNothing);
    t.semantics.tap(close);
    await t.pumpAndSettle();
    expect(controller.active?.id, second);
    expect(secondContent, findsOneWidget);
    expect(close, findsOneWidget);
  });

  testWidgets('a Ctrl-only cycle keeps its order until Ctrl is released', (
    t,
  ) async {
    prefs.keymap.unbind(DesktopCommand.settings);
    expect(prefs.keymap.assign(DesktopCommand.cycle, 'ctrl+,'), isTrue);
    final first = controller.open(notes)!;
    controller.open(files);
    final third = controller.open(options)!;
    await start(t);

    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.comma);
    await t.pumpAndSettle();
    expect(controller.active?.id, third, reason: 'nothing moves until release');
    expect(switcher, findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.comma);
    await t.pumpAndSettle();
    expect(controller.active?.id, third);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(switcher, findsNothing);
    expect(controller.active?.id, first);
    expect(controller.active!.focus.hasFocus, isTrue);
  });

  testWidgets('initial windows use the actual work area once per controller', (
    t,
  ) async {
    final calls = <DesktopController>[];
    final other = DesktopController(apps);
    addTearDown(other.dispose);
    Future<void> build(DesktopController desktop) async {
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: desktop,
            onReady: (value) {
              calls.add(value);
              value.openWorkspace(notes, companion: files);
            },
          ),
        ),
      );
      await t.pumpAndSettle();
    }

    await t.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await build(controller);
    expect(controller.windows.first.bounds, const Bounds(16, 16, 696, 840));
    expect(controller.active!.bounds, const Bounds(728, 16, 696, 840));
    await t.binding.setSurfaceSize(const Size(400, 800));
    await build(controller);
    expect(calls, [controller]);
    await build(other);
    expect(calls, [controller, other]);
    expect(other.windows.single.bounds, const Bounds(8, 8, 384, 744));
    other.open(files);
    expect(other.active!.bounds, const Bounds(8, 8, 384, 744));
  });

  testWidgets(
    'system back dismisses overlays before minimizing an active app',
    (t) async {
      final id = controller.open(notes)!;
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            minimizeOnBack: true,
          ),
        ),
      );
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText), 'Keep me');
      await tap(t, findTooltip('Launcher'));
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(find.text('Search apps'), findsNothing);
      expect(controller.active?.id, id);
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(controller.active, isNull);
      await tap(t, findTooltip('Notes · 1'));
      expect(find.text('Keep me'), findsOneWidget);
    },
  );

  testWidgets(
    'opening an app while the IME is visible uses the full compact layout after dismissal',
    (t) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = const Size(412, 840);
      addTearDown(t.view.resetDevicePixelRatio);
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetViewInsets);
      await t.pumpWidget(
        DesktopApp(
          home: KeyedSubtree(
            child: FluffyDesktop(
              controller: controller,
              onReady: (desktop) => desktop.openWorkspace(notes),
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      final normal = controller.active!.bounds;
      await t.enterText(find.byType(EditableText), 'Retained');
      t.view.viewInsets = const FakeViewPadding(bottom: 344);
      await t.pumpAndSettle();
      expect(controller.active!.bounds.height, lessThan(normal.height));
      await tap(t, findTooltip('Open Files'));
      expect(controller.active!.app.id, files);
      expect(controller.active!.bounds.height, lessThan(normal.height));
      expect(controller.active!.record.bounds, normal);
      t.view.resetViewInsets();
      await t.pumpAndSettle();
      expect(controller.active!.bounds, normal);
      expect(find.text('Retained'), findsOneWidget);
    },
  );

  testWidgets(
    'drag previews a corner, snaps on release and lifts back at the grab point',
    (t) async {
      final id = controller.open(notes)!;
      await start(t);
      final draft = controller.getWindow(id)!;
      final normal = draft.bounds;
      final mouse = await t.startGesture(
        t.getCenter(find.text('Notes')),
        kind: PointerDeviceKind.mouse,
      );
      await mouse.moveTo(const Offset(315, 90));
      await t.pump();
      await mouse.moveTo(const Offset(797, 2));
      await t.pump();
      expect(find.text('Top right'), findsOneWidget);
      expect(draft.placement, Placement.floating);
      await mouse.up();
      await t.pumpAndSettle();
      expect(draft.placement, Placement.topRight);
      expect(draft.bounds.x, 400);
      expect(draft.bounds.right, 800);
      expect(draft.bounds.bottom, controller.workArea.height / 2);
      expect(find.text('Top right'), findsNothing);
      await t.drag(find.text('Notes'), const Offset(-137, 63));
      await t.pumpAndSettle();
      expect(draft.placement, Placement.floating);
      expect(draft.bounds.width, normal.width);
      expect(draft.bounds.y, closeTo(63, 2));
    },
  );

  testWidgets('the line between two snapped windows sizes both', (t) async {
    final left = controller.open(files)!, right = controller.open(options)!;
    await start(t);
    controller
      ..place(left, Placement.left)
      ..place(right, Placement.right);
    await t.pumpAndSettle();
    apps.updates.clear();
    await t.dragFrom(
      const Offset(398, 300),
      const Offset(-80, 40),
      kind: PointerDeviceKind.mouse,
    );
    await t.pumpAndSettle();
    expect(controller.getWindow(left)!.bounds.width, 320);
    expect(controller.getWindow(right)!.bounds.x, 320);
    expect(controller.getWindow(right)!.placement, Placement.right);
    // Both programs hear of it.
    final widths = apps.updates.map((size) => size.width);
    expect(widths.any((width) => width < 320), isTrue);
    expect(widths.any((width) => width > 420), isTrue);
  });

  testWidgets('a wide desktop takes windows in thirds', (t) async {
    final id = controller.open(notes)!;
    t.view
      ..physicalSize = const Size(1200, 700)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await start(t, size: const Size(1200, 700));
    final mouse = await t.startGesture(
      t.getCenter(find.text('Notes')),
      kind: PointerDeviceKind.mouse,
    );
    await mouse.moveTo(const Offset(500, 300));
    await t.pump();
    await mouse.moveTo(Offset(600, controller.workArea.height - 2));
    await t.pump();
    expect(find.text('Middle third'), findsOne);
    await mouse.up();
    await t.pumpAndSettle();
    expect(controller.getWindow(id)!.bounds.x, 400);
    expect(controller.getWindow(id)!.bounds.width, 400);

    await hold(t);
    await t.sendKeyEvent(LogicalKeyboardKey.digit6);
    await release(t);
    expect(controller.getWindow(id)!.placement, Placement.rightThird);
  });

  testWidgets(
    'resize delivers a final logical size and protects editor selection',
    (t) async {
      final id = controller.open(notes)!;
      await start(t);
      final window = controller.getWindow(id)!;
      await t.enterText(find.byType(EditableText), 'select this text');
      final editable = t.widget<EditableText>(find.byType(EditableText));
      const selection = TextSelection(baseOffset: 1, extentOffset: 7);
      editable.controller.selection = selection;
      await t.pumpAndSettle();
      final rect = window.bounds;
      final gesture = await t.startGesture(
        Offset(rect.right - 2, rect.bottom - 2),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(-60, -30));
      await t.pump();
      await gesture.moveBy(const Offset(-22, -25));
      await gesture.up();
      await t.pump();
      expect(window.bounds.width, lessThan(rect.width));
      expect(window.bounds.height, lessThan(rect.height));
      expect(
        apps.updates.last,
        // The content's island, the gap in from the window's edges.
        Size(
          window.bounds.width - DesktopLook.defaultSpacing * 2,
          window.bounds.height -
              DesktopStyle.captionHeight -
              DesktopLook.defaultSpacing,
        ),
      );
      expect(editable.controller.selection, selection);
      expect(editable.focusNode.hasFocus, isTrue);
    },
  );

  testWidgets(
    'held switcher traverses all windows, Escape restores and release commits',
    (t) async {
      final a = controller.open(notes)!;
      final b = controller.open(notes)!;
      final c = controller.open(files)!;
      await start(t);
      await hold(t);
      await t.sendKeyEvent(LogicalKeyboardKey.keyY);
      await t.pumpAndSettle();
      expect(controller.active?.id, c, reason: 'nothing moves until release');
      expect(switcher, findsOneWidget);
      expect(find.text('Notes · ${a.value}'), findsOneWidget);
      expect(find.text('Notes · ${b.value}'), findsOneWidget);
      expect(apps.focus.values.any((v) => v), isFalse);
      await t.sendKeyEvent(LogicalKeyboardKey.keyY);
      await t.pumpAndSettle();
      expect(controller.active?.id, c);
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await release(t);
      expect(controller.active?.id, c);
      expect(switcher, findsNothing);
      await hold(t);
      await t.sendKeyEvent(LogicalKeyboardKey.keyE);
      await release(t);
      expect(controller.active?.id, isNot(c));
      expect(apps.focus[controller.active?.id], isTrue);
    },
  );

  testWidgets('the switcher brings back a minimized window, and holding '
      'Alt alone keeps it open as on a Mac', (t) async {
    expect(prefs.keymap.assign(DesktopCommand.cycle, 'alt+f1'), isTrue);
    final hidden = controller.open(notes)!;
    final front = controller.open(files)!;
    controller.minimize(hidden);
    await start(t);
    expect(controller.active?.id, front);

    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.f1);
    await t.pumpAndSettle();
    expect(switcher, findsOneWidget);
    expect(controller.getWindow(hidden)!.minimized, isTrue);
    await t.sendKeyEvent(LogicalKeyboardKey.f1);
    await t.pumpAndSettle();
    expect(switcher, findsOneWidget, reason: 'F1 went up, Alt is still held');
    await t.sendKeyEvent(LogicalKeyboardKey.f1);
    await t.pumpAndSettle();
    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.pumpAndSettle();
    expect(controller.active?.id, hidden);
    expect(controller.getWindow(hidden)!.minimized, isFalse);
  });

  testWidgets('arrows move the switch, Enter chooses, and Delete closes the '
      'chosen window', (t) async {
    final a = controller.open(notes)!;
    final b = controller.open(notes)!;
    final c = controller.open(files)!;
    await start(t);
    await hold(t);
    await t.sendKeyEvent(LogicalKeyboardKey.keyY);
    await t.pumpAndSettle();
    await t.sendKeyEvent(LogicalKeyboardKey.delete);
    await t.pumpAndSettle();
    expect(controller.getWindow(b), isNull);
    expect(switcher, findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await t.pumpAndSettle();
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.pumpAndSettle();
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    await t.pumpAndSettle();
    expect(switcher, findsNothing);
    expect(controller.active?.id, a);
    expect(controller.getWindow(c), isNotNull);
    await release(t);
  });

  testWidgets('the host can run commands as their shortcuts do', (t) async {
    final first = controller.open(notes)!;
    final second = controller.open(notes)!;
    await start(t);
    expect(controller.active?.id, second);
    controller.runCommand(DesktopCommand.cycle);
    await t.pumpAndSettle();
    expect(controller.active?.id, first);
    expect(find.text('Search apps'), findsNothing);
    controller.runCommand(DesktopCommand.launcher);
    await t.pumpAndSettle();
    expect(find.text('Search apps'), findsOneWidget);
    controller.runCommand(DesktopCommand.launcher);
    await t.pumpAndSettle();
    controller.runCommand(DesktopCommand.close);
    await t.pumpAndSettle();
    expect(controller.windows, hasLength(1));
  });

  testWidgets('launcher, visibility and access gate focus and stale overlays', (
    t,
  ) async {
    final id = controller.open(notes)!;
    await start(t);
    await t.tap(find.byType(EditableText));
    await t.pumpAndSettle();
    expect(apps.focus[id], isTrue);
    await tap(t, findTooltip('Launcher'));
    expect(apps.focus[id], isFalse);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(apps.focus[id], isTrue);
    await start(t, visible: false);
    expect(apps.visibility[id], isFalse);
    expect(apps.focus[id], isFalse);
    await start(t);
    expect(apps.visibility[id], isTrue);
    await tap(t, findTooltip('Launcher'));
    controller.setAccess(Access.disconnected);
    await t.pumpAndSettle();
    controller.setAccess(Access.available);
    await t.pumpAndSettle();
    expect(find.text('Search apps'), findsNothing);
    expect(controller.windows, isEmpty);
    final reopened = controller.open(notes)!;
    await t.pumpAndSettle();
    expect(apps.focus[reopened], isTrue);
  });

  testWidgets('a mouse wheel can reach every dock icon in a crowded desktop', (
    t,
  ) async {
    for (var i = 0; i < 40; i++) {
      controller.open(notes);
    }
    await start(t);
    final first = findTooltip('Notes · 1').hitTestable();
    final last = findTooltip('Notes · 40').hitTestable();
    expect(first, findsNothing);
    expect(last, findsOneWidget);
    await t.sendEventToBinding(
      PointerScrollEvent(
        position: t.getCenter(last),
        scrollDelta: const Offset(0, -900),
      ),
    );
    await t.pumpAndSettle();
    expect(first, findsOneWidget);
    expect(last, findsNothing);
    await tap(t, first);
    expect(controller.active?.id.value, 1);
  });

  testWidgets(
    'a host supplies a launcher, tray, wallpaper and access message',
    (t) async {
      await t.pumpWidget(
        DesktopApp(
          home: FluffyDesktop(
            controller: controller,
            preferences: prefs,
            showClock: false,
            wallpaper: const Text('Custom background'),
            systemTrayBuilder: (context) => const Text('Guest'),
            launcherBuilder: (context, launch) => Button(
              variant: ButtonVariant.ghost,
              onPressed: () => launch(files),
              label: 'Browse samples',
            ),
            accessBuilder: (context, access) => Text('Guest ${access.name}'),
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Guest'), findsOneWidget);
      expect(find.text('Custom background'), findsOneWidget);
      await tap(t, findTooltip('Launcher'));
      expect(find.text('Search apps'), findsNothing);
      await tap(t, find.text('Browse samples'));
      expect(find.text('Browse samples'), findsNothing);
      expect(controller.active?.app.id, files);
      controller.setAccess(Access.denied);
      await t.pumpAndSettle();
      expect(find.text('Guest denied'), findsOneWidget);
      expect(findTooltip('Launcher'), findsNothing);
    },
  );

  testWidgets('backend focus and visibility follow the host app lifecycle', (
    t,
  ) async {
    final id = controller.open(notes)!;
    await start(t);
    await tap(t, find.byType(EditableText));
    expect(apps.focus[id], isTrue);
    final lifecycle = t.binding.handleAppLifecycleStateChanged;
    try {
      lifecycle(AppLifecycleState.inactive);
      expect(apps.focus[id], isFalse);
      expect(apps.visibility[id], isTrue);
      lifecycle(AppLifecycleState.hidden);
      expect(apps.visibility[id], isFalse);
      lifecycle(AppLifecycleState.inactive);
      expect(apps.visibility[id], isTrue);
      expect(apps.focus[id], isFalse);
    } finally {
      lifecycle(AppLifecycleState.resumed);
    }
    await t.pumpAndSettle();
    expect(apps.focus[id], isTrue);
    expect(apps.visibility[id], isTrue);
  });

  testWidgets('unpinning a running app keeps it available until close', (
    t,
  ) async {
    final id = controller.open(notes)!;
    await start(t);
    await t.longPress(findTooltip('Notes · 1'));
    await t.pumpAndSettle();
    await tap(t, find.text('Unpin from dock'));
    expect(prefs.isPinned(notes), isFalse);
    expect(findTooltip('Notes · 1'), findsOneWidget);
    controller.close(id);
    await t.pumpAndSettle();
    expect(findTooltip('Open Notes'), findsNothing);
    await tap(t, findTooltip('Launcher'));
    await t.longPress(find.text('Notes').last);
    await t.pumpAndSettle();
    await tap(t, find.text('Pin to dock'));
    expect(prefs.isPinned(notes), isTrue);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(findTooltip('Open Notes'), findsOneWidget);
  });

  testWidgets('an app that starts out of the dock shows there while open '
      'or once pinned', (t) async {
    const editor = AppId('editor');
    apps.applications = [
      ...apps.applications,
      const Application(editor, 'Editor', pinnedByDefault: false),
    ];
    await start(t);
    expect(findTooltip('Open Editor'), findsNothing);
    final id = controller.open(editor)!;
    await t.pumpAndSettle();
    expect(findTooltip('Editor · 1'), findsOneWidget);
    controller.close(id);
    await t.pumpAndSettle();
    expect(findTooltip('Editor · 1'), findsNothing);
    expect(findTooltip('Open Editor'), findsNothing);

    await tap(t, findTooltip('Launcher'));
    await t.longPress(find.text('Editor').last);
    await t.pumpAndSettle();
    await tap(t, find.text('Pin to dock'));
    expect(prefs.isPinned(editor, byDefault: false), isTrue);
    expect(prefs.isPinned(notes), isTrue, reason: 'others keep theirs');
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(findTooltip('Open Editor'), findsOneWidget);

    final copy = DesktopPreferences(snapshot: prefs.encode());
    expect(copy.isPinned(editor, byDefault: false), isTrue);
    copy
      ..pin(editor, pinned: false)
      ..dispose();
    prefs.apply('{"version":1}');
    expect(
      prefs.isPinned(editor, byDefault: false),
      isTrue,
      reason: 'a snapshot without pins keeps them',
    );
  });

  test('the dock keeps the order the apps were dragged into, and pins an '
      'app dropped among them', () {
    const a = Application(AppId('a'), 'A');
    const b = Application(AppId('b'), 'B');
    const c = Application(AppId('c'), 'C', pinnedByDefault: false);
    const d = Application(AppId('d'), 'D');
    final prefs = DesktopPreferences();
    addTearDown(prefs.dispose);
    expect(prefs.inDockOrder([a, b, d]), [a, b, d]);

    prefs.orderDock(const [AppId('b'), AppId('c'), AppId('a')]);
    expect(prefs.isPinned(c.id, byDefault: false), isTrue);
    expect(prefs.inDockOrder([a, b, c, d]), [
      b,
      c,
      a,
      d,
    ], reason: 'one never placed comes after, as it came');

    final copy = DesktopPreferences(snapshot: prefs.encode());
    addTearDown(copy.dispose);
    expect(copy.inDockOrder([a, b, c, d]), [b, c, a, d]);
    prefs.apply('{"version":1}');
    expect(prefs.inDockOrder([a, b, c, d]), [
      b,
      c,
      a,
      d,
    ], reason: 'a snapshot without an order keeps it');
  });

  testWidgets('an unlisted app shows in the dock while open, but not in '
      'the launcher, and offers no pin', (t) async {
    const dialog = AppId('dialog');
    apps.applications = [
      ...apps.applications,
      const Application(
        dialog,
        'Dialog',
        pinnedByDefault: false,
        listed: false,
      ),
    ];
    await start(t);
    final id = controller.open(dialog)!;
    await t.pumpAndSettle();
    expect(findTooltip('Dialog · 1'), findsOneWidget);

    await t.longPress(findTooltip('Dialog · 1'));
    await t.pumpAndSettle();
    expect(find.text('Minimize'), findsOneWidget);
    expect(find.text('Pin to dock'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();

    controller.close(id);
    await t.pumpAndSettle();
    expect(findTooltip('Dialog · 1'), findsNothing);
    await tap(t, findTooltip('Launcher'));
    expect(find.text('Notes'), findsWidgets);
    expect(find.text('Dialog'), findsNothing);
  });

  testWidgets('an app the host docks itself never shows in the dock, open '
      'or not, but the launcher lists it', (t) async {
    const own = AppId('own');
    apps.applications = [
      ...apps.applications,
      const Application(own, 'Own', docked: false),
    ];
    prefs.pin(own, pinned: true);
    await start(t);
    expect(findTooltip('Own'), findsNothing, reason: 'even pinned');
    controller.open(own);
    await t.pumpAndSettle();
    expect(findTooltip('Own'), findsNothing);
    expect(findTooltip('Own · 1'), findsNothing);
    await tap(t, findTooltip('Launcher'));
    expect(find.text('Own'), findsWidgets);
  });

  testWidgets(
    'a dock that hides gives windows the full viewport and a way back',
    (t) async {
      prefs.dockBehavior = DockBehavior.hide;
      final id = controller.open(files)!;
      await start(t);
      controller.maximize(id);
      await t.pumpAndSettle();
      expect(controller.active?.bounds.height, 600);
      expect(findTooltip('Launcher'), findsNothing);
      expect(
        t.getSemantics(findTooltip('Show dock')),
        isSemantics(
          label: 'Show dock',
          tooltip: '',
          isButton: true,
          hasTapAction: true,
        ),
      );
      await tap(t, findTooltip('Show dock'));
      expect(findTooltip('Launcher'), findsOneWidget);
      await tap(t, findTooltip('Hide dock'));
      expect(findTooltip('Launcher'), findsNothing);
      controller.minimize(id);
      await settleDock(t);
      expect(findTooltip('Launcher'), findsOneWidget);
      // The work area stays the same whether the dock shows or not.
      expect(controller.workArea.height, 600);
    },
  );

  testWidgets('shortcut profile and disabled snapping are respected', (
    t,
  ) async {
    controller.open(files);
    prefs.keymap.profile = ShortcutProfile.navigation;
    await start(t, snap: false);
    await tap(t, findTooltip('Window menu'));
    expect(find.text('Snap left'), findsNothing);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    expect(controller.active?.placement, Placement.floating);
    await t.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.comma);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(controller.active?.app.id, options);
  });

  testWidgets(
    'empty catalogs and small high-contrast layouts have reachable controls',
    (t) async {
      apps.applications = const [];
      await start(t, scale: 1.6);
      await tap(t, findTooltip('Launcher'));
      expect(find.text('No apps available'), findsOneWidget);
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await t.pumpAndSettle();
      apps.applications = Apps().applications;
      for (int i = 0; i < 10; i++) {
        controller.open(notes);
      }
      await t.binding.setSurfaceSize(const Size(250, 245));
      addTearDown(() => t.binding.setSurfaceSize(null));
      await t.pumpAndSettle();
      expect(findTooltip('Close').hitTestable(), findsOneWidget);
      expect(findTooltip('Launcher').hitTestable(), findsOneWidget);
    },
  );
}
