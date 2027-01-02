import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

import 'callbacks.dart';
import 'keymap.dart';
import 'surface.dart';

/// One window's observable state. Geometry changes notify only this window.
class DesktopWindow extends ChangeNotifier {
  DesktopWindow._(this.id, this._app, this._record, this._area, this._number);

  final WindowId id;

  /// The app it's listed under: see [DesktopController.giveTo].
  Application get app => _app;
  Application _app;

  /// The window's number among its app's open windows, from 1: the
  /// lowest that none of them had when it opened. Labels tell an app's
  /// windows apart by it. A dialog has the number of its window.
  int get number => _number;
  int _number;
  final focus = FocusScopeNode();
  LayoutRecord _record;
  WorkArea _area;

  /// The area without transient insets, which floating windows keep their
  /// gaps in.
  WorkArea? _normal;
  bool _active = false;

  /// The window this one stays in front of: see [DesktopController.belong].
  DesktopWindow? get owner => _owner;
  DesktopWindow? _owner;

  /// Which of it and its dialogs was in use when they were minimized.
  DesktopWindow? _used;

  /// Whether it belongs to [other], or to a window that does.
  bool belongsTo(DesktopWindow other) {
    for (var at = _owner; at != null; at = at._owner) {
      if (at == other) return true;
    }
    return false;
  }

  /// The size every window opens with, until this one got another.
  ({double width, double height})? _opened;

  /// Whether the person keeps it in front of the others: see
  /// [DesktopController.keepOnTop].
  bool get onTop => _record.onTop;

  /// Whether it is in front of the others now, itself or along with the
  /// window it belongs to. A maximized one would hide them all for good.
  bool get _above =>
      onTop && placement != Placement.maximized || (_owner?._above ?? false);

  /// The controller's current virtual desktop.
  int _current = 0;
  WindowSurface? _surface;
  Object? _failure;
  int _generation = 0;
  bool _closed = false;

  WindowSurface? get surface => _surface;
  Object? get failure => _failure;
  bool get minimized => _record.minimized;

  /// The virtual desktop the window is on, from 0.
  int get desktop => _record.desktop;

  /// Whether the window is on the desktop showing now.
  bool get onCurrentDesktop => _record.desktop == _current;

  /// Whether the window can be seen: on the current desktop and not
  /// minimized. A window on another desktop acts as a minimized one.
  bool get shown => !minimized && onCurrentDesktop;
  bool get active => _active;
  Placement get placement => _record.placement;
  Bounds get bounds =>
      _floating.place(placement, _area, normal: _normal, seams: _record.seams);

  /// Whether the edge [horizontal] × [vertical], each -1, 0 or 1, can be
  /// dragged to size the window. One that sits beside others only has those
  /// it shares with them.
  bool canResize(int horizontal, int vertical) {
    if (!resizable || horizontal == 0 && vertical == 0) return false;
    if (placement == Placement.floating) return true;
    return (horizontal == 0 ||
            placement.seamBeside(horizontal, _area) != null) &&
        (vertical == 0 || placement.seamAbove(vertical, _area) != null);
  }

  /// Where it floats, whatever it does now: as the person left it, but no
  /// smaller than its content can be.
  Bounds get _floating => _record.bounds.atLeast(_least.width, _least.height);

  /// The smallest the window can be with its content: see
  /// [DesktopController.limit].
  Size _least = Size.zero;
  LayoutRecord get record => _record;

  /// False while the window's content has one size only, as a dialog
  /// that can't be resized: it floats, and isn't maximized or snapped.
  bool get resizable => _surface?.fixedSize.value == null;

  void _update(LayoutRecord next) {
    _record = next;
    if (shown && !focus.canRequestFocus) {
      // What had the keyboard in the window has to be able to take it back
      // now: a scope forgets a child that can't when it's asked to focus.
      focus
        ..canRequestFocus = true
        ..descendantsAreFocusable = true;
    }
    _change();
  }

  /// Gives the focus to what had it in the window. When nothing had it yet,
  /// what asked for it with `autofocus` gets it: Flutter tries that once, as
  /// it's built, and passes over it in a window that is hidden then.
  void takeFocus() {
    if (focus.focusedChild == null) {
      for (final node in focus.descendants) {
        if (node.enclosingScope == focus &&
            node.canRequestFocus &&
            _autofocus(node)) {
          return node.requestFocus();
        }
      }
    }
    focus.requestFocus();
  }

  static bool _autofocus(FocusNode node) {
    final context = node.context;
    if (context?.widget case Focus(autofocus: true)) return true;
    final text = context?.findAncestorWidgetOfExactType<EditableText>();
    return text != null && text.focusNode == node && text.autofocus;
  }

  void _change() {
    if (!_closed) notifyListeners();
  }

  @override
  void dispose() {
    if (_closed) return;
    _closed = true;
    _generation++;
    // A popup can close and immediately replace a window while its child
    // still owns keyboard focus. Let the frame detach the child focus nodes
    // before disposing their scope. Surface ownership ends synchronously.
    if (focus.context?.mounted ?? false) {
      WidgetsBinding.instance.addPostFrameCallback((_) => focus.dispose());
    } else {
      focus.dispose();
    }
    _surface?.dispose();
    _surface = null;
    super.dispose();
  }
}

/// The host creates and disposes one controller per independent desktop.
/// Listen here for catalog, stack or active-window changes. Listen to each
/// [DesktopWindow] for its own content, position and size.
class DesktopController extends ChangeNotifier {
  DesktopController(this.provider, {this.store, this.onEvent});

  final ApplicationProvider provider;
  final LayoutStore? store;
  final ValueChanged<WindowEvent>? onEvent;

  /// The window used last is at the end.
  final _windows = <DesktopWindow>[];
  final _nextSlot = <AppId, int>{};
  final _recent = <AppId>[];
  final _commands = StreamController<DesktopCommand>.broadcast(sync: true);

  WorkArea _area = (width: 1024, height: 680);
  WorkArea? _launchArea;
  int _sequence = 0;
  Access _access = Access.available;
  bool _visible = true;
  bool _focused = true;
  bool _disposed = false;
  int _desktop = 0;
  int _desktops = 1;

  /// Ordered from back to front, including minimized windows and those on
  /// other desktops.
  List<DesktopWindow> get windows => List.unmodifiable(_stack);

  /// The same windows, the one used last first. Only windows kept on top
  /// make this another order than [windows].
  List<DesktopWindow> get recentWindows => List.unmodifiable(_windows.reversed);

  Iterable<DesktopWindow> get _stack => _windows
      .where((window) => !window._above)
      .followedBy(_windows.where((window) => window._above));
  List<AppId> get recentApps => List.unmodifiable(_recent);

  /// The window of the current desktop used last that isn't minimized, or
  /// the one chosen last, when only windows that belong to it came after.
  DesktopWindow? get active {
    final chosen = _chosen;
    for (final window in _windows.reversed) {
      if (!window.shown) continue;
      if (chosen == null || !chosen.shown || !window.belongsTo(chosen)) {
        return window;
      }
    }
    return null;
  }

  DesktopWindow? _chosen;

  /// The virtual desktop showing, from 0.
  int get desktop => _desktop;

  /// How many virtual desktops there are, at least one.
  int get desktops => _desktops;
  DesktopWindow? getWindow(WindowId id) =>
      _windows.where((w) => w.id == id).firstOrNull;
  WorkArea get workArea => _area;

  /// The [workArea] without what covers it for a while, such as the
  /// on-screen keyboard: what programs are to take for their screen.
  WorkArea get fullWorkArea => _launchArea ?? _area;
  Access get access => _access;

  void _emit(DesktopWindow window, WindowEventType type) {
    if (onEvent case final listener?) {
      notifyHost('reporting a window event', () {
        listener((window: window.id, app: window.app.id, type: type));
      });
    }
  }

  /// Remove sensitive surfaces immediately. Reconnecting never resurrects
  /// pending launches. A host may explicitly restore a saved layout afterwards.
  void setAccess(Access value) {
    if (_disposed || value == _access) return;
    _access = value;
    if (value != Access.available) {
      _clear();
      _recent.clear();
    }
    if (!_disposed) notifyListeners();
  }

  /// Presentation is separate from stacking. A launcher, an inactive host or
  /// another desktop taking keyboard focus can suspend a surface's input.
  void setSurfaceActivity({required bool visible, required bool focused}) {
    if (_disposed || (visible == _visible && focused == _focused)) return;
    _visible = visible;
    _focused = focused;
    for (final window in windows) {
      _updateActivity(window);
    }
  }

  void _updateActivity(DesktopWindow window) {
    window.surface?.setActivity(
      // The active one has the keyboard, even where its dialog covers it.
      visible: _visible && window.shown && (window.active || !_covered(window)),
      focused: _focused && window.active,
    );
  }

  /// Whether a shown window in front of [window] covers all of it, as a
  /// maximized one does: nothing of it can be seen, so its surface can
  /// stop drawing, as a minimized one's does.
  bool _covered(DesktopWindow window) {
    final behind = window.bounds;
    return _stack
        .skipWhile((other) => other != window)
        .skip(1)
        .any((front) => front.shown && front.bounds.covers(behind));
  }

  /// A window moved or changed size, or the work area did: what each one
  /// covers changes with it.
  void _updateCovering() {
    for (final window in _windows) {
      _updateActivity(window);
    }
  }

  /// [transient] insets (such as an on-screen keyboard) constrain the live
  /// windows but should not become the normal size of newly opened windows:
  /// that's [normal], the size without them, when it isn't known yet, as when
  /// the desktop starts while another app's keyboard is still open.
  void viewport(Size size, {bool transient = false, Size? normal}) {
    if (_disposed || !size.isFinite || size.width < 0 || size.height < 0) {
      return;
    }
    final next = (width: size.width, height: size.height);
    if (!transient) {
      _launchArea = next;
    } else if (_launchArea?.width != size.width) {
      _launchArea = normal == null
          ? next
          : (width: normal.width, height: normal.height);
    }
    if (_area == next) return;
    _area = next;
    for (final window in windows) {
      window._area = next;
      window._normal = _launchArea;
      window._change();
    }
    _updateCovering();
  }

  Application? _resolve(AppId id) =>
      provider.applications.where((app) => app.id == id).firstOrNull;

  /// Returns null for unknown or unavailable apps. A window exists immediately
  /// so its pending launch can be moved, minimized or closed. An app with an
  /// [Application.onOpen] opens there instead, which gives null too.
  WindowId? open(AppId id, {LayoutRecord? layout}) {
    if (_disposed || access != Access.available) return null;
    final app = _resolve(id);
    if (app == null || (layout != null && layout.app != id)) return null;
    if (app.onOpen case final elsewhere?) {
      // A layout only puts windows back.
      if (layout == null) elsewhere();
      return null;
    }
    final existing = _windows.where((w) => w.app.id == id).firstOrNull;
    if (!app.multiple && existing != null) {
      activate(existing.id);
      return existing.id;
    }
    final window = _create(app, layout, desktop: _desktop);
    _sync();
    _start(window);
    return window.id;
  }

  /// Shows virtual desktop [index], and its front window. False when there
  /// is no such desktop.
  bool showDesktop(int index) {
    if (_disposed || index < 0 || index >= _desktops) return false;
    if (index == _desktop) return true;
    _setDesktop(index);
    _sync();
    return true;
  }

  void _setDesktop(int index) {
    _desktop = index;
    for (final window in _windows) {
      final was = window.onCurrentDesktop;
      window._current = index;
      if (window.onCurrentDesktop == was) continue;
      // Its frame turns focusable when it rebuilds; the active window
      // takes focus before that.
      if (window.shown) {
        window.focus
          ..canRequestFocus = true
          ..descendantsAreFocusable = true;
      }
      window._change();
    }
  }

  /// Adds a virtual desktop at the end and returns its index, or null at
  /// [LayoutRecord.maxDesktops]. The current desktop stays.
  int? addDesktop() {
    if (_disposed || _desktops >= LayoutRecord.maxDesktops) return null;
    _desktops++;
    notifyListeners();
    return _desktops - 1;
  }

  /// Closes virtual desktop [index]. Its windows join the desktop before
  /// it, or the next one for the first; nothing closes. The last desktop
  /// stays.
  void closeDesktop(int index) {
    if (_disposed || _desktops <= 1 || index < 0 || index >= _desktops) {
      return;
    }
    final into = index == 0 ? 0 : index - 1;
    for (final window in _windows) {
      final at = window.desktop;
      if (at == index) {
        window._update(_joined(window, window.record.onDesktop(into)));
      } else if (at > index) {
        window._update(window.record.onDesktop(at - 1));
      }
    }
    _desktops--;
    _setDesktop(
      _desktop > index || (_desktop == index && index > 0)
          ? _desktop - 1
          : _desktop,
    );
    // Windows on the current desktop may have moved without its index
    // changing.
    for (final window in _windows) {
      window._change();
    }
    _sync();
  }

  /// Moves [id] to virtual desktop [index]; one past the last adds a
  /// desktop. With [follow], that desktop shows and the window is active.
  /// False when it can't move there.
  bool moveToDesktop(WindowId id, int index, {bool follow = false}) {
    final window = getWindow(id);
    if (window == null || index < 0) return false;
    if (index == _desktops && addDesktop() == null) return false;
    if (index >= _desktops) return false;
    for (final one in _familyOf(window)) {
      if (index != one.desktop) {
        one._update(_joined(one, one.record.onDesktop(index)));
      }
    }
    if (follow) {
      _setDesktop(index);
      activate(id);
    } else {
      _sync();
    }
    return true;
  }

  /// Start a new workspace once the first usable viewport is known. A wide
  /// desktop has room for a companion on the left. Compact desktops start
  /// with one large primary window, leaving the companion in the launcher.
  void openWorkspace(AppId primary, {AppId? companion}) {
    if (_disposed ||
        _windows.isNotEmpty ||
        _resolve(primary) == null ||
        _area.width <= 0 ||
        _area.height <= 0) {
      return;
    }
    // A keyboard that is open now covers the windows, but doesn't size them.
    final area = fullWorkArea;
    final width = area.width;
    final height = area.height;
    final split =
        companion != null &&
        companion != primary &&
        _resolve(companion) != null &&
        width >= 840 &&
        height >= Bounds.minimumHeight + 24;
    void placeInitial(AppId id, Bounds rectangle) {
      open(
        id,
        layout: LayoutRecord(
          id,
          rectangle.fit(area),
          Placement.floating,
          false,
        ),
      );
    }

    if (split) {
      final pane = width / 2 - 24;
      placeInitial(companion, Bounds(16, 16, pane, height - 20));
      placeInitial(primary, Bounds(width / 2 + 8, 16, pane, height - 20));
    } else if (width < 840) {
      final inset = width < 600 ? 8.0 : 16.0;
      placeInitial(
        primary,
        Bounds(inset, inset, width - 2 * inset, height - inset - 8),
      );
    } else {
      open(primary);
    }
  }

  DesktopWindow _create(
    Application app,
    LayoutRecord? layout, {
    required int desktop,
  }) {
    final offset = (_windows.length % 5) * 32.0;
    final normal = fullWorkArea;
    final record = LayoutRecord(
      app.id,
      layout?.bounds ??
          (normal.width < 600
              ? Bounds(8, 8, normal.width - 16, normal.height - 16).fit(normal)
              : Bounds(28 + offset, 24 + offset, 600, 440)),
      layout?.placement ?? Placement.floating,
      layout?.minimized ?? false,
      slot: _slotFor(app, layout?.slot),
      beforeMaximize: layout?.beforeMaximize ?? Placement.floating,
      desktop: desktop,
      seams: layout?.seams ?? const {},
      onTop: layout?.onTop ?? false,
    );
    final window =
        DesktopWindow._(
            WindowId(++_sequence),
            app,
            record,
            _area,
            _numberFor(app),
          )
          .._normal = _launchArea
          .._current = _desktop;
    // On a narrow screen it fills the width, whatever its content wants.
    if (layout == null && normal.width >= 600) {
      window._opened = (
        width: record.bounds.width,
        height: record.bounds.height,
      );
    }
    _windows.add(window);
    _chosen = null;
    return window;
  }

  /// The layout slot for one more window of [app]: [wanted] if it's free.
  int? _slotFor(Application app, [int? wanted]) {
    if (!app.multiple) return null;
    final next = _nextSlot[app.id] ?? 0;
    var slot = wanted ?? next;
    if (_windows.any((w) => w.app.id == app.id && w.record.slot == slot)) {
      slot = next;
    }
    if (slot >= next) _nextSlot[app.id] = slot + 1;
    return slot;
  }

  /// The lowest number no window of [app] has.
  int _numberFor(Application app) {
    final taken = {
      for (final other in _windows)
        if (other.app.id == app.id && other.owner == null) other.number,
    };
    var number = 1;
    while (taken.contains(number)) {
      number++;
    }
    return number;
  }

  void _start(DesktopWindow window) {
    if (window._closed) return;
    _emit(window, WindowEventType.opened);
    if (!window._closed) unawaited(_launch(window));
  }

  Future<void> _launch(DesktopWindow window) async {
    final generation = ++window._generation;
    window._failure = null;
    window._change();
    late final WindowSurface surface;
    try {
      surface = await provider.launch(window.app.id, window.id);
    } catch (error) {
      if (generation != window._generation) return;
      window._failure = error;
      window._change();
      if (!window._closed) _emit(window, WindowEventType.failed);
      return;
    }
    if (generation != window._generation) {
      surface.dispose();
      return;
    }
    window._surface = surface;
    _updateActivity(window);
    window._change();
    if (!window._closed) _emit(window, WindowEventType.ready);
  }

  void retry(WindowId id) {
    final window = getWindow(id);
    if (window != null && window.failure != null) unawaited(_launch(window));
  }

  /// Starts [id]'s app again in the same window, where it is: its content
  /// goes, and the app's provider is asked for new content, as when the
  /// window opened. For an app whose content ended, such as one whose
  /// device went away and came back.
  void relaunch(WindowId id) {
    final window = getWindow(id);
    if (window == null || window._closed) return;
    final ended = window._surface;
    window._surface = null;
    ended?.dispose();
    unawaited(_launch(window));
  }

  void _sync() {
    final top = active;
    if (top != null) {
      _recent.remove(top.app.id);
      _recent.insert(0, top.app.id);
      if (_recent.length > 8) _recent.removeLast();
    }
    for (final window in windows) {
      if (window._closed) continue;
      final selected = window == active;
      if (window.active != selected) {
        window._active = selected;
        window._change();
      }
      _updateActivity(window);
    }
    if (_disposed) return;
    final target = active;
    if (_visible &&
        _focused &&
        target != null &&
        target.focus.context != null &&
        !target.focus.hasFocus) {
      target.takeFocus();
    }
    notifyListeners();
  }

  /// Lists [id] under [app] from now on: its icon and name, its place in the
  /// dock. Its content stays. For a host that learns only after a window
  /// opened which program it belongs to.
  void giveTo(WindowId id, AppId app) {
    final window = getWindow(id), next = _resolve(app);
    if (window == null || next == null || window.app.id == app) return;
    final slot = _slotFor(next);
    final owner = window.owner;
    final number = owner?.app.id == app ? owner!.number : _numberFor(next);
    window
      .._app = next
      .._number = number
      .._update(window.record.givenTo(app, slot: slot));
    _sync();
  }

  /// Brings [id] to the front, from another desktop too: that desktop
  /// shows.
  ///
  /// One that was minimized comes back with its dialogs, and the one of
  /// them that was in use is again.
  void activate(WindowId id) {
    var window = getWindow(id);
    if (window == null) return;
    if (window.minimized) {
      final used = window._used;
      window._used = null;
      if (used != null && !used._closed && used.belongsTo(window)) {
        window = used;
      }
    }
    if (!window.onCurrentDesktop) _setDesktop(window.desktop);
    for (final one in _familyOf(window)) {
      if (one.minimized) {
        one._update(_joined(one, one.record.withVisibility(true)));
      }
    }
    _chosen = window;
    final family = [
      window,
      for (final other in _windows)
        if (other.belongsTo(window)) other,
    ];
    _windows
      ..removeWhere(family.contains)
      ..addAll(family);
    _sync();
  }

  /// The window [window] belongs to in the end, and all that belong to
  /// that one: they come, go and change desktop together.
  List<DesktopWindow> _familyOf(DesktopWindow window) {
    var head = window;
    while (head.owner != null) {
      head = head.owner!;
    }
    return [
      for (final other in _windows)
        if (other == head || other.belongsTo(head)) other,
    ];
  }

  /// Keeps [id] in front of the window [to] from now on, as its dialog,
  /// whichever of them has the keyboard. They minimize and move to another
  /// desktop as one, and share a place in the dock.
  void belong(WindowId id, {required WindowId to}) {
    final window = getWindow(id), owner = getWindow(to);
    if (window == null ||
        owner == null ||
        window == owner ||
        owner.belongsTo(window)) {
      return;
    }
    window._owner = owner;
    if (window.app.id == owner.app.id) window._number = owner.number;
    if (_windows.indexOf(window) < _windows.indexOf(owner)) {
      _windows
        ..remove(window)
        ..insert(_windows.indexOf(owner) + 1, window);
    }
    _sync();
  }

  /// Keeps [id] in front of the other windows, whichever has the keyboard,
  /// or lets them cover it again. Maximized, it gives way to them.
  void keepOnTop(WindowId id, {required bool on}) {
    final window = getWindow(id);
    if (window == null || window.onTop == on) return;
    window._update(window.record.keptOnTop(on));
    _sync();
  }

  /// Cycle through the current desktop's visible windows in stacking
  /// order.
  void cycle() {
    final next = _windows.where((w) => w.shown).firstOrNull;
    if (next != null) activate(next.id);
  }

  void minimize(WindowId id) {
    final window = getWindow(id);
    if (window == null || window.minimized) return;
    final family = _familyOf(window), used = active;
    for (final one in family) {
      one._used = used != null && used.belongsTo(one) ? used : null;
    }
    for (final one in family) {
      if (!one.minimized) one._update(one.record.withVisibility(false));
    }
    _sync();
  }

  /// The person asks to close [id]. Its surface may keep it open with
  /// [WindowSurface.onCloseRequest] until its provider calls [close].
  void requestClose(WindowId id) {
    final window = getWindow(id);
    if (window == null) return;
    if (window.surface?.onCloseRequest?.call() == false) return;
    close(id);
  }

  /// Closes [id] at once.
  void close(WindowId id) {
    final window = getWindow(id);
    if (window == null) return;
    _windows.remove(window);
    if (_chosen == window) _chosen = null;
    for (final other in _windows) {
      if (other._owner != window) continue;
      if (window._owner == null) other._number = _numberFor(other.app);
      other._owner = window._owner;
    }
    window.dispose();
    _sync();
    _emit(window, WindowEventType.closed);
  }

  void move(WindowId id, Offset delta) {
    final window = getWindow(id);
    if (window == null ||
        window.placement != Placement.floating ||
        !delta.isFinite) {
      return;
    }
    _float(window, window.bounds.drag(delta.dx, delta.dy, _area));
  }

  /// Dragging a snapped caption restores the previous size under the pointer.
  void dragTo(
    WindowId id,
    Offset point, {
    required double fraction,
    required double captionY,
  }) {
    final window = getWindow(id);
    if (window == null ||
        !point.isFinite ||
        !fraction.isFinite ||
        !captionY.isFinite) {
      return;
    }
    final bounds = window._floating.anchor(
      point.dx,
      point.dy,
      fraction,
      captionY,
      _area,
    );
    _float(window, bounds);
  }

  void _float(DesktopWindow window, Bounds bounds) {
    final wasFloating = window.placement == Placement.floating;
    if (wasFloating && window.bounds == bounds) return;
    final record = wasFloating
        ? window.record
        : window.record.place(Placement.floating);
    // A horizontal drag while an IME covers the lower part of a window
    // must not turn its constrained height into a permanent resize.
    final normal = fullWorkArea;
    if (_area.height < normal.height) {
      final floating = window._floating;
      final constrained = floating.squeeze(normal, _area);
      final preferred = floating.fit(normal);
      if (bounds.height == constrained.height) {
        bounds = Bounds(
          bounds.x,
          bounds.y == constrained.y ? preferred.y : bounds.y,
          bounds.width,
          preferred.height,
        );
      }
    }
    window._update(record.withBounds(bounds));
    if (!wasFloating) {
      activate(window.id);
      return;
    }

    _updateCovering();
  }

  /// Drags an edge or a corner of a window by [delta]. Where it shares the
  /// edge with the windows beside it, they all change.
  void resize(WindowId id, int horizontal, int vertical, Offset delta) {
    final window = getWindow(id);
    if (window == null ||
        !delta.isFinite ||
        !window.canResize(horizontal, vertical)) {
      return;
    }
    if (window.placement != Placement.floating) {
      final (beside, above) = (
        window.placement.seamBeside(horizontal, _area),
        window.placement.seamAbove(vertical, _area),
      );
      if (beside != null) _moveSeam(window, beside, horizontal, delta.dx);
      if (above != null) _moveSeam(window, above, vertical, delta.dy);
      _updateCovering();
      return;
    }
    _float(
      window,
      window.bounds.resize(
        horizontal,
        vertical,
        delta.dx,
        delta.dy,
        _area,
        leastWidth: window._least.width,
        leastHeight: window._least.height,
      ),
    );
  }

  /// Moves [seam], at the left or top of [window] with [side] -1 and at its
  /// right or bottom with 1, as far as the windows beside it let it.
  void _moveSeam(DesktopWindow window, Seam seam, int side, double by) {
    final across = seam != Seam.left && seam != Seam.right;
    final size = across ? _area.width : _area.height;
    final minimum = across ? Bounds.minimumWidth : Bounds.minimumHeight;
    (double, double) span(Bounds bounds) =>
        across ? (bounds.x, bounds.right) : (bounds.y, bounds.bottom);
    final beside = [
      for (final other in _windows)
        if (other.desktop == window.desktop) other,
    ];

    final (start, end) = span(window.bounds);
    final now = side < 0 ? start : end;
    var low = minimum, high = size - minimum;
    if (seam == Seam.first || seam == Seam.second) {
      // The middle third keeps its room, also while nothing is there.
      final (first, second) = span(
        window.bounds.place(
          Placement.middleThird,
          _area,
          seams: window.record.seams,
        ),
      );
      if (seam == Seam.first) high = second - minimum;
      if (seam == Seam.second) low = first + minimum;
    }
    for (final other in beside) {
      if (!other.shown) continue;
      final (start, end) = span(other.bounds);
      final least = math.max(
        minimum,
        across ? other._least.width : other._least.height,
      );
      Seam? at(int side) => across
          ? other.placement.seamBeside(side, _area)
          : other.placement.seamAbove(side, _area);
      if (at(1) == seam) low = math.max(low, start + least);
      if (at(-1) == seam) high = math.min(high, end - least);
    }
    // One that has less than it needs already stays as it is.
    low = math.min(low, now);
    high = math.max(high, now);
    final next = (now + by).clamp(low, high).toDouble();
    if (next == now) return;
    for (final other in beside) {
      if (!_seamsOf(other.record).contains(seam)) continue;
      other._update(
        other.record.between({...other.record.seams, seam: next / size}),
      );
    }
  }

  /// The seams [record] sits between, or will once it isn't maximized.
  static Set<Seam> _seamsOf(LayoutRecord record) =>
      (record.placement == Placement.maximized
              ? record.beforeMaximize
              : record.placement)
          .seams;

  /// [next] for [window], between the same seams as the windows it gets
  /// beside. Where there are none, they stay where it had them, or are even
  /// again when it's [fresh] there.
  LayoutRecord _joined(
    DesktopWindow window,
    LayoutRecord next, {
    bool fresh = false,
  }) {
    final seams = <Seam, double>{};
    for (final seam in _seamsOf(next)) {
      final beside = _windows.reversed
          .where(
            (other) =>
                other != window &&
                !other.minimized &&
                other.desktop == next.desktop &&
                other.placement.seams.contains(seam),
          )
          .firstOrNull;
      final at = beside != null
          ? beside.record.seams[seam]
          : fresh
          ? null
          : next.seams[seam];
      if (at != null) seams[seam] = at;
    }
    return next.between(seams);
  }

  /// Where [id] would be if it were placed by [mode] now.
  Bounds? boundsAt(WindowId id, Placement mode) {
    final window = getWindow(id);
    if (window == null) return null;
    final record = _joined(window, window.record.place(mode), fresh: true);
    return window._floating.place(mode, _area, seams: record.seams);
  }

  /// Keeps a window at least as big as [least], frame and all, while it
  /// floats and as far as the work area allows. The size the person gave it
  /// stays saved, for when its content needs less.
  void limit(WindowId id, Size least) {
    final window = getWindow(id);
    if (window == null || !least.isFinite || window._least == least) return;
    window._least = least;
    window._change();
    _updateCovering();
  }

  /// Gives a floating window [size], keeping its centre where the work
  /// area allows.
  void fit(WindowId id, Size size) {
    final window = getWindow(id);
    if (window == null ||
        window.placement != Placement.floating ||
        !size.isFinite) {
      return;
    }
    final now = window.bounds;
    if (now.width == size.width && now.height == size.height) return;
    _float(
      window,
      Bounds(
        now.x + (now.width - size.width) / 2,
        now.y + (now.height - size.height) / 2,
        size.width,
        size.height,
      ).fit(_area),
    );
  }

  /// Whether [id] has the size every window opens with: it floats, and
  /// neither the person nor its content gave it another.
  bool unsized(WindowId id) {
    final window = getWindow(id);
    return window != null &&
        window.placement == Placement.floating &&
        window._opened ==
            (
              width: window.record.bounds.width,
              height: window.record.bounds.height,
            );
  }

  /// Gives a window that is still [unsized] the [size] its content would
  /// rather open at, with a gap to the desktop's edges: from its top-left
  /// corner, and a dialog around its centre. False when it's left alone.
  bool openAt(WindowId id, Size size) {
    final window = getWindow(id);
    if (window == null || !size.isFinite || size.isEmpty || !unsized(id)) {
      return false;
    }
    window._opened = null;
    final now = window.record.bounds, area = fullWorkArea;
    final width = math.min(
      math.max(size.width, Bounds.minimumWidth),
      area.width - _edge * 2,
    );
    final height = math.min(
      math.max(size.height, Bounds.minimumHeight),
      area.height - _edge * 2,
    );
    final centred = window.owner != null;
    final x = centred ? now.x + (now.width - width) / 2 : now.x;
    final y = centred ? now.y + (now.height - height) / 2 : now.y;
    final next = Bounds(
      math.max(_edge, math.min(x, area.width - _edge - width)),
      math.max(_edge, math.min(y, area.height - _edge - height)),
      width,
      height,
    ).fit(area);
    if (next == now) return false;
    window._update(window.record.withBounds(next));
    _updateCovering();
    return true;
  }

  /// What a window leaves free beside it when it opens at its own size.
  static const _edge = 16.0;

  /// Makes a floating window at least [size], from where it is and as far as
  /// the work area allows. False when that changes nothing.
  bool grow(WindowId id, Size size) {
    final window = getWindow(id);
    if (window == null ||
        window.placement != Placement.floating ||
        !window.resizable ||
        !size.isFinite) {
      return false;
    }
    // Not for the room an on-screen keyboard leaves, which it has for now.
    final now = window._floating;
    final next = Bounds(
      now.x,
      now.y,
      math.max(now.width, size.width),
      math.max(now.height, size.height),
    ).fit(fullWorkArea);
    if (next == now) return false;
    window._update(window.record.withBounds(next));
    _updateCovering();
    return true;
  }

  /// Centres a floating window over [over], as a dialog over the window
  /// it belongs to, inside the work area.
  void centreOver(WindowId id, WindowId over) {
    final window = getWindow(id), owner = getWindow(over);
    if (window == null ||
        owner == null ||
        window == owner ||
        window.placement != Placement.floating) {
      return;
    }
    final now = window.bounds, centre = owner.bounds;
    _float(
      window,
      Bounds(
        centre.x + (centre.width - now.width) / 2,
        centre.y + (centre.height - now.height) / 2,
        now.width,
        now.height,
      ).fit(_area),
    );
  }

  /// Puts a floating window in the lower right corner, as wide as a quarter
  /// of the desktop and in the shape of [aspect]: out of the way, as a video
  /// that plays along.
  void tuck(WindowId id, {double aspect = 16 / 9}) {
    final window = getWindow(id);
    if (window == null ||
        window.placement != Placement.floating ||
        !aspect.isFinite ||
        aspect <= 0) {
      return;
    }
    const gap = 16.0;
    final area = fullWorkArea;
    // No smaller than a window gets, in its own shape.
    final least = math.max(Bounds.minimumWidth, Bounds.minimumHeight * aspect);
    final width = math.min(
      math.max(least, math.min(area.width / 4, 480.0)),
      area.width - gap * 2,
    );
    final height = width / aspect;
    _float(
      window,
      Bounds(
        area.width - gap - width,
        area.height - gap - height,
        width,
        height,
      ).fit(area),
    );
  }

  void maximize(WindowId id) => place(id, Placement.maximized);
  void snap(WindowId id, {required bool left}) =>
      place(id, left ? Placement.left : Placement.right);

  void restore(WindowId id) {
    final window = getWindow(id);
    if (window == null) return;
    // A minimized one only comes back.
    if (!window.minimized) {
      window._update(_joined(window, window.record.restore()));
    }
    activate(id);
  }

  void place(WindowId id, Placement mode) {
    final window = getWindow(id);
    if (window == null) return;
    if (mode != Placement.floating && !window.resizable) return;
    final next = window.record.place(mode);
    window._update(_joined(window, next, fresh: mode != Placement.maximized));
    activate(id);
  }

  /// Returns whether the host accepted the snapshot. A temporary [to] store
  /// lets a connection cycle keep a separate layout without overwriting the
  /// user's saved layout. Durable writes and their status belong to the host.
  bool saveLayout({LayoutStore? to}) {
    final target = to ?? store;
    if (_disposed || access != Access.available || target == null) return false;
    try {
      target.write(
        LayoutRecord.encode(
          _windows.map((w) => w.record),
          desktops: _desktops,
          current: _desktop,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  /// A null result means the adapter failed and a retry may help. An empty
  /// list means there are no supported windows to restore.
  List<LayoutRecord>? readLayout({LayoutStore? from}) => _read(from)?.records;

  ({List<LayoutRecord> records, int desktops, int current})? _read(
    LayoutStore? from,
  ) {
    if (_disposed || access != Access.available) {
      return (records: const [], desktops: 1, current: 0);
    }
    final String? snapshot;
    try {
      snapshot = (from ?? store)?.read();
    } catch (_) {
      return null;
    }
    final supported = {
      for (final app in provider.applications)
        if (app.restorable) app.id,
    };
    final desktops = LayoutRecord.decodeDesktops(snapshot);
    return (
      records: LayoutRecord.decode(snapshot)
          .where((record) => supported.contains(record.app))
          .toList(growable: false),
      desktops: desktops.count,
      current: desktops.current,
    );
  }

  /// Merge the saved layout with living instances. Existing drafts keep their
  /// own geometry even after z-order changes. Extra windows are never closed.
  bool restoreLayout({LayoutStore? from}) {
    final layout = _read(from);
    if (layout == null || layout.records.isEmpty) return false;
    final records = layout.records;
    // Desktops never shrink under living windows.
    _desktops = [
      layout.desktops,
      _desktops,
      for (final record in records) record.desktop + 1,
    ].reduce((a, b) => a > b ? a : b).clamp(1, LayoutRecord.maxDesktops);
    _setDesktop(layout.current.clamp(0, _desktops - 1));
    final remaining = [..._windows];
    final created = <DesktopWindow>[];
    final seenSingletons = <AppId>{};
    for (final record in records) {
      final app = _resolve(record.app);
      if (app == null || (!app.multiple && !seenSingletons.add(app.id))) {
        continue;
      }
      final current = remaining
          .where(
            (w) =>
                w.app.id == record.app &&
                (!app.multiple ||
                    record.slot == null ||
                    w.record.slot == record.slot),
          )
          .firstOrNull;
      if (current == null) {
        created.add(_create(app, record, desktop: record.desktop));
        continue;
      }
      remaining.remove(current);
      _windows.remove(current);
      _windows.add(current);
      _chosen = null;
      current._update(
        LayoutRecord(
          app.id,
          record.bounds,
          record.placement,
          record.minimized,
          slot: current.record.slot,
          beforeMaximize: record.beforeMaximize,
          desktop: record.desktop,
          seams: record.seams,
          onTop: record.onTop,
        ),
      );
    }
    _sync();
    for (final window in created) {
      _start(window);
    }
    return true;
  }

  /// Puts open windows where [places] has them, such as the
  /// [DesktopWindow.record]s they had the last time this screen showed them.
  /// Nothing opens or closes, and the order, minimized windows and desktops
  /// stay as they are. A window [places] doesn't know keeps its place.
  void arrange(Iterable<LayoutRecord> places) {
    if (_disposed) return;
    for (final window in windows) {
      final now = window.record;
      final place = places
          .where((r) => r.app == now.app && r.slot == now.slot)
          .firstOrNull;
      if (place == null) continue;
      window._update(
        LayoutRecord(
          now.app,
          place.bounds,
          place.placement,
          now.minimized,
          slot: now.slot,
          beforeMaximize: place.beforeMaximize,
          desktop: now.desktop,
          seams: place.seams,
          onTop: now.onTop,
        ),
      );
    }
    _updateCovering();
  }

  void _clear() {
    final closing = windows;
    _windows.clear();
    _chosen = null;
    for (final window in closing) {
      window.dispose();
      _emit(window, WindowEventType.closed);
    }
  }

  /// Commands the host asks the shell to run, as if their shortcuts were
  /// pressed: from a remote keyboard, a menu or a voice command.
  Stream<DesktopCommand> get commandRequests => _commands.stream;

  /// Asks the shell showing this desktop to run [command]. Nothing happens
  /// when no shell shows it, or the command does not apply now.
  void runCommand(DesktopCommand command) {
    if (_disposed) return;
    _commands.add(command);
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _clear();
    unawaited(_commands.close());
    super.dispose();
  }
}
