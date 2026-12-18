import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

/// The host's notification source. The shell lists [notifications], newest
/// first, and forwards the user's choices. Notify listeners on any change.
abstract interface class NotificationProvider implements Listenable {
  List<DesktopNotification> get notifications;

  /// The device or account the notifications come from, such as Pixel 9.
  /// The panel shows it beside settings that apply there.
  String? get source;

  /// Null hides Do Not Disturb because the host can't change it.
  bool? get doNotDisturb;
  void setDoNotDisturb(bool value);

  /// Called when the user selects a notification. The shell then activates
  /// its app. The host decides whether to dismiss it.
  void open(NotificationId id);
  void perform(NotificationId id, String action);

  /// Complete normally once the reply is sent. Throw to keep the draft in the
  /// panel and tell the user that it wasn't sent.
  Future<void> reply(NotificationId id, String text);
  void dismiss(NotificationId id);
  void clear();
}

/// Battery and similar status for the device that runs the apps.
abstract interface class SystemStatus implements Listenable {
  /// Null hides battery status, for example on a desktop computer.
  BatteryStatus? get battery;
}

/// A complete in-memory provider for demos, tests and hosts that raise
/// notifications themselves. Pass callbacks to act on the user's choices.
class MemoryNotifications extends ChangeNotifier
    implements NotificationProvider {
  MemoryNotifications({
    this.source,
    this._doNotDisturb,
    this.onOpen,
    this.onAction,
    this.onReply,
    this.dismissOnOpen = true,
  });

  @override
  final String? source;
  final ValueChanged<DesktopNotification>? onOpen;
  final void Function(DesktopNotification notification, String action)?
  onAction;
  final Future<void> Function(DesktopNotification notification, String text)?
  onReply;
  final bool dismissOnOpen;

  final _items = <DesktopNotification>[];
  bool? _doNotDisturb;

  @override
  List<DesktopNotification> get notifications => List.unmodifiable(_items);

  @override
  bool? get doNotDisturb => _doNotDisturb;

  @override
  void setDoNotDisturb(bool value) {
    if (_doNotDisturb == null || _doNotDisturb == value) return;
    _doNotDisturb = value;
    notifyListeners();
  }

  DesktopNotification? find(NotificationId id) =>
      _items.where((item) => item.id == id).firstOrNull;

  /// Add a notification, or replace the one with the same ID and move it to
  /// the top.
  void post(DesktopNotification notification) {
    _items
      ..removeWhere((item) => item.id == notification.id)
      ..insert(0, notification);
    notifyListeners();
  }

  @override
  void open(NotificationId id) {
    final item = find(id);
    if (item == null) return;
    onOpen?.call(item);
    if (dismissOnOpen) dismiss(id);
  }

  @override
  void perform(NotificationId id, String action) {
    if (find(id) case final item?) onAction?.call(item, action);
  }

  @override
  Future<void> reply(NotificationId id, String text) async {
    final item = find(id);
    if (item == null || !item.canReply) {
      throw StateError('This notification no longer accepts replies');
    }
    await onReply?.call(item, text);
  }

  @override
  void dismiss(NotificationId id) {
    final before = _items.length;
    _items.removeWhere((item) => item.id == id);
    if (_items.length != before) notifyListeners();
  }

  @override
  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}

/// A [SystemStatus] whose values the host sets, for example from a platform
/// channel or a simulation.
class MemorySystemStatus extends ChangeNotifier implements SystemStatus {
  MemorySystemStatus({this._battery});

  BatteryStatus? _battery;

  @override
  BatteryStatus? get battery => _battery;
  set battery(BatteryStatus? value) {
    if (value == _battery) return;
    _battery = value;
    notifyListeners();
  }
}
