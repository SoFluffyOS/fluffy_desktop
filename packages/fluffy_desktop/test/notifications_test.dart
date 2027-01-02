import 'dart:async';
import 'dart:ui' as ui;

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'support.dart';

const chat = AppId('chat');
const mail = AppId('mail');
const notes = AppId('notes');

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> get applications => const [
    Application(chat, 'Chat'),
    Application(mail, 'Mail'),
    Application(notes, 'Notes', multiple: true),
  ];

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      WindowSurface(
        app == notes
            ? DesktopTextEditor(initialText: 'Packing list\n\nFilm')
            : Text('${app.value} ${window.value}'),
      );
}

DesktopNotification message(String id, {DateTime? time}) => DesktopNotification(
  id: NotificationId(id),
  app: chat,
  time: time ?? DateTime.now().subtract(const Duration(minutes: 2)),
  summary: '2 messages',
  lines: const [
    (title: 'Mai', body: 'Still on for 7? I booked the table.'),
    (title: 'Mai', body: 'Send me the address when you can.'),
  ],
  replyHint: 'Reply to Mai',
);

DesktopNotification invoice() => DesktopNotification(
  id: const NotificationId('invoice'),
  app: mail,
  time: DateTime.now().subtract(const Duration(minutes: 14)),
  lines: const [
    (title: 'Accounts payable', body: 'Invoice 2291 is ready to download.'),
  ],
  actions: const [
    NotificationAction('archive', 'Archive'),
    NotificationAction('reply', 'Reply'),
  ],
);

void main() {
  late DesktopController controller;
  late DesktopPreferences prefs;
  late MemoryNotifications inbox;
  late MemorySystemStatus system;
  final actions = <String>[];
  final replies = <String>[];
  Completer<void>? pendingReply;
  var failReply = false;

  setUp(() {
    actions.clear();
    replies.clear();
    pendingReply = null;
    failReply = false;
    controller = DesktopController(Apps());
    prefs = DesktopPreferences();
    system = MemorySystemStatus(battery: (level: 82, power: PowerSource.usb));
    inbox = MemoryNotifications(
      source: 'Pixel 9',
      doNotDisturb: false,
      onAction: (item, action) => actions.add('${item.id.value}:$action'),
      onReply: (item, text) {
        replies.add(text);
        if (failReply) throw StateError('offline');
        return pendingReply?.future ?? Future.value();
      },
    );
  });

  tearDown(() {
    controller.dispose();
    prefs.dispose();
    inbox.dispose();
    system.dispose();
  });

  Future<void> start(
    WidgetTester t, {
    bool withInbox = true,
    Size size = const Size(1200, 800),
    MediaProvider? media,
    SoundOutput? sound,
    AppId? settingsId,
    ValueChanged<ui.Image>? onScreenshot,
  }) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = size;
    addTearDown(t.view.resetDevicePixelRatio);
    addTearDown(t.view.resetPhysicalSize);
    await t.pumpWidget(
      DesktopApp(
        home: FluffyDesktop(
          controller: controller,
          preferences: prefs,
          notifications: withInbox ? inbox : null,
          system: system,
          media: media,
          sound: sound,
          settingsId: settingsId,
          onScreenshot: onScreenshot,
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> tap(WidgetTester t, Finder finder) async {
    await t.tap(finder);
    await t.pumpAndSettle();
  }

  Future<void> chord(WidgetTester t, LogicalKeyboardKey key) async {
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(key);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
  }

  testWidgets('a picture of the desktop, from the panel or by its keys', (
    t,
  ) async {
    await start(t);
    await tap(t, findTooltip('Notifications'));
    expect(find.bySemanticsLabel('Take a screenshot'), findsNothing);
    await tap(t, findTooltip('Notifications'));

    final taken = <ui.Image>[];
    await start(t, onScreenshot: taken.add);
    // A scale that Android has for 224 dpi, where 720 rows don't divide evenly.
    t.view
      ..physicalSize = const Size(1280, 720)
      ..devicePixelRatio = 1.399999976158142;
    await t.pumpAndSettle();
    Future<ui.Image> next(Future<void> Function() ask) async {
      await t.runAsync(() async {
        await ask();
        for (var i = 0; taken.isEmpty && i < 100; i++) {
          await t.pump();
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
      });
      await t.pumpAndSettle();
      return taken.removeLast();
    }

    await tap(t, findTooltip('Notifications'));
    final image = await next(
      () => t.tap(find.bySemanticsLabel('Take a screenshot')),
    );
    expect((image.width, image.height), (1280, 720), reason: 'every pixel');
    image.dispose();
    // The panel isn't in it.
    expect(find.text('No notifications'), findsNothing);

    final again = await next(() => chord(t, LogicalKeyboardKey.f5));
    again.dispose();
  });

  testWidgets('the dock shows a bell only for a host with notifications', (
    t,
  ) async {
    await start(t, withInbox: false);
    expect(findTooltip('Notifications'), findsNothing);
    expect(find.byIcon(LucideIcons.bell), findsNothing);
    expect(find.bySemanticsLabel('Battery 82 %, Charging over USB'), findsOne);

    await start(t);
    expect(findTooltip('Notifications'), findsOneWidget);
    inbox
      ..post(invoice())
      ..post(message('chat'));
    await t.pump();
    expect(findTooltip('Notifications, 2 new'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);

    system.battery = (level: 9, power: PowerSource.battery);
    await t.pump();
    expect(find.text('9 %'), findsOneWidget);
    system.battery = null;
    await t.pump();
    expect(find.textContaining('%'), findsNothing);
  });

  testWidgets('by touch, the keyboard comes back after the panel or the '
      'launcher only if it was open', (t) async {
    await start(t);
    final note = controller.open(notes)!;
    await t.pumpAndSettle();
    bool keyboard() => t.testTextInput.isVisible;
    void inset(double bottom) =>
        t.view.viewInsets = FakeViewPadding(bottom: bottom);
    addTearDown(t.view.resetViewInsets);
    await tap(t, find.byType(EditableText));
    expect(keyboard(), isTrue);

    // Open before: it comes back.
    inset(200);
    await t.pumpAndSettle();
    final bell = findTooltip('Notifications');
    await tap(t, bell);
    inset(0);
    await tap(t, bell);
    expect(keyboard(), isTrue);

    // Put away before: it stays away, and the note keeps its cursor.
    t.testTextInput.hide();
    await tap(t, bell);
    await tap(t, bell);
    expect(controller.getWindow(note)!.focus.hasFocus, isTrue);
    expect(t.testTextInput.hasAnyClients, isTrue);
    expect(keyboard(), isFalse);

    // The launcher's search opens it, which doesn't count.
    await chord(t, LogicalKeyboardKey.keyL);
    inset(200);
    await t.pumpAndSettle();
    expect(keyboard(), isTrue);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTouch;
    addTearDown(
      () => FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.automatic,
    );
    await t.tapAt(const Offset(8, 8));
    await t.pumpAndSettle();
    expect(find.byType(EditableText), findsOneWidget);
    expect(controller.getWindow(note)!.focus.hasFocus, isTrue);
    expect(keyboard(), isFalse);
  });

  testWidgets('a screen reader can press every button', (t) async {
    final semantics = t.ensureSemantics();
    inbox.post(message('reply'));
    inbox.post(invoice());
    await start(t);
    expectButtonsWork('the dock');
    await tap(t, find.bySemanticsLabel(RegExp('^Notifications')));
    expectButtonsWork('the notification panel');
    await chord(t, LogicalKeyboardKey.keyL);
    expectButtonsWork('the launcher');
    semantics.dispose();
  });

  testWidgets('the panel lists notifications newest first with quick tiles', (
    t,
  ) async {
    inbox
      ..post(invoice())
      ..post(message('chat'));
    await start(t);
    await tap(t, findTooltip('Notifications, 2 new'));

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Clear all'), findsOneWidget);
    // Squares, their words in their tooltips.
    expect(findTooltip('Do Not Disturb · Off on Pixel 9'), findsOneWidget);
    expect(findTooltip('Charging over USB'), findsOneWidget);
    expect(find.text('82 %'), findsOneWidget);
    expect(find.text('2 min'), findsOneWidget);
    expect(find.text('14 min'), findsOneWidget);
    expect(
      t.getTopLeft(find.text('Still on for 7? I booked the table.')).dy,
      lessThan(t.getTopLeft(find.text('Accounts payable')).dy),
    );

    await tap(t, find.byKey(const ValueKey('do not disturb')));
    expect(inbox.doNotDisturb, isTrue);
    expect(findTooltip('Do Not Disturb · Silencing Pixel 9'), findsOneWidget);
    expect(findTooltip('Notifications, 2 new'), findsOneWidget);

    await tap(t, find.text('Archive'));
    expect(actions, ['invoice:archive']);

    await tap(t, findTooltip('Dismiss').last);
    expect(inbox.notifications.map((n) => n.id.value), ['chat']);
    expect(find.text('Accounts payable'), findsNothing);

    await tap(t, find.text('Clear all'));
    expect(inbox.notifications, isEmpty);
    expect(find.text('No notifications'), findsOneWidget);
    expect(find.text('Clear all'), findsNothing);
    expect(findTooltip('Notifications'), findsOneWidget);
  });

  testWidgets('what plays shows atop the panel, and the desktop hands it '
      'to what it holds', (t) async {
    final commands = <MediaCommand>[];
    final media = MemoryMedia(
      onCommand: commands.add,
      nowPlaying: DesktopMedia(
        app: const AppId('music'),
        appName: 'Music',
        title: 'Song',
        artist: 'Band',
        playing: true,
        commands: const {MediaCommand.pause},
      ),
    );
    addTearDown(media.dispose);
    await start(t, media: media);
    expect(
      DesktopMediaScope.maybeOf(
        t.element(find.byWidgetPredicate((w) => w is Dock).first),
      ),
      media,
    );
    await tap(t, findTooltip('Notifications'));
    final panel = find.byType(NotificationPanel);
    expect(find.descendant(of: panel, matching: find.text('Song')), findsOne);
    expect(find.text('No notifications'), findsNothing);
    await tap(t, find.descendant(of: panel, matching: findTooltip('Pause')));
    expect(commands, [MediaCommand.pause]);
  });

  testWidgets('Do Not Disturb is hidden when the host cannot change it', (
    t,
  ) async {
    inbox.dispose();
    inbox = MemoryNotifications();
    await start(t);
    await tap(t, findTooltip('Notifications'));
    expect(find.byKey(const ValueKey('do not disturb')), findsNothing);
    expect(find.byKey(const ValueKey('battery')), findsOneWidget);
    expect(find.text('No notifications'), findsOneWidget);
  });

  testWidgets('a reply is sent once and a failure keeps the draft', (t) async {
    inbox.post(message('chat'));
    await start(t);
    await tap(t, findTooltip('Notifications, 1 new'));

    await t.enterText(find.byType(EditableText), '  Yes! On my way at 6:30 ');
    pendingReply = Completer();
    await t.testTextInput.receiveAction(TextInputAction.send);
    await t.pump();
    await tap(t, find.text('Send'));
    expect(replies, ['Yes! On my way at 6:30']);
    pendingReply!.complete();
    await t.pumpAndSettle();
    expect(find.text('  Yes! On my way at 6:30 '), findsNothing);

    await t.enterText(find.byType(EditableText), 'Running late');
    failReply = true;
    // The kit ignores a second press of the same control in quick succession.
    await t.pump(const Duration(seconds: 1));
    await tap(t, find.text('Send'));
    expect(replies.last, 'Running late');
    expect(find.text("Couldn't send. Try again."), findsOneWidget);
    expect(find.text('Running late'), findsOneWidget);

    failReply = false;
    await t.pump(const Duration(seconds: 1));
    await tap(t, find.text('Send'));
    expect(find.text("Couldn't send. Try again."), findsNothing);
    expect(find.text('Running late'), findsNothing);
  });

  testWidgets('selecting a notification opens its app and closes the panel', (
    t,
  ) async {
    final opened = <String>[];
    inbox.dispose();
    inbox = MemoryNotifications(onOpen: (item) => opened.add(item.id.value));
    inbox
      ..post(invoice())
      ..post(message('chat'));
    await start(t);
    await tap(t, findTooltip('Notifications, 2 new'));
    await tap(t, find.text('Still on for 7? I booked the table.'));

    expect(opened, ['chat']);
    expect(inbox.notifications.map((n) => n.id.value), ['invoice']);
    expect(find.text('Clear all'), findsNothing);
    expect(controller.active?.app.id, chat);
    expect(find.text('chat 1'), findsOneWidget);
  });

  testWidgets('a host that brings up what a notification is about itself '
      'gets it, and the shell opens nothing', (t) async {
    inbox.dispose();
    inbox = _OpensItself()..post(message('chat'));
    await start(t);
    await tap(t, findTooltip('Notifications, 1 new'));
    await tap(t, find.text('Still on for 7? I booked the table.'));

    expect((inbox as _OpensItself).opened, ['chat']);
    expect(find.text('Clear all'), findsNothing, reason: 'the panel closes');
    expect(controller.windows, isEmpty);
  });

  testWidgets('shortcut, Escape, launcher and disconnect close the panel', (
    t,
  ) async {
    inbox.post(invoice());
    await start(t);

    await chord(t, LogicalKeyboardKey.keyO);
    expect(find.text('Accounts payable'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await t.pumpAndSettle();
    expect(find.text('Accounts payable'), findsNothing);

    await chord(t, LogicalKeyboardKey.keyO);
    await chord(t, LogicalKeyboardKey.keyL);
    expect(find.text('Accounts payable'), findsNothing);
    expect(find.text('Search apps'), findsOneWidget);
    await chord(t, LogicalKeyboardKey.keyO);
    expect(find.text('Search apps'), findsNothing);
    expect(find.text('Accounts payable'), findsOneWidget);

    controller.setAccess(Access.disconnected);
    await t.pumpAndSettle();
    expect(find.text('Accounts payable'), findsNothing);
    expect(findTooltip('Notifications, 1 new'), findsNothing);
    await chord(t, LogicalKeyboardKey.keyO);
    expect(find.text('Accounts payable'), findsNothing);
  });

  testWidgets('a function key a person chose opens the launcher', (t) async {
    expect(prefs.keymap.assign(DesktopCommand.launcher, 'f9'), isTrue);
    await start(t);
    await t.sendKeyEvent(LogicalKeyboardKey.f9);
    await t.pumpAndSettle();
    expect(find.text('Search apps'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.f9);
    await t.pumpAndSettle();
    expect(find.text('Search apps'), findsNothing);
  });

  testWidgets('a narrow desktop keeps the panel and its actions reachable', (
    t,
  ) async {
    inbox
      ..post(invoice())
      ..post(message('chat'));
    await start(t, size: const Size(320, 480));
    expect(find.textContaining('%'), findsNothing);
    await tap(t, findTooltip('Notifications, 2 new'));
    expect(t.takeException(), isNull);
    await t.scrollUntilVisible(
      find.text('Archive'),
      80,
      scrollable: find
          .ancestor(
            of: find.text('Mai').first,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.pumpAndSettle();
    await tap(t, find.text('Archive'));
    expect(actions, ['invoice:archive']);
    final panel = t.getRect(find.text('Notifications'));
    expect(panel.left, greaterThanOrEqualTo(0));
    expect(panel.right, lessThanOrEqualTo(320));
  });

  testWidgets('the switcher names a window by its content', (t) async {
    final first = controller.open(notes)!;
    controller.open(chat);
    await start(t);
    await t.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.keyY);
    await t.pumpAndSettle();
    expect(find.text('Notes — Packing list'), findsOneWidget);
    expect(
      find.textContaining('Release to switch'),
      findsNothing,
      reason: 'the name stands alone, as on Windows and a Mac',
    );
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await t.pumpAndSettle();
    expect(find.text('Notes — Packing list'), findsNothing);
    expect(controller.active?.id, first);
  });

  testWidgets('a snap preview teaches the matching shortcut', (t) async {
    controller.open(chat);
    await start(t);
    final caption = find.text('Chat').first;
    final gesture = await t.startGesture(t.getCenter(caption));
    await gesture.moveBy(const Offset(20, 0));
    await gesture.moveTo(const Offset(1198, 300));
    await t.pump();
    expect(find.text('Right half'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is ShortcutCaps && w.label == 'Ctrl + Shift + M',
      ),
      findsOneWidget,
    );
    await gesture.up();
    await t.pumpAndSettle();
    expect(controller.active?.placement, Placement.right);
  });

  testWidgets('one status button holds the bell, the sound and the battery; '
      'the battery\'s level shows when low, never on hover', (t) async {
    final sound = MemorySound(playsHere: false);
    addTearDown(sound.dispose);
    inbox.post(message('chat'));
    await start(t, sound: sound);

    final status = find.byType(DockStatusPill);
    expect(status, findsOne);
    expect(
      find.descendant(of: status, matching: find.byIcon(LucideIcons.volumeX)),
      findsOne,
      reason: 'the sound stays on the device',
    );
    expect(find.text('82 %'), findsNothing, reason: 'not low: the icon only');

    final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    final width = t.getSize(status).width;
    await mouse.moveTo(t.getCenter(status));
    await t.pump();
    expect(find.text('82 %'), findsNothing, reason: 'nothing jumps');
    expect(t.getSize(status).width, width);
    await mouse.moveTo(Offset.zero);
    await t.pump();

    system.battery = (level: 12, power: PowerSource.battery);
    await t.pump();
    expect(find.text('12 %'), findsOne, reason: 'low: always');

    await tap(t, findTooltip('Notifications, 1 new'));
    expect(find.text('Clear all'), findsOne, reason: 'it opens the panel');
  });

  testWidgets('the status button sits as far from the dock\'s end as from '
      'its top and bottom, so its hover nests in the corner', (t) async {
    // Last in the dock, as on a phone's desktop, with no clock after it.
    prefs.showClock = false;
    await start(t);
    final status = t.getRect(find.byType(DockStatusPill));
    final dock = t.getRect(
      find
          .ancestor(
            of: find.byType(DockStatusPill),
            matching: find.byType(GlassPanel),
          )
          .first,
    );
    final top = status.top - dock.top;
    expect(status.bottom, closeTo(dock.bottom - top, .5));
    expect(dock.right - status.right, closeTo(top, .5));
  });

  testWidgets('without a panel, the dock holds Settings\' gear itself', (
    t,
  ) async {
    await start(t, withInbox: false, settingsId: chat);
    final gear = find.bySemanticsLabel('Settings');
    expect(gear, findsOne);
    await tap(t, gear);
    expect(controller.active?.app.id, chat);

    await start(t, settingsId: chat);
    expect(
      find.bySemanticsLabel('Settings'),
      findsNothing,
      reason: 'the panel has it',
    );
  });

  testWidgets('the panel\'s gear opens the desktop\'s Settings', (t) async {
    await start(t, settingsId: chat);
    await tap(t, findTooltip('Notifications'));
    await tap(t, find.bySemanticsLabel('Settings'));
    expect(find.text('Clear all'), findsNothing);
    expect(controller.active?.app.id, chat);
  });
}

/// A host that opens what a notification is about itself, as a phone does.
class _OpensItself extends MemoryNotifications {
  final List<String> opened = [];

  @override
  bool open(NotificationId id) {
    opened.add(id.value);
    return true;
  }
}
