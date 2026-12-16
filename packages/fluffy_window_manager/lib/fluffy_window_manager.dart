import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

abstract interface class ApplicationProvider {
  Iterable<Application> get applications;
  Future<WindowSurface> launch(AppId app, WindowId window);
}

class WindowSurface {
  WindowSurface(
    this.content, {
    this.onSize,
    this.onFocus,
    this.onVisibility,
    this.onDispose,
  });
  final Widget content;
  final void Function(Size logicalSize, double pixelRatio)? onSize;
  final ValueChanged<bool>? onFocus, onVisibility;
  final VoidCallback? onDispose;
  Timer? _pending;
  bool _disposed = false;
  (Size, double)? _last;
  void resize(Size size, double ratio, {bool finalSize = false}) {
    if (_disposed || onSize == null) return;
    _pending?.cancel();
    if (_last == (size, ratio)) return;
    void send() {
      if (_last == (size, ratio)) return;
      _last = (size, ratio);
      onSize?.call(size, ratio);
    }

    if (finalSize || _last == null) {
      send();
    } else {
      _pending = Timer(const Duration(milliseconds: 80), send);
    }
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _pending?.cancel();
    onDispose?.call();
  }
}

class DesktopWindow extends ChangeNotifier {
  DesktopWindow._(
    this.id,
    this.app,
    this._normal,
    this._mode,
    this._hidden,
    this._area,
  );
  final WindowId id;
  final Application app;
  final focus = FocusScopeNode();
  Bounds _normal;
  WorkArea _area;
  Placement _mode;
  Placement _beforeMaximize = Placement.floating;
  bool _hidden;
  bool _active = false;
  WindowSurface? _surface;
  Object? _failure;
  int _generation = 0;
  WindowSurface? get surface => _surface;
  Object? get failure => _failure;
  bool get minimized => _hidden;
  bool get active => _active;
  Placement get placement => _mode;
  Bounds get bounds => _normal.place(_mode, _area);
  LayoutRecord get record => LayoutRecord(app.id, _normal, _mode, _hidden);
  void _change() => notifyListeners();
  @override
  void dispose() {
    _generation++;
    focus.dispose();
    _surface?.dispose();
    super.dispose();
  }
}

class DesktopController extends ChangeNotifier {
  DesktopController(this.provider, {this.store, this.onEvent});
  final ValueChanged<WindowEvent>? onEvent;
  void _emit(DesktopWindow w, WindowEventType type) {
    onEvent?.call((window: w.id, app: w.app.id, type: type));
  }

  final ApplicationProvider provider;
  final LayoutStore? store;
  final _windows = <DesktopWindow>[];
  List<DesktopWindow> get windows => List.unmodifiable(_windows);
  DesktopWindow? get active =>
      _windows.reversed.where((w) => !w.minimized).firstOrNull;
  DesktopWindow? getWindow(WindowId id) =>
      _windows.where((w) => w.id == id).firstOrNull;
  WorkArea _area = (width: 1024, height: 680);
  int _sequence = 0;
  Access _access = Access.available;
  Access get access => _access;

  void setAccess(Access value) {
    if (value == _access) return;
    _access = value;
    if (value != Access.available) {
      _clear();
    }
    notifyListeners();
  }

  void viewport(Size size) {
    final next = (width: size.width, height: size.height);
    if (_area == next) return;
    _area = next;
    for (final w in _windows) {
      w._area = next;
      w._change();
    }
  }

  WindowId? open(AppId id, {LayoutRecord? layout}) {
    if (access != Access.available) return null;
    final app = provider.applications.where((a) => a.id == id).firstOrNull;
    if (app == null) return null;
    final existing = _windows.where((w) => w.app.id == id).firstOrNull;
    if (!app.multiple && existing != null) {
      activate(existing.id);
      return existing.id;
    }
    final offset = (_windows.length % 5) * 32.0;
    final w = DesktopWindow._(
      WindowId(++_sequence),
      app,
      layout?.bounds ?? Bounds(28 + offset, 24 + offset, 600, 440),
      layout?.placement ?? Placement.floating,
      layout?.minimized ?? false,
      _area,
    );
    _windows.add(w);
    _sync();
    _emit(w, WindowEventType.opened);
    if (_windows.contains(w)) _launch(w);
    return w.id;
  }

  Future<void> _launch(DesktopWindow w) async {
    final generation = ++w._generation;
    w._failure = null;
    w._change();
    late WindowSurface surface;
    try {
      surface = await provider.launch(w.app.id, w.id);
    } catch (error) {
      if (generation == w._generation) {
        w._failure = error;
        w._change();
        _emit(w, WindowEventType.failed);
      }
      return;
    }
    if (generation != w._generation) {
      surface.dispose();
      return;
    }
    w._surface = surface;
    surface.onVisibility?.call(!w.minimized);
    surface.onFocus?.call(w.active);
    w._change();
    _emit(w, WindowEventType.ready);
  }

  void retry(WindowId id) {
    final w = getWindow(id);
    if (w != null && w.failure != null) _launch(w);
  }

  void _sync() {
    final top = active;
    for (final w in _windows) {
      final selected = w == top;
      if (w.active != selected) {
        w._active = selected;
        w.surface?.onFocus?.call(selected);
        w._change();
      }
    }
    if (top != null && top.focus.context != null && !top.focus.hasFocus) {
      top.focus.requestFocus();
    }
    notifyListeners();
  }

  void activate(WindowId id) {
    final w = getWindow(id);
    if (w == null) return;
    if (w.minimized) {
      w._hidden = false;
      w.focus.canRequestFocus = true;
      w.surface?.onVisibility?.call(true);
    }
    if (w != active || w != _windows.last) {
      _windows.remove(w);
      _windows.add(w);
    }
    _sync();
  }

  void cycle() {
    final next = _windows.where((w) => !w.minimized).firstOrNull;
    if (next != null) activate(next.id);
  }

  void minimize(WindowId id) {
    final w = getWindow(id);
    if (w == null || w.minimized) return;
    w._hidden = true;
    w.surface?.onVisibility?.call(false);
    _sync();
  }

  void close(WindowId id) {
    final w = getWindow(id);
    if (w == null) return;
    _windows.remove(w);
    w.dispose();
    _sync();
    _emit(w, WindowEventType.closed);
  }

  void move(WindowId id, Offset delta) {
    final w = getWindow(id);
    if (w == null || w.placement != Placement.floating) return;
    w._normal = w.bounds.drag(delta.dx, delta.dy, _area);
    w._change();
  }

  void resize(WindowId id, int horizontal, int vertical, Offset delta) {
    final w = getWindow(id);
    if (w == null || w.placement != Placement.floating) return;
    w._normal = w.bounds.resize(
      horizontal,
      vertical,
      delta.dx,
      delta.dy,
      _area,
    );
    w._change();
  }

  void maximize(WindowId id) => _place(id, Placement.maximized);
  void snap(WindowId id, {required bool left}) =>
      _place(id, left ? Placement.left : Placement.right);
  void restore(WindowId id) {
    final w = getWindow(id);
    if (w == null) return;
    _place(
      id,
      w.minimized
          ? w.placement
          : w.placement == Placement.maximized
          ? w._beforeMaximize
          : Placement.floating,
    );
  }

  void _place(WindowId id, Placement mode) {
    final w = getWindow(id);
    if (w == null) return;
    if (mode == Placement.maximized && w._mode != mode) {
      w._beforeMaximize = w._mode;
    }
    w._mode = mode;
    w._change();
    activate(id);
  }

  void saveLayout() =>
      store?.write(LayoutRecord.encode(_windows.map((w) => w.record)));
  void restoreLayout() {
    if (access != Access.available) return;
    final records = LayoutRecord.decode(store?.read());
    // Match live instances once, preserving their contents and any unsaved extras.
    final remaining = [..._windows];
    for (final r in records) {
      final current = remaining.where((w) => w.app.id == r.app).firstOrNull;
      if (current == null) {
        open(r.app, layout: r);
        continue;
      }
      remaining.remove(current);
      _windows.remove(current);
      _windows.add(current);
      current._normal = r.bounds;
      current._mode = r.placement;
      current._beforeMaximize = Placement.floating;
      if (current.minimized != r.minimized) {
        current._hidden = r.minimized;
        current.surface?.onVisibility?.call(!r.minimized);
      }
      current._change();
    }
    if (records.isNotEmpty) _sync();
  }

  void _clear() {
    final closing = [..._windows];
    _windows.clear();
    for (final w in closing) {
      w.dispose();
      _emit(w, WindowEventType.closed);
    }
  }

  @override
  void dispose() {
    _clear();
    super.dispose();
  }
}

enum DesktopCommand {
  launcher('Show launcher', 'L'),
  cycle('Next window', 'Y'),
  close('Close window', 'K'),
  left('Snap left', 'H'),
  right('Snap right', 'M');

  const DesktopCommand(this.label, this.letter);
  final String label, letter;
}

// Restrict recording to modified letters, leaving typing, OS keys and Tab alone.
class DesktopKeymap extends ChangeNotifier {
  final _custom = <DesktopCommand, String>{};
  String letter(DesktopCommand command) => _custom[command] ?? command.letter;
  String label(DesktopCommand command) => 'Ctrl + Shift + ${letter(command)}';
  static String? chord(KeyEvent event) {
    final k = HardwareKeyboard.instance;
    if (event is! KeyDownEvent ||
        !k.isControlPressed ||
        !k.isShiftPressed ||
        k.isMetaPressed ||
        k.isAltPressed) {
      return null;
    }
    final key = event.logicalKey.keyLabel.toUpperCase();
    return RegExp(r'^[A-Z]$').hasMatch(key) ? key : null;
  }

  DesktopCommand? lookup(String? key) =>
      DesktopCommand.values.where((c) => letter(c) == key).firstOrNull;
  static bool reserved(String key) => 'NTWQRIJP'.contains(key);
  bool assign(DesktopCommand command, String key) {
    if (!RegExp(r'^[A-Z]$').hasMatch(key) || reserved(key)) return false;
    final used = lookup(key);
    if (used != null && used != command) return false;
    _custom[command] = key;
    notifyListeners();
    return true;
  }

  void reset() {
    _custom.clear();
    notifyListeners();
  }
}
