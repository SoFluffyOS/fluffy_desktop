import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

void main() {
  const mail = Application(AppId('mail'), 'Mail');
  const maps = Application(AppId('maps'), 'Maps');
  const chat = Application(AppId('chat'), 'Chat');

  late MemoryNotifications notifications;
  setUp(() => notifications = MemoryNotifications());
  tearDown(() => notifications.dispose());

  /// A host without a window manager, as Ferret shows Android's tasks: the
  /// task id is the window id.
  Future<({List<DockEntry<int>> pressed, List<Rect> bounds, List<int> hides})>
  show(
    WidgetTester t, {
    bool docked = false,
    VoidCallback? onLauncher,
    String? launcherKeys,
    String? notificationsKeys,
    ValueChanged<List<AppId>>? onReorder,
  }) async {
    final pressed = <DockEntry<int>>[];
    final bounds = <Rect>[];
    final hides = <int>[];
    final screen = GlobalKey();
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: Stack(
          key: screen,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 100,
              child: Dock<int>(
                pinned: const [
                  DockEntry(app: mail),
                  DockEntry(app: maps, window: 7, active: true),
                ],
                running: const [
                  DockEntry(app: chat, window: 8, number: 1, multiple: true),
                  DockEntry(app: chat, window: 9, number: 2, multiple: true),
                ],
                appIcon: (app, size) => SizedBox.square(
                  key: ValueKey('icon ${app.value}'),
                  dimension: size,
                ),
                onPress: pressed.add,
                onReorder: onReorder,
                metrics: DockMetrics.sized(
                  size: 48,
                  dockedSize: 24,
                  compact: false,
                  touch: false,
                ),
                edge: DockEdge.bottom,
                docked: docked,
                onLauncher: onLauncher,
                launcherKeys: launcherKeys,
                notifications: notifications,
                onNotifications: () {},
                notificationsKeys: notificationsKeys,
                showClock: false,
                status: (button) => [
                  SizedBox.square(
                    key: const ValueKey('status'),
                    dimension: button.size,
                  ),
                ],
                onHide: () => hides.add(1),
                measureIn: screen,
                onFloatingBounds: bounds.add,
              ),
            ),
          ],
        ),
      ),
    );
    await t.pumpAndSettle();
    return (pressed: pressed, bounds: bounds, hides: hides);
  }

  testWidgets('shows the host\'s pinned apps and open windows, and tells '
      'the host what was pressed', (t) async {
    final (:pressed, :bounds, :hides) = await show(t);
    expect(find.byKey(const ValueKey('icon mail')), findsOneWidget);
    expect(find.byKey(const ValueKey('icon chat')), findsNWidgets(2));
    expect(
      t.getSize(find.byKey(const ValueKey('icon maps'))),
      const Size(48, 48),
    );
    // Two windows of one app are numbered.
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(findTooltipText('Open Mail'), findsOneWidget);
    expect(findTooltipText('Chat · 2'), findsOneWidget);

    await t.tap(
      find.ancestor(
        of: find.byKey(const ValueKey('icon maps')),
        matching: find.byType(DesktopButton),
      ),
    );
    expect(pressed.single.window, 7);

    // Status buttons take the dock's size: a floating dock's chip less 8.
    expect(t.getSize(find.byKey(const ValueKey('status'))), const Size(48, 48));
    expect(findTooltipText('Hide dock'), findsWidgets);
    expect(bounds, isNotEmpty);
    expect(bounds.last.bottom, closeTo(600 - DockMetrics.margin, .5));
  });

  testWidgets('on a phone the tray and the time stay clear of the dock\'s '
      'edges', (t) async {
    await t.binding.setSurfaceSize(const Size(393, 800));
    addTearDown(() => t.binding.setSurfaceSize(null));
    final metrics = DockMetrics.sized(
      size: 48,
      dockedSize: 24,
      compact: true,
      touch: true,
    );
    bool? overClock;
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: 100,
            child: Dock<int>(
              pinned: const [DockEntry(app: mail)],
              running: const [],
              appIcon: (app, size) => SizedBox.square(
                key: ValueKey('icon ${app.value}'),
                dimension: size,
              ),
              onPress: (_) {},
              metrics: metrics,
              edge: DockEdge.bottom,
              docked: true,
              tray: (context) {
                overClock = DockTray.of(context)!.overClock;
                return const SizedBox(
                  key: ValueKey('tray'),
                  width: 60,
                  height: 36,
                );
              },
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(overClock, isTrue);
    final app = t.getRect(
      find.ancestor(
        of: find.byKey(const ValueKey('icon mail')),
        matching: find.byType(DesktopButton),
      ),
    );
    final tray = t.getRect(find.byKey(const ValueKey('tray')));
    final time = t.getRect(find.textContaining(RegExp(r'\d:\d\d')));
    expect(tray.top, greaterThanOrEqualTo(app.top - .5));
    expect(time.top, greaterThanOrEqualTo(tray.bottom - .5));
    expect(time.bottom, lessThanOrEqualTo(app.bottom + .5));
    // Unmounted, so the clock's timer ends.
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('dragging an app along the dock puts it in a new place, and '
      'an open one dropped among the pinned is pinned there', (t) async {
    final orders = <List<AppId>>[];
    final (:pressed, bounds: _, hides: _) = await show(
      t,
      onReorder: orders.add,
    );
    final maps = find.byKey(const ValueKey('icon maps'));
    final mail = find.byKey(const ValueKey('icon mail'));
    final slot = t.getCenter(maps).dx - t.getCenter(mail).dx;

    // Halfway, Mail has made room, and Maps follows the pointer.
    final drag = await t.startGesture(
      t.getCenter(maps),
      kind: PointerDeviceKind.mouse,
    );
    await drag.moveBy(Offset(-slot * .4, 0));
    await drag.moveBy(Offset(-slot * .4, 0));
    await t.pumpAndSettle();
    expect(t.getCenter(mail).dx, greaterThan(t.getCenter(maps).dx));
    await drag.up();
    await t.pumpAndSettle();
    expect(orders.single, const [AppId('maps'), AppId('mail')]);
    expect(pressed, isEmpty, reason: 'a drag is not a press');

    final chat = find.byKey(const ValueKey('icon chat')).first;
    await t.drag(chat, Offset(-slot * 1.2, 0), kind: PointerDeviceKind.mouse);
    await t.pumpAndSettle();
    expect(orders.last, const [AppId('mail'), AppId('chat'), AppId('maps')]);
  });

  testWidgets('without a host to keep the order, the icons stay put', (
    t,
  ) async {
    await show(t);
    final maps = find.byKey(const ValueKey('icon maps'));
    final before = t.getCenter(maps);
    final drag = await t.startGesture(before, kind: PointerDeviceKind.mouse);
    await drag.moveBy(const Offset(-80, 0));
    await t.pump();
    expect(t.getCenter(maps), before);
    await drag.up();
  });

  testWidgets('the launcher and the bell name their keys on hover, and only '
      'their names to a screen reader', (t) async {
    await show(
      t,
      onLauncher: () {},
      launcherKeys: 'Ctrl+Shift+L',
      notificationsKeys: 'Ctrl+Shift+O',
    );
    final launcher = t.widget<DesktopButton>(
      find.byWidgetPredicate(
        (w) => w is DesktopButton && w.tooltip == 'Launcher (Ctrl+Shift+L)',
      ),
    );
    expect(launcher.semanticLabel, 'Launcher');
    // The bell is in the status button now, with its keys.
    final status = t.widget<DesktopButton>(
      find.byWidgetPredicate(
        (w) =>
            w is DesktopButton && w.tooltip == 'Notifications (Ctrl+Shift+O)',
      ),
    );
    expect(status.semanticLabel, 'Notifications');
  });

  testWidgets('the launcher button and the bell show when the host gives '
      'them', (t) async {
    await show(t);
    expect(findTooltipText('Launcher'), findsNothing);
    var opened = 0;
    await show(t, onLauncher: () => opened++);
    await t.tap(findTooltipText('Launcher').first);
    expect(opened, 1);
    notifications.post(
      DesktopNotification(
        id: const NotificationId('1'),
        app: chat.id,
        time: DateTime.now(),
        lines: const [(title: 'Linh', body: 'Hi')],
      ),
    );
    await t.pump();
    expect(find.text('1'), findsNWidgets(2), reason: 'a window and the badge');
  });

  testWidgets('the bell counts news, not ongoing notifications', (t) async {
    await show(t);
    notifications.post(
      DesktopNotification(
        id: const NotificationId('download'),
        app: chat.id,
        time: DateTime.now(),
        lines: const [(title: 'Photos.zip', body: '')],
        ongoing: true,
        progress: const NotificationProgress(current: 1, max: 4),
      ),
    );
    await t.pump();
    expect(findTooltipText('Notifications'), findsWidgets);
    expect(find.text('1'), findsOneWidget, reason: 'only the window');

    notifications.post(
      DesktopNotification(
        id: const NotificationId('message'),
        app: chat.id,
        time: DateTime.now(),
        lines: const [(title: 'Linh', body: 'Hi')],
      ),
    );
    await t.pump();
    expect(findTooltipText('Notifications, 1 new'), findsWidgets);
    expect(
      find.text('1'),
      findsNWidgets(2),
      reason: 'the window and the badge',
    );
  });
}

/// A tooltip with [message], drawn by the kit.
Finder findTooltipText(String message) => find.byWidgetPredicate(
  (widget) =>
      (widget is FluffyTooltip && widget.message == message) ||
      (widget is DesktopButton && widget.tooltip == message) ||
      (widget is DesktopIconButton &&
          (widget.tooltip ?? widget.label) == message),
);
