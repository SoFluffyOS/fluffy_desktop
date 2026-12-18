import 'contracts.dart';

/// Stable within the provider that issued it. It need not name a platform
/// notification, and the shell never interprets it.
extension type const NotificationId(String value) {}

/// One message. A messaging app can group several under one notification.
typedef NotificationLine = ({String title, String body});

/// A provider-defined action, such as Archive. Only the issuing provider can
/// interpret [id].
class NotificationAction {
  const NotificationAction(this.id, this.label);

  final String id;
  final String label;

  @override
  bool operator ==(Object other) =>
      other is NotificationAction && other.id == id && other.label == label;

  @override
  int get hashCode => Object.hash(id, label);
}

/// What the notification center shows for one app event. It carries text
/// only: no images, credentials or platform handles.
class DesktopNotification {
  DesktopNotification({
    required this.id,
    required this.app,
    required this.time,
    required List<NotificationLine> lines,
    List<NotificationAction> actions = const [],
    this.appName,
    this.summary,
    this.replyHint,
  }) : lines = List.unmodifiable(lines),
       actions = List.unmodifiable(actions) {
    if (this.lines.isEmpty) {
      throw ArgumentError.value(lines, 'lines', 'Provide at least one line');
    }
  }

  final NotificationId id;

  /// Opening the notification activates this app when the catalog has it.
  final AppId app;

  /// Names an app outside the desktop's catalog, such as one on a paired
  /// phone. The catalog title takes precedence.
  final String? appName;
  final DateTime time;

  /// Oldest first. The first line's title is the notification's heading.
  final List<NotificationLine> lines;
  final List<NotificationAction> actions;

  /// A short count or context shown after the app name, such as 2 messages.
  final String? summary;

  /// Non-null when the provider accepts an inline reply.
  final String? replyHint;

  bool get canReply => replyHint != null;
}

/// The power source of the device that runs the apps.
enum PowerSource { battery, charger, usb, wireless }

/// [level] is a percentage from 0 to 100.
typedef BatteryStatus = ({int level, PowerSource power});

extension BatteryCharging on BatteryStatus {
  bool get charging => power != PowerSource.battery;
}

/// How long ago a notification arrived, in the unit a short list shows it
/// in. The UI words it in the person's language.
enum AgeUnit {
  /// Under a minute ago, or in the future. [NotificationAge.amount] is 0.
  now,
  minutes,
  hours,

  /// The day before. [NotificationAge.amount] is 1.
  yesterday,
  days,
}

/// [amount] of [unit]s, such as 4 minutes.
typedef NotificationAge = ({AgeUnit unit, int amount});

/// The age of something from [time] at [now] for a notification list: now,
/// minutes, hours, yesterday, then days. A time in the future is now.
NotificationAge notificationAge(DateTime time, DateTime now) {
  final elapsed = now.difference(time);
  if (elapsed.inMinutes < 1) return (unit: AgeUnit.now, amount: 0);
  if (elapsed.inHours < 1) {
    return (unit: AgeUnit.minutes, amount: elapsed.inMinutes);
  }
  if (elapsed.inDays < 1) return (unit: AgeUnit.hours, amount: elapsed.inHours);
  if (elapsed.inDays < 2) return (unit: AgeUnit.yesterday, amount: 1);
  return (unit: AgeUnit.days, amount: elapsed.inDays);
}
