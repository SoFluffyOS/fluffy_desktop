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

extension BatteryDescription on BatteryStatus {
  bool get charging => power != PowerSource.battery;

  String get description => switch (power) {
    PowerSource.battery => 'On battery',
    PowerSource.charger => 'Charging',
    PowerSource.usb => 'Charging over USB',
    PowerSource.wireless => 'Charging wirelessly',
  };
}

/// Short relative times for a notification list: now, 4 min, 2 h, Yesterday
/// and 3 d. A time in the future reads as now.
String relativeTime(DateTime time, DateTime now) {
  final elapsed = now.difference(time);
  if (elapsed.inMinutes < 1) return 'now';
  if (elapsed.inHours < 1) return '${elapsed.inMinutes} min';
  if (elapsed.inDays < 1) return '${elapsed.inHours} h';
  if (elapsed.inDays < 2) return 'Yesterday';
  return '${elapsed.inDays} d';
}
