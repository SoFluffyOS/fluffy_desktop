import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class Provider implements ApplicationProvider {
  final pending = Completer<WindowSurface>();
  @override
  Iterable<Application> get applications => const [
    Application(AppId('a'), 'A'),
    Application(AppId('b'), 'B', multiple: true),
    Application(AppId('p'), 'Program', multiple: true, restorable: false),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) => pending.future;
}

class Store implements LayoutStore {
  String? content;
  @override
  String? read() => content;
  @override
  void write(String layout) => content = layout;
}

/// One app, which opens elsewhere while [elsewhere] is set.
class Elsewhere extends Provider {
  bool elsewhere = true;
  int opened = 0;
  @override
  Iterable<Application> get applications => [
    Application(
      const AppId('a'),
      'A',
      onOpen: elsewhere ? () => opened++ : null,
    ),
  ];
}

void main() {
  testWidgets('a window goes to another app where it is', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(1200, 800));
    final first = c.open(const AppId('b'))!, moved = c.open(const AppId('p'))!;
    final window = c.getWindow(moved)!, bounds = window.bounds;

    c.giveTo(moved, const AppId('b'));
    expect(window.app.title, 'B');
    expect(window.bounds, bounds);
    expect(c.active, window);
    expect((c.getWindow(first)!.number, window.number), (1, 2));
    expect(window.record.app, const AppId('b'));
    expect(window.record.slot, isNot(c.getWindow(first)!.record.slot));
    expect(c.recentApps.first, const AppId('b'));

    // An app there isn't leaves it as it was.
    c.giveTo(moved, const AppId('gone'));
    expect(window.app.title, 'B');
  });

  testWidgets('a window kept on top stays in front of the one in use', (
    t,
  ) async {
    final store = Store();
    final c = DesktopController(Provider(), store: store);
    addTearDown(c.dispose);
    c.viewport(const Size(1200, 800));
    final [a, b, video] = [
      for (var i = 0; i < 3; i++) c.open(const AppId('b'))!,
    ];
    List<WindowId> stack() => [for (final window in c.windows) window.id];
    List<WindowId> recent() => [for (final w in c.recentWindows) w.id];

    c
      ..keepOnTop(video, on: true)
      ..activate(a);
    expect(stack(), [b, a, video]);
    expect(c.active!.id, a);
    // Switching goes by use: back to the one before, over the video.
    expect(recent(), [a, video, b]);

    // A new window opens under it, and its dialog comes up over it.
    final dialog = c.open(const AppId('p'))!;
    expect(stack().last, video);
    expect(c.active!.id, dialog);
    c.belong(dialog, to: video);
    expect(stack().last, dialog);
    c.close(dialog);
    expect(c.active!.id, a);

    // Maximized, it would hide the others for good.
    c
      ..maximize(video)
      ..activate(a);
    expect(stack().last, a);
    c
      ..restore(video)
      ..activate(a);
    expect(stack().last, video);

    // It comes back that way, and the one in use as well.
    c.saveLayout();
    final later = DesktopController(Provider(), store: store);
    addTearDown(later.dispose);
    later
      ..viewport(const Size(1200, 800))
      ..restoreLayout();
    expect(later.windows.last.onTop, isTrue);
    expect(later.active!.onTop, isFalse);

    c.keepOnTop(video, on: false);
    expect(stack(), [b, video, a]);
  });

  testWidgets('windows side by side share the edge between them', (t) async {
    final store = Store();
    final c = DesktopController(Provider(), store: store);
    addTearDown(c.dispose);
    c.viewport(const Size(1200, 800));
    final ids = [for (var i = 0; i < 3; i++) c.open(const AppId('b'))!];
    final [a, b, other] = ids;
    Bounds at(WindowId id) => c.getWindow(id)!.bounds;
    c
      ..place(a, Placement.left)
      ..place(b, Placement.topRight)
      ..place(other, Placement.bottomRight);
    expect(c.getWindow(a)!.canResize(1, 0), isTrue);
    expect(c.getWindow(a)!.canResize(-1, 0), isFalse);
    expect(c.getWindow(a)!.canResize(0, 1), isFalse);

    c.resize(a, 1, 0, const Offset(240, 0));
    expect(at(a), const Bounds(0, 0, 840, 800));
    expect(at(b), const Bounds(840, 0, 360, 400));
    // The corner between three of them moves both lines.
    c.resize(other, -1, -1, const Offset(-120, 200));
    expect(at(a), const Bounds(0, 0, 720, 800));
    expect(at(b), const Bounds(720, 0, 480, 600));
    expect(at(other), const Bounds(720, 600, 480, 200));
    // Each keeps room for what is in it.
    c
      ..limit(b, const Size(400, 200))
      ..resize(a, 1, 0, const Offset(900, 0));
    expect(at(b).width, 400);
    expect(at(other).width, 400);

    // Maximized and back, or minimized meanwhile, they still meet.
    c
      ..maximize(a)
      ..restore(a);
    expect(at(a).right, at(b).x);
    c
      ..minimize(a)
      ..resize(b, -1, 0, const Offset(-200, 0))
      ..restore(a);
    expect(at(a), const Bounds(0, 0, 600, 800));
    c.resize(b, -1, 0, const Offset(-200, 0));
    expect(at(a).width, 400);

    // Saved, and found again.
    expect(c.saveLayout(), isTrue);
    c
      ..resize(a, 1, 0, const Offset(300, 0))
      ..restoreLayout();
    expect(at(a).width, closeTo(400, .001));

    // A window that joins them takes their edge, and the first on an empty
    // desktop starts even.
    final late = c.open(const AppId('b'))!;
    expect(c.boundsAt(late, Placement.left)!.width, closeTo(400, .001));
    c.place(late, Placement.left);
    expect(at(late), at(a));
    for (final id in ids) {
      c.minimize(id);
    }
    c.place(late, Placement.left);
    expect(at(late).width, 600);
  });

  testWidgets('three windows fit side by side, each with its room', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(1500, 800));
    final [a, b, d] = [for (var i = 0; i < 3; i++) c.open(const AppId('b'))!];
    Bounds at(WindowId id) => c.getWindow(id)!.bounds;
    c
      ..place(a, Placement.leftThird)
      ..place(b, Placement.middleThird)
      ..place(d, Placement.rightThird);
    expect([at(a).width, at(b).width, at(d).width], [500, 500, 500]);
    c
      ..resize(b, -1, 0, const Offset(-100, 0))
      ..resize(d, -1, 0, const Offset(150, 0));
    expect([at(a).width, at(b).width, at(d).width], [400, 750, 350]);
    c.resize(a, 1, 0, const Offset(2000, 0));
    expect(at(b).width, closeTo(Bounds.minimumWidth, .001));
    expect(at(a).right, closeTo(at(b).x, .001));
  });

  testWidgets('a dialog stays in front of the window it belongs to', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(800, 600));
    const program = AppId('p');
    final window = c.open(program)!, other = c.open(program)!;
    final dialog = c.open(program)!, question = c.open(program)!;
    c
      ..belong(dialog, to: window)
      ..belong(question, to: dialog)
      // Not in a circle.
      ..belong(window, to: question);
    List<WindowId> order() => [for (final w in c.windows) w.id];
    expect(order(), [window, other, dialog, question]);
    expect(c.active?.id, question);

    // The window has the keyboard, and what belongs to it stays in front.
    c.activate(window);
    expect(order(), [other, window, dialog, question]);
    expect(c.active?.id, window);
    expect(c.getWindow(window)!.active, isTrue);
    expect(c.getWindow(question)!.active, isFalse);

    // Another window goes in front of all of them, also a new one.
    c.activate(other);
    expect(order(), [window, dialog, question, other]);
    expect(c.active?.id, other);
    c.activate(window);
    final opened = c.open(program)!;
    expect(c.active?.id, opened);

    c
      ..activate(window)
      ..minimize(window);
    expect(c.active?.id, opened, reason: 'its dialogs went with it');
    c.activate(window);
    expect(c.windows.every((w) => w.shown), isTrue);
    expect(c.active?.id, window, reason: 'it was in use');
    // Or the dialog that was.
    c
      ..activate(question)
      ..minimize(window)
      ..restore(window);
    expect(c.active?.id, question);
    expect(order(), [other, opened, window, dialog, question]);
    // From a dialog as well, and to another desktop.
    c
      ..minimize(dialog)
      ..activate(window)
      ..moveToDesktop(question, 1);
    List<int> desktops() => [
      for (final id in [window, dialog, question, other])
        c.getWindow(id)!.desktop,
    ];
    expect(desktops(), [1, 1, 1, 0]);
    c.moveToDesktop(window, 0);
    expect(desktops(), [0, 0, 0, 0]);

    // They go by its number, so the next window has the next one.
    List<int> numbers() => [
      for (final id in [window, dialog, question, other, opened])
        c.getWindow(id)!.number,
    ];
    expect(numbers(), [1, 1, 1, 2, 3]);
    c
      ..activate(window)
      ..close(dialog);
    expect(c.active?.id, window);
    expect(c.getWindow(question)!.owner?.id, window);
    expect(order(), [other, opened, window, question]);
    c
      ..activate(other)
      ..activate(window);
    expect(order().last, question, reason: 'it belongs to the window now');

    // Left on its own, it's a window like the others.
    c.close(window);
    expect(c.getWindow(question)!.owner, isNull);
    expect(c.getWindow(question)!.number, 1);
  });

  testWidgets('an app that opens elsewhere gets no window', (t) async {
    final provider = Elsewhere();
    final c = DesktopController(provider);
    addTearDown(c.dispose);
    c.viewport(const Size(800, 600));
    expect(c.open(const AppId('a')), isNull);
    expect(provider.opened, 1);
    expect(c.windows, isEmpty);

    const layout = LayoutRecord(
      AppId('a'),
      Bounds(0, 0, 400, 300),
      Placement.floating,
      false,
    );
    expect(c.open(const AppId('a'), layout: layout), isNull);
    expect(provider.opened, 1, reason: 'a layout only puts windows back');

    provider.elsewhere = false;
    expect(c.open(const AppId('a')), isNotNull);
    expect(c.windows, hasLength(1));
  });

  testWidgets('round trip on a smaller display reuses live windows once', (
    t,
  ) async {
    final store = Store();
    final c = DesktopController(Provider(), store: store);
    addTearDown(c.dispose);
    final first = c.open(const AppId('b'))!;
    final second = c.open(const AppId('b'))!;
    c.move(first, const Offset(340, 0));
    c.minimize(second);
    c.saveLayout();
    c.close(second);
    c.move(first, const Offset(-340, 0));
    c.viewport(const Size(320, 180));
    c.restoreLayout();
    c.restoreLayout();
    expect(c.windows.length, 2);
    expect(c.active!.id, first);
    expect(c.active!.bounds.width, 320);
    expect(c.active!.bounds.x, 0);
    expect(c.windows.last.minimized, isTrue);
  });
  testWidgets('a desktop that changes screens puts its open windows back '
      'where that screen had them, and only them', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(400, 800));
    final first = c.open(const AppId('b'))!;
    final second = c.open(const AppId('b'))!;
    c.maximize(first);
    final phone = [for (final w in c.windows) w.record];
    final (one, two) = (c.getWindow(first)!, c.getWindow(second)!);
    final before = two.bounds;

    c.viewport(const Size(1920, 1080));
    c
      ..restore(first)
      ..move(first, const Offset(900, 100))
      ..move(second, const Offset(700, 50));
    final third = c.open(const AppId('b'))!;
    final kept = c.getWindow(third)!.record;
    c.minimize(second);
    final order = [for (final w in c.windows) w.id];

    c
      ..arrange(phone)
      ..viewport(const Size(400, 800));
    expect(one.placement, Placement.maximized);
    expect(two.bounds, before);
    expect(two.minimized, isTrue, reason: 'minimized over there');
    expect(c.getWindow(third)!.record, same(kept));
    expect([for (final w in c.windows) w.id], order);

    c.close(second);
    c.arrange(phone);
    expect(c.windows, hasLength(2), reason: 'nothing comes back');
  });
  testWidgets('fitting a floating window keeps its centre, inside the work '
      'area', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(1000, 700));
    final id = c.open(const AppId('a'))!;
    final window = c.getWindow(id)!;
    final before = window.bounds;
    c.fit(id, const Size(320, 240));
    expect(window.bounds.width, 320);
    expect(window.bounds.height, 240);
    expect(window.bounds.x + 160, before.x + before.width / 2);
    expect(window.bounds.y + 120, before.y + before.height / 2);

    c.move(id, const Offset(-2000, -2000));
    c.fit(id, const Size(400, 300));
    expect(window.bounds.x, 0, reason: 'kept inside');
    expect(window.bounds.y, 0);

    c.maximize(id);
    c.fit(id, const Size(500, 400));
    c.restore(id);
    expect(window.bounds.width, 400, reason: 'a placed window isn\'t fitted');
  });
  testWidgets('an app\'s windows are numbered from 1, the lowest free '
      'number first', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.open(const AppId('a'));
    final first = c.open(const AppId('b'))!;
    c.open(const AppId('b'));
    int number(WindowId id) => c.getWindow(id)!.number;
    expect(c.windows.map((w) => w.number), [1, 1, 2]);
    c.close(first);
    final third = c.open(const AppId('b'))!;
    expect(number(third), 1, reason: 'the number freed by closing');
    expect(c.windows.map((w) => w.number), [1, 2, 1]);
  });
  testWidgets('a window centres over the one it belongs to', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(1000, 700));
    final main = c.open(const AppId('b'))!;
    final dialog = c.open(const AppId('b'))!;
    c
      ..move(main, const Offset(200, 100))
      ..fit(dialog, const Size(300, 200))
      ..centreOver(dialog, main);
    final owner = c.getWindow(main)!.bounds;
    final bounds = c.getWindow(dialog)!.bounds;
    expect(bounds.x + 150, owner.x + owner.width / 2);
    expect(bounds.y + 100, owner.y + owner.height / 2);
    expect(c.active!.id, dialog, reason: 'still in front');
  });
  testWidgets('a video that plays along sits small in the corner', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    c.viewport(const Size(1600, 900));
    final id = c.open(const AppId('b'))!;
    c.tuck(id);
    final window = c.getWindow(id)!;
    expect(window.bounds, const Bounds(1184, 659, 400, 225));

    // On a phone it is as small as a window gets, and inside.
    c
      ..viewport(const Size(390, 760))
      ..tuck(id);
    expect(window.bounds.x + window.bounds.width, closeTo(390 - 16, .01));
    expect(window.bounds.y + window.bounds.height, closeTo(760 - 16, .01));
    expect(window.bounds.height, closeTo(Bounds.minimumHeight, .01));

    c.maximize(id);
    c.tuck(id);
    expect(window.placement, Placement.maximized);
  });
  testWidgets('a saved layout leaves out windows that aren\'t restored', (
    t,
  ) async {
    final store = Store();
    final c = DesktopController(Provider(), store: store);
    addTearDown(c.dispose);
    c
      ..open(const AppId('b'))
      ..open(const AppId('p'))
      ..saveLayout();
    expect(store.content, contains('"p"'));
    expect(c.readLayout()!.map((r) => r.app), [const AppId('b')]);
  });
  for (final disconnect in [true, false]) {
    testWidgets(
      'late launch released once after ${disconnect ? 'disconnect' : 'close'}',
      (t) async {
        final events = <WindowEvent>[];
        final provider = Provider(),
            c = DesktopController(provider, onEvent: events.add);
        final id = c.open(const AppId('a'))!;
        expect(c.open(const AppId('a')), id);
        if (disconnect) {
          c.setAccess(Access.disconnected);
        } else {
          c.close(id);
        }
        var count = 0;
        provider.pending.complete(
          WindowSurface(const SizedBox(), onDispose: () => count++),
        );
        await t.pump();
        expect(c.windows, isEmpty);
        c.dispose();
        expect(count, 1);
        expect(events.map((e) => e.type), [
          WindowEventType.opened,
          WindowEventType.closed,
        ]);
      },
    );
  }
  testWidgets('a surface can keep its window open when asked to close', (
    t,
  ) async {
    final provider = Provider(), c = DesktopController(provider);
    addTearDown(c.dispose);
    final id = c.open(const AppId('a'))!;
    var asked = 0;
    var agree = false;
    provider.pending.complete(
      WindowSurface(
        const SizedBox(),
        onCloseRequest: () {
          asked++;
          return agree;
        },
      ),
    );
    await t.pump();
    c.requestClose(id);
    expect((asked, c.windows.length), (1, 1));
    agree = true;
    c.requestClose(id);
    expect(asked, 2);
    expect(c.windows, isEmpty);
  });
  testWidgets('focus fallback and restore preserve floating bounds', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    final a = c.open(const AppId('b'))!, b = c.open(const AppId('b'))!;
    expect(a, isNot(b));
    c.minimize(b);
    expect(c.active?.id, a);
    final x = c.active!.bounds.x;
    c.snap(a, left: false);
    c.maximize(a);
    c.restore(a);
    expect(c.active!.placement, Placement.right);
    c.restore(a);
    expect(c.active!.bounds.x, x);
    c.restore(b);
    c.close(b);
    expect(c.active?.id, a);
  });
  testWidgets('physical scaling and coalescing', (t) async {
    final sizes = <double>[];
    final surface = WindowSurface(
      const SizedBox(),
      onSize: (size, dpr) => sizes.add(size.width * dpr),
    );
    for (var i = 1; i <= 20; i++) {
      surface.resize(Size.square(i.toDouble()), 2);
    }
    expect(sizes, [2]);
    await t.pump(const Duration(milliseconds: 100));
    expect(sizes, [2, 40]);
    surface.resize(const Size.square(21), 2);
    surface.dispose();
    await t.pump(const Duration(milliseconds: 100));
    expect(sizes, [2, 40]);
  });
}
