import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

/// An app dragged along the dock: where it would land, and how far the
/// others move aside for it. A pinned app moves among the pinned ones; an
/// open one dropped among them is pinned there.
class DockReorder extends ChangeNotifier {
  /// How far the pointer goes before a press becomes a drag.
  static const slop = 6.0;

  /// The dock's apps in order, each with how many icons it shows (one per
  /// window), the pinned ones first.
  List<(AppId, int)> _apps = const [];
  int _pinned = 0;

  AppId? _dragging;
  double _slot = 1, _delta = 0;
  bool _moved = false;
  int _to = 0;

  /// Whether the icons were just put in their new order: they take their
  /// places at once, with nothing left to slide.
  bool get settling => _settling;
  bool _settling = false;

  /// The app being dragged, once it moved past [slop].
  AppId? get dragging => _moved ? _dragging : null;

  /// Takes the dock's apps as it shows them, [pinned] of them pinned.
  void lay(List<(AppId, int)> apps, int pinned) {
    _apps = apps;
    _pinned = pinned;
  }

  int get _from => _apps.indexWhere((app) => app.$1 == _dragging);

  /// Starts dragging [app], whose icons are [slot] long each.
  void start(AppId app, double slot) {
    _dragging = app;
    _slot = slot;
    _delta = 0;
    _moved = false;
    _to = _from;
  }

  /// The pointer is [delta] along the dock from where the drag started.
  void update(double delta) {
    final from = _from;
    if (_dragging == null || from < 0) return;
    _delta = delta;
    if (!_moved && delta.abs() < slop) return;
    _moved = true;
    _to = _target(from);
    notifyListeners();
  }

  /// Where the dragged app lands among the others: past each whose middle
  /// its leading edge crossed, as the dock on a Mac does, kept among the
  /// pinned ones.
  int _target(int from) {
    var start = 0.0;
    for (final (_, count) in _apps.take(from)) {
      start += count;
    }
    final low = start * _slot + _delta;
    final high = low + _apps[from].$2 * _slot;
    var to = 0;
    var at = 0.0;
    for (final (i, (_, count)) in _apps.indexed) {
      final middle = (at + count / 2) * _slot;
      if (i < from && low >= middle || i > from && high > middle) to++;
      at += count;
    }
    if (from < _pinned) return to.clamp(0, _pinned - 1);
    // An open app stays where it is unless it lands among the pinned.
    if (to > _pinned) return from;
    return to;
  }

  /// Whether the open app at [from] lands among the pinned ones: before
  /// one of them, or, the first after them, dragged half a slot back.
  bool _pins(int from) =>
      from >= _pinned &&
      (_to < from || from == _pinned && _delta <= -_slot / 2);

  /// The apps in the order the drag would leave them.
  List<(AppId, int)> get _order {
    final from = _from;
    if (!_moved || from < 0) return _apps;
    final apps = [..._apps];
    final dragged = apps.removeAt(from);
    return apps..insert(_to, dragged);
  }

  /// How far [app]'s icons are from their place: with the pointer for the
  /// dragged one, a slot or more aside for those it passed.
  double shift(AppId app) {
    if (!_moved || _from < 0) return 0;
    if (app == _dragging) return _delta;
    double startIn(List<(AppId, int)> apps) {
      var at = 0.0;
      for (final (id, count) in apps) {
        if (id == app) return at;
        at += count;
      }
      return at;
    }

    return (startIn(_order) - startIn(_apps)) * _slot;
  }

  /// Ends the drag. Returns whether it moved past [slop], and the pinned
  /// apps' new order when the drop changed it.
  ({bool moved, List<AppId>? pinned}) end() {
    final moved = _moved;
    final from = _from;
    final order = _order;
    _dragging = null;
    _moved = false;
    if (!moved || from < 0) {
      notifyListeners();
      return (moved: moved, pinned: null);
    }
    final pins = _pins(from);
    if (_to == from && !pins) {
      notifyListeners();
      return (moved: true, pinned: null);
    }
    final pinned = [
      for (final (id, _) in order.take(_pinned + (pins ? 1 : 0))) id,
    ];
    _settling = true;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _settling = false;
    });
    return (moved: true, pinned: pinned);
  }

  /// Drops the drag, putting the icons back.
  void cancel() {
    _dragging = null;
    _moved = false;
    notifyListeners();
  }
}
