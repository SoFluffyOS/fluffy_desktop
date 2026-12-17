import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  test('relative times stay short and never read as future', () {
    final now = DateTime(2026, 12, 17, 12);
    String at(Duration ago) => relativeTime(now.subtract(ago), now);
    expect(at(Duration.zero), 'now');
    expect(at(const Duration(seconds: 59)), 'now');
    expect(at(const Duration(minutes: -5)), 'now');
    expect(at(const Duration(minutes: 2)), '2 min');
    expect(at(const Duration(minutes: 59)), '59 min');
    expect(at(const Duration(hours: 1)), '1 h');
    expect(at(const Duration(hours: 23, minutes: 59)), '23 h');
    expect(at(const Duration(hours: 30)), 'Yesterday');
    expect(at(const Duration(days: 3)), '3 d');
  });

  test('a notification keeps an immutable copy of its lines and actions', () {
    final lines = [(title: 'Mai', body: 'Still on for 7?')];
    final actions = [const NotificationAction('archive', 'Archive')];
    final notification = DesktopNotification(
      id: const NotificationId('n1'),
      app: const AppId('chat'),
      time: DateTime(2026),
      lines: lines,
      actions: actions,
      replyHint: 'Reply',
    );
    lines.add((title: 'Mai', body: 'Later'));
    actions.clear();
    expect(notification.lines, hasLength(1));
    expect(notification.actions.single.label, 'Archive');
    expect(notification.canReply, isTrue);
    expect(
      () => notification.lines.add((title: '', body: '')),
      throwsUnsupportedError,
    );
    expect(
      () => DesktopNotification(
        id: const NotificationId('empty'),
        app: const AppId('chat'),
        time: DateTime(2026),
        lines: const [],
      ),
      throwsArgumentError,
    );
  });

  test('battery wording follows the power source', () {
    const usb = (level: 82, power: PowerSource.usb);
    const unplugged = (level: 40, power: PowerSource.battery);
    expect(usb.charging, isTrue);
    expect(usb.description, 'Charging over USB');
    expect(unplugged.charging, isFalse);
    expect(unplugged.description, 'On battery');
    expect(usb == (level: 82, power: PowerSource.usb), isTrue);
  });
}
