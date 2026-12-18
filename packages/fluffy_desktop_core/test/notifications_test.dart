import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:test/test.dart';

void main() {
  test('ages stay short and never read as future', () {
    final now = DateTime(2026, 12, 17, 12);
    NotificationAge at(Duration ago) => notificationAge(now.subtract(ago), now);
    expect(at(Duration.zero), (unit: AgeUnit.now, amount: 0));
    expect(at(const Duration(seconds: 59)), (unit: AgeUnit.now, amount: 0));
    expect(at(const Duration(minutes: -5)), (unit: AgeUnit.now, amount: 0));
    expect(at(const Duration(minutes: 2)), (unit: AgeUnit.minutes, amount: 2));
    expect(at(const Duration(minutes: 59)), (
      unit: AgeUnit.minutes,
      amount: 59,
    ));
    expect(at(const Duration(hours: 1)), (unit: AgeUnit.hours, amount: 1));
    expect(at(const Duration(hours: 23, minutes: 59)), (
      unit: AgeUnit.hours,
      amount: 23,
    ));
    expect(at(const Duration(hours: 30)), (unit: AgeUnit.yesterday, amount: 1));
    expect(at(const Duration(days: 3)), (unit: AgeUnit.days, amount: 3));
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

  test('a battery charges from any source but itself', () {
    const usb = (level: 82, power: PowerSource.usb);
    const unplugged = (level: 40, power: PowerSource.battery);
    expect(usb.charging, isTrue);
    expect(unplugged.charging, isFalse);
    expect(usb == (level: 82, power: PowerSource.usb), isTrue);
  });
}
