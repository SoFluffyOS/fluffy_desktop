import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

void main() {
  late MemoryNotifications notifications;
  late MemorySystemStatus system;

  setUp(() {
    notifications = MemoryNotifications(source: 'Pixel 9', doNotDisturb: false);
    system = MemorySystemStatus(battery: (level: 82, power: PowerSource.usb));
  });
  tearDown(() {
    notifications.dispose();
    system.dispose();
  });

  /// A host without a window manager, as Ferret shows a phone's
  /// notifications.
  Future<List<DesktopNotification>> show(
    WidgetTester t, {
    String language = 'en',
  }) async {
    final opened = <DesktopNotification>[];
    await t.pumpWidget(
      DesktopApp(
        language: language,
        localizationsDelegates: shellLocalizationsDelegates,
        home: NotificationPanel(
          notifications: notifications,
          system: system,
          appIcon: (app, size) => SizedBox.square(
            key: ValueKey('icon ${app.value}'),
            dimension: size,
          ),
          appTitle: (app) => app.value == 'chat' ? 'Chat' : null,
          onOpen: opened.add,
          onClose: () {},
        ),
      ),
    );
    await t.pumpAndSettle();
    return opened;
  }

  DesktopNotification message(
    String id,
    String app, {
    String? appName,
    String body = 'Lunch at noon?',
    String? replyHint,
  }) => DesktopNotification(
    id: NotificationId(id),
    app: AppId(app),
    appName: appName,
    time: DateTime.now(),
    lines: [(title: 'Linh', body: body)],
    replyHint: replyHint,
  );

  testWidgets('lists the host\'s notifications with their apps\' names and '
      'icons, and opens one', (t) async {
    notifications
      ..post(message('1', 'chat'))
      ..post(message('2', 'mail', appName: 'Mail'));
    final opened = await show(t);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Mail'), findsOneWidget, reason: 'the name it carries');
    expect(
      t.getSize(find.byKey(const ValueKey('icon chat'))),
      const Size(20, 20),
    );
    expect(find.text('Lunch at noon?'), findsNWidgets(2));
    await t.tap(find.text('Chat'));
    expect(opened.single.id, const NotificationId('1'));
  });

  testWidgets('shows Do Not Disturb for the device and its battery, in the '
      'language on screen', (t) async {
    await show(t, language: 'vi');
    expect(find.text('Không có thông báo'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
    await t.tap(find.byType(SwitchToggle));
    await t.pumpAndSettle();
    expect(notifications.doNotDisturb, isTrue);
  });

  testWidgets('an app\'s notifications stack behind its newest, where it '
      'is in the list, and open all and stack again', (t) async {
    notifications
      ..post(message('1', 'chat', body: 'First'))
      ..post(message('2', 'mail', appName: 'Mail', body: 'Invoice'))
      ..post(message('3', 'chat', body: 'Second'))
      ..post(message('4', 'chat', body: 'Third'));
    await show(t);

    expect(find.text('Third'), findsOne);
    expect(find.text('Second'), findsNothing);
    expect(find.text('First'), findsNothing);
    expect(find.text('Invoice'), findsOne);
    final more = find.text('2 more from Chat');
    expect(more, findsOne);
    // Chat's stack where its newest is: above Mail's.
    expect(
      t.getTopLeft(more).dy,
      lessThan(t.getTopLeft(find.text('Invoice')).dy),
    );

    await t.tap(more);
    await t.pumpAndSettle();
    expect(find.text('Second'), findsOne);
    expect(find.text('First'), findsOne);
    expect(more, findsNothing);
    expect(
      t.getTopLeft(find.text('Show less')).dy,
      greaterThan(t.getTopLeft(find.text('First')).dy),
      reason: 'under the last of them',
    );

    await t.tap(find.text('Show less'));
    await t.pumpAndSettle();
    expect(find.text('First'), findsNothing);
    expect(more, findsOne);

    // One left: no stack.
    notifications
      ..dismiss(const NotificationId('4'))
      ..dismiss(const NotificationId('3'));
    await t.pumpAndSettle();
    expect(find.text('First'), findsOne);
    expect(find.textContaining('more from'), findsNothing);
  });

  testWidgets('a reply being typed stays in sight when a newer notification '
      'from its app stacks the others', (t) async {
    notifications.post(message('1', 'chat', body: 'First', replyHint: 'Reply'));
    await show(t);
    await t.enterText(find.byType(EditableText), 'On my way');
    await t.pump();

    notifications.post(message('2', 'chat', body: 'Second'));
    await t.pumpAndSettle();
    expect(find.text('Second'), findsOne);
    expect(find.text('First'), findsOne);
    expect(find.text('On my way'), findsOne);
    expect(find.textContaining('more from'), findsNothing);
  });
}
