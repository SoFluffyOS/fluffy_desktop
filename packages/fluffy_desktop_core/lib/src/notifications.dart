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
    this.ongoing = false,
    this.progress,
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

  /// Live status rather than news, such as a download, directions, a call
  /// or a running service. It can't be dismissed, Clear all leaves it, and
  /// it isn't counted as new.
  final bool ongoing;

  /// The bar of a download or other work under way, if it has one.
  final NotificationProgress? progress;

  bool get canReply => replyHint != null;
}

/// How far a piece of work has come: [current] of [max], or under way
/// without a known end.
class NotificationProgress {
  const NotificationProgress({required this.current, required this.max});

  /// Work under way whose end isn't known.
  const NotificationProgress.indeterminate() : current = 0, max = 0;

  final int current, max;

  bool get indeterminate => max <= 0;

  /// From 0 to 1, or null when [indeterminate].
  double? get fraction {
    if (indeterminate) return null;
    return (current / max).clamp(0, 1).toDouble();
  }

  @override
  bool operator ==(Object other) =>
      other is NotificationProgress &&
      other.current == current &&
      other.max == max;

  @override
  int get hashCode => Object.hash(current, max);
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
