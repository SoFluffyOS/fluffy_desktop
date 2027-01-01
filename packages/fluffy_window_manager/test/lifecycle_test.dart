import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _editor = AppId('editor');
const _files = AppId('files');

class _Catalog implements ApplicationProvider {
  @override
  Iterable<Application> get applications => const [
    Application(_editor, 'Editor', multiple: true),
    Application(_files, 'Files'),
  ];
  final pending = <WindowId, Completer<WindowSurface>>{};
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) {
    final completer = Completer<WindowSurface>();
    pending[window] = completer;
    return completer.future;
  }
}

void main() {
  late _Catalog apps;
  late MemoryLayoutStore store;
  late DesktopController desktop;
  setUp(() {
    apps = _Catalog();
    store = MemoryLayoutStore();
    desktop = DesktopController(apps, store: store);
  });
  tearDown(() => desktop.dispose());

  testWidgets('an unsupported layout cannot disturb the active app', (t) async {
    final original = desktop.open(_editor)!;
    store.write(
      LayoutRecord.encode(const [
        LayoutRecord(
          AppId('old'),
          Bounds(3, 6, 500, 300),
          Placement.left,
          false,
        ),
      ]),
    );
    expect(desktop.readLayout(), isEmpty);
    expect(desktop.restoreLayout(), isFalse);
    expect(desktop.active?.id, original);
    expect(desktop.windows, hasLength(1));
  });

  testWidgets('stack order changes never swap the geometry of living editors', (
    tester,
  ) async {
    final one = desktop.open(_editor)!;
    final two = desktop.open(_editor)!;
    final a = desktop.getWindow(one)!;
    final b = desktop.getWindow(two)!;
    desktop.place(one, Placement.bottomLeft);
    desktop.maximize(one);
    desktop.minimize(two);
    desktop.saveLayout();
    desktop.activate(two);
    desktop.place(two, Placement.right);
    desktop.restoreLayout();
    expect(a.placement, Placement.maximized);
    expect(b.minimized, isTrue);
    expect(b.placement, Placement.floating);
    desktop.restore(one);
    expect(a.placement, Placement.bottomLeft);
    expect(desktop.active, a);
    expect(desktop.windows.length, 2);
    desktop.close(one);
    final extra = desktop.open(_editor)!;
    desktop.restoreLayout();
    expect(desktop.windows.length, 3);
    expect(desktop.getWindow(extra)?.placement, Placement.floating);
    desktop.restoreLayout();
    expect(desktop.windows.length, 3);
  });

  testWidgets(
    'invalid apps, duplicates and hidden singletons in a saved layout',
    (tester) async {
      final files = desktop.open(_files)!;
      expect(desktop.open(const AppId('absent')), isNull);
      store.write(
        LayoutRecord.encode([
          for (final app in [_files, const AppId('absent'), _files])
            LayoutRecord(
              app,
              const Bounds(800, 800, 400, 300),
              Placement.floating,
              true,
            ),
        ]),
      );
      desktop.viewport(const Size(140, 100));
      desktop.restoreLayout();
      expect(desktop.windows.single.minimized, isTrue);
      expect(desktop.windows.single.bounds, const Bounds(0, 0, 140, 100));
      expect(desktop.open(_files), files);
      expect(desktop.active?.id, files);
      expect(apps.pending.length, 1);
    },
  );

  testWidgets(
    'activity is gated by the desktop, window visibility and stacking',
    (tester) async {
      final id = desktop.open(_editor)!;
      final history = <String>[];
      apps.pending[id]!.complete(
        WindowSurface(
          const SizedBox(),
          onVisibility: (v) => history.add('visible $v'),
          onFocus: (v) => history.add('focused $v'),
          onDispose: () => history.add('released'),
        ),
      );
      await tester.pump();
      desktop.setSurfaceActivity(visible: true, focused: false);
      desktop.setSurfaceActivity(visible: false, focused: false);
      desktop.setSurfaceActivity(visible: true, focused: true);
      desktop.minimize(id);
      desktop.minimize(id);
      desktop.restore(id);
      desktop.activate(id);
      desktop.close(id);
      desktop.close(id);
      expect(history, [
        for (var i = 0; i < 3; i++) ...[
          'visible true',
          'focused true',
          'focused false',
          'visible false',
        ],
        'released',
      ]);
    },
  );

  testWidgets('a window another covers all of stops drawing, as a minimized '
      'one does, and starts again once any of it shows', (tester) async {
    desktop.viewport(const Size(1200, 800));
    final behind = desktop.open(_editor)!;
    final front = desktop.open(_editor)!;
    final history = <bool>[];
    apps.pending[behind]!.complete(
      WindowSurface(const SizedBox(), onVisibility: history.add),
    );
    apps.pending[front]!.complete(WindowSurface(const SizedBox()));
    await tester.pump();
    desktop.fit(behind, const Size(500, 400));
    desktop.fit(front, const Size(300, 200));
    expect(history, [true]);

    desktop.maximize(front);
    expect(history, [true, false]);
    desktop.restore(front);
    expect(history, [true, false, true]);

    // A floating window grown over it, then shrunk again.
    desktop.fit(front, const Size(1200, 800));
    expect(history, [true, false, true, false]);
    desktop.fit(front, const Size(300, 200));
    expect(history, [true, false, true, false, true]);

    // Brought to the front, it shows whatever covered it.
    desktop.maximize(front);
    desktop.activate(behind);
    expect(history.last, isTrue);

    // Its dialog may cover it while it has the keyboard.
    desktop
      ..belong(front, to: behind)
      ..activate(front);
    expect(history.last, isFalse);
    desktop.activate(behind);
    expect(desktop.windows.last.id, front);
    expect(history.last, isTrue);
  });

  testWidgets('relaunch gives the same window new content from its app', (
    tester,
  ) async {
    final id = desktop.open(_files)!;
    var released = 0;
    apps.pending[id]!.complete(
      WindowSurface(const SizedBox(), onDispose: () => released++),
    );
    await tester.pump();
    final before = desktop.getWindow(id)!.bounds;

    desktop.relaunch(id);
    expect(released, 1, reason: 'the old content goes at once');
    expect(desktop.getWindow(id)?.surface, isNull);
    final next = WindowSurface(const SizedBox());
    apps.pending[id]!.complete(next);
    await tester.pump();

    expect(desktop.windows.single.id, id);
    expect(desktop.getWindow(id)?.surface, same(next));
    expect(desktop.getWindow(id)?.bounds, before);
  });

  testWidgets(
    'close during retry and disconnect during another launch dispose both late views',
    (tester) async {
      final first = desktop.open(_files)!;
      apps.pending[first]!.completeError(const ResourceUnavailable.denied());
      await tester.pump();
      expect(desktop.active?.failure, isA<ResourceUnavailable>());
      desktop.retry(first);
      final retry = apps.pending[first]!;
      desktop.retry(first);
      expect(apps.pending[first], same(retry));
      desktop.close(first);
      final second = desktop.open(_editor)!;
      desktop.saveLayout();
      desktop.setAccess(Access.disconnected);
      desktop.saveLayout();
      expect(desktop.open(_files), isNull);
      desktop.setAccess(Access.available);
      desktop.restoreLayout();
      final restored = desktop.active!;
      expect(restored.id, isNot(second));
      var releases = 0;
      for (final result in [retry, apps.pending[second]!]) {
        result.complete(
          WindowSurface(const SizedBox(), onDispose: () => releases++),
        );
      }
      await tester.pump();
      expect(releases, 2);
      expect(desktop.windows.single, restored);
      expect(restored.surface, isNull);
      desktop.dispose();
      apps.pending[restored.id]!.complete(
        WindowSurface(const SizedBox(), onDispose: () => releases++),
      );
      await tester.pump();
      expect(releases, 3);
      expect(desktop.open(_editor), isNull);
    },
  );

  testWidgets('moving a window with the IME open preserves its normal height', (
    t,
  ) async {
    desktop.viewport(const Size(844, 620));
    final id = desktop.open(_editor)!;
    final original = desktop.active!.bounds;
    desktop.viewport(const Size(844, 280), transient: true);
    expect(desktop.active!.bounds.height, 280);
    expect(desktop.workArea, (width: 844.0, height: 280.0));
    expect(desktop.fullWorkArea, (width: 844.0, height: 620.0));
    desktop.move(id, const Offset(40, 0));
    desktop.resize(id, 1, 0, const Offset(12, 0));
    desktop.saveLayout();
    final saved = LayoutRecord.decode(store.read()).single.bounds;
    expect(saved.height, original.height);
    expect(saved.y, original.y);
    desktop.viewport(const Size(844, 620));
    expect(desktop.active!.bounds, saved);
    expect(saved.x, original.x + 40);
    expect(saved.width, original.width + 12);
  });

  testWidgets('tearing off preserves the grab point and floating size', (
    tester,
  ) async {
    desktop.viewport(const Size(1200, 720));
    final id = desktop.open(_files)!;
    desktop.maximize(id);
    desktop.dragTo(id, const Offset(660, 98), fraction: .5, captionY: 18);
    expect(desktop.active!.placement, Placement.floating);
    expect(desktop.active!.bounds, const Bounds(360, 80, 600, 440));
    desktop.viewport(const Size(280, 90));
    expect(desktop.active!.bounds, const Bounds(0, 0, 280, 90));
    desktop.viewport(const Size(1200, 720));
    expect(desktop.active!.bounds, const Bounds(360, 80, 600, 440));
  });

  testWidgets(
    'a failing host callback cannot strand a launch or leak another view',
    (t) async {
      desktop.dispose();
      var observerReady = false;
      desktop = DesktopController(
        apps,
        onEvent: (event) {
          if (!observerReady) throw StateError('Observer failed');
        },
      );
      final first = desktop.open(_files)!;
      expect(t.takeException(), isA<StateError>());
      observerReady = true;
      final second = desktop.open(_editor)!;
      final released = <WindowId>[];
      for (final id in [first, second]) {
        apps.pending[id]!.complete(
          WindowSurface(
            const SizedBox(),
            onDispose: () {
              released.add(id);
              if (id == first) throw StateError('Release failed');
            },
          ),
        );
      }
      await t.pump();
      expect(desktop.getWindow(first)?.surface, isNotNull);
      desktop.setAccess(Access.disconnected);
      expect(t.takeException(), isA<StateError>());
      expect(desktop.windows, isEmpty);
      desktop.dispose();
      expect(released, [first, second]);
    },
  );

  testWidgets('hidden views receive just the latest size when revealed', (
    t,
  ) async {
    final sizes = <Size>[];
    final view = WindowSurface(
      const SizedBox(),
      onSize: (size, _) => sizes.add(size),
    );
    addTearDown(view.dispose);
    view.setActivity(visible: true, focused: true);
    view.resize(const Size.square(200), 1);
    view.resize(const Size.square(210), 1);
    view.setActivity(visible: false, focused: false);
    await t.pump(const Duration(milliseconds: 100));
    view.resize(const Size.square(220), 1, finalSize: true);
    view.resize(const Size.square(230), 1);
    await t.pump(const Duration(milliseconds: 100));
    expect(sizes, [const Size.square(200)]);
    view.setActivity(visible: true, focused: false);
    expect(sizes, [const Size.square(200), const Size.square(230)]);
    view.resize(const Size.square(240), 2);
    view.dispose();
    await t.pump(const Duration(milliseconds: 100));
    expect(sizes.length, 2);
  });

  testWidgets('continuous resize is throttled, flushed and de-duplicated', (
    tester,
  ) async {
    final history = <(Size, double)>[];
    final surface = WindowSurface(
      const SizedBox(),
      onSize: (size, dpr) => history.add((size, dpr)),
    );
    addTearDown(surface.dispose);
    for (var i = 0; i < 8; i++) {
      surface.resize(Size.square(100 + i.toDouble()), 1.25);
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(history.length, 2);
    expect(history.last, (const Size.square(104), 1.25));
    await tester.pump(const Duration(milliseconds: 20));
    expect(history.length, 3);
    expect(history.last, (const Size.square(107), 1.25));
    surface.resize(const Size.square(107), 1.5);
    surface.flushSize();
    surface.resize(const Size.square(107), 1.5, finalSize: true);
    await tester.pump(const Duration(milliseconds: 120));
    expect(history.length, 4);
    expect(history.last, (const Size.square(107), 1.5));
  });
}
