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

  DesktopNotification message(String id, String app, {String? appName}) =>
      DesktopNotification(
        id: NotificationId(id),
        app: AppId(app),
        appName: appName,
        time: DateTime.now(),
        lines: const [(title: 'Linh', body: 'Lunch at noon?')],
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
}
