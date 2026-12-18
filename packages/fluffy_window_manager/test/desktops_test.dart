import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter_test/flutter_test.dart';

import 'controller_test.dart' show Provider, Store;

void main() {
  const a = AppId('a'), b = AppId('b');

  testWidgets('each desktop shows its own windows, and new windows open on '
      'the current one', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    final first = c.open(b)!;
    expect(c.addDesktop(), 1);
    expect((c.desktop, c.desktops), (0, 2), reason: 'adding stays here');
    expect(c.showDesktop(1), isTrue);
    expect(c.active, isNull, reason: 'the new desktop is empty');
    expect(c.getWindow(first)!.shown, isFalse);
    expect(c.getWindow(first)!.active, isFalse);
    final second = c.open(b)!;
    expect(c.getWindow(second)!.desktop, 1);
    expect(c.active!.id, second);

    c.cycle();
    expect(c.active!.id, second, reason: 'cycling stays on this desktop');

    expect(c.showDesktop(0), isTrue);
    expect(c.active!.id, first);
    expect(c.getWindow(second)!.shown, isFalse);
    expect(c.showDesktop(2), isFalse);
    expect(c.showDesktop(-1), isFalse);
  });

  testWidgets('activating a window on another desktop goes there, and a '
      'single-window app opens where its window is', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    final single = c.open(a)!;
    c
      ..addDesktop()
      ..showDesktop(1);
    final other = c.open(b)!;
    c.activate(single);
    expect(c.desktop, 0);
    expect(c.active!.id, single);
    c.activate(other);
    expect(c.desktop, 1);
    c.open(a);
    expect(c.desktop, 0, reason: 'its window is on the first desktop');
    expect(c.windows.where((w) => w.app.id == a), hasLength(1));
  });

  testWidgets('moving a window, with and without following it', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    final one = c.open(b)!, two = c.open(b)!;
    expect(c.moveToDesktop(two, 1), isTrue, reason: 'one past adds one');
    expect(c.desktops, 2);
    expect(c.desktop, 0);
    expect(c.active!.id, one, reason: 'the next window takes over');
    expect(c.moveToDesktop(one, 1, follow: true), isTrue);
    expect(c.desktop, 1);
    expect(c.active!.id, one);
    expect(c.moveToDesktop(one, 3), isFalse, reason: 'no desktop 3 or 2');
    expect(c.desktops, 2);
  });

  testWidgets('closing a desktop moves its windows to the one before', (
    t,
  ) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    final zero = c.open(b)!;
    final one = c.open(b)!;
    final two = c.open(b)!;
    c
      ..moveToDesktop(one, 1)
      ..moveToDesktop(two, 2)
      ..showDesktop(1)
      ..closeDesktop(1);
    expect(c.desktops, 2);
    expect(c.desktop, 0, reason: 'its windows went to the desktop before');
    expect(c.getWindow(one)!.desktop, 0);
    expect(c.getWindow(two)!.desktop, 1, reason: 'later desktops shift down');
    expect(c.getWindow(one)!.shown, isTrue);
    expect(c.getWindow(zero)!.shown, isTrue);

    c
      ..showDesktop(0)
      ..closeDesktop(0);
    expect(c.desktops, 1);
    expect(c.windows.every((w) => w.desktop == 0 && w.shown), isTrue);
    c.closeDesktop(0);
    expect(c.desktops, 1, reason: 'the last desktop stays');
    expect(c.windows, hasLength(3), reason: 'nothing closes');
  });

  testWidgets('there are at most nine desktops', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    for (var i = 1; i < LayoutRecord.maxDesktops; i++) {
      expect(c.addDesktop(), i);
    }
    expect(c.addDesktop(), isNull);
    final window = c.open(b)!;
    expect(c.moveToDesktop(window, LayoutRecord.maxDesktops), isFalse);
  });

  testWidgets('desktops survive a saved layout', (t) async {
    final store = Store();
    final c = DesktopController(Provider(), store: store);
    addTearDown(c.dispose);
    c.open(b);
    final away = c.open(b)!;
    c
      ..moveToDesktop(away, 1)
      ..addDesktop()
      ..showDesktop(2)
      ..saveLayout();

    final restored = DesktopController(Provider(), store: store);
    addTearDown(restored.dispose);
    expect(restored.restoreLayout(), isTrue);
    expect((restored.desktop, restored.desktops), (2, 3));
    expect(restored.windows.map((w) => w.desktop), [0, 1]);
    expect(restored.active, isNull, reason: 'desktop 3 is empty');
    restored.showDesktop(1);
    expect(restored.active!.desktop, 1);
  });

  testWidgets('desktops tell their listeners', (t) async {
    final c = DesktopController(Provider());
    addTearDown(c.dispose);
    var heard = 0;
    c.addListener(() => heard++);
    final window = c.open(b)!;
    final shown = <bool>[];
    c
        .getWindow(window)!
        .addListener(() => shown.add(c.getWindow(window)!.shown));
    heard = 0;
    c.addDesktop();
    expect(heard, 1);
    c.showDesktop(1);
    expect(heard, 2);
    expect(shown, contains(false));
    c.showDesktop(0);
    expect(shown.last, isTrue);
  });
}
