import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

import 'callbacks.dart';

/// Supply a fresh surface for every accepted launch. The controller owns each
/// result, even when a disconnect or close wins the race with the provider.
abstract interface class ApplicationProvider {
  Iterable<Application> get applications;
  Future<WindowSurface> launch(AppId app, WindowId window);
}

/// A stable Flutter subtree and the lifecycle callbacks for its backing view.
/// Closing a view never implies that a remote process should be terminated.
class WindowSurface {
  WindowSurface(
    this.content, {
    this.onSize,
    this.onFocus,
    this.onVisibility,
    this.onDispose,
    this.onCloseRequest,
    this.onPlacement,
    this.islands = false,
    this.titled = false,
    bool frameless = false,
  }) : frameless = ValueNotifier(frameless);

  final Widget content;

  /// Whether [content] draws the window's title bar itself, as a program
  /// with its own header bar does. The window then shows no title bar and
  /// gives [content] all of its area; [content] moves and sizes the window
  /// through [actions]. It may change while the window shows, as when a
  /// program started in it opens its window.
  final ValueNotifier<bool> frameless;

  /// [content]'s own size in points when it can't be resized, as a dialog
  /// of fixed size, or null. The window then fits it, keeping its centre,
  /// and offers no resize handles.
  final ValueNotifier<Size?> fixedSize = ValueNotifier(null);

  /// The smallest size in points [content] can take, as a program that
  /// hides its buttons below it. The window never shows smaller, as far as
  /// the work area allows; made bigger for it, it goes back to its own size
  /// when [content] needs less.
  final ValueNotifier<Size> minimumSize = ValueNotifier(Size.zero);

  /// The size in points [content] would rather open at, as a program that
  /// remembers how large it was, or null. The window takes it once, as far
  /// as the desktop has room: see [DesktopController.openAt].
  final ValueNotifier<Size?> openingSize = ValueNotifier(null);

  /// What [content] can do to its window while it shows: set by the
  /// desktop, null before then.
  WindowActions? actions;

  /// Told how the window is placed: floating, maximized or snapped to an
  /// edge or corner. Once when the window shows, then on each change.
  final ValueChanged<Placement>? onPlacement;

  /// Whether [content] lays out its own rounded islands, as a file browser
  /// does with its sidebar and folder. The window then gives it its whole
  /// body. Otherwise, where the desktop uses islands, the window holds
  /// [content] in one.
  final bool islands;

  /// Whether the title bar names what [title] says beside the app, as for a
  /// program of another system. Content that shows a heading of its own, as
  /// a file browser does, leaves it out.
  final bool titled;

  /// What the window shows, such as a document heading or a folder name.
  /// Content publishes it through [WindowSurface.maybeOf]. Empty means the
  /// application title alone describes the window.
  final ValueNotifier<String> title = ValueNotifier('');

  /// Buttons [content] adds to its window's title bar, before the
  /// window's own, as a program's keyboard switch. A narrow window leaves
  /// them out.
  final ValueNotifier<List<CaptionButton>> captionButtons = ValueNotifier(
    const [],
  );

  /// Whether [content] needs a key press that may be a shortcut of the
  /// desktop, as a game played with Ctrl, Shift and letters does. [content] then gets it while
  /// its window is active, and the desktop doesn't.
  bool Function(KeyEvent event)? claimsKey;

  /// The surface whose content contains [context], if any.
  static WindowSurface? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<WindowSurfaceScope>()?.surface;

  /// Logical content area, excluding the title bar. Convert to physical pixels
  /// by multiplying by the second argument when a backend needs pixel sizes.
  final void Function(Size logicalSize, double pixelRatio)? onSize;
  final ValueChanged<bool>? onFocus, onVisibility;
  final VoidCallback? onDispose;

  /// Asked when the person closes the window, from its title bar, menu or
  /// shortcut. Returning false keeps it open, as a program that asks about
  /// unsaved work first does; its provider closes it later with
  /// `DesktopController.close`.
  final bool Function()? onCloseRequest;

  static const _interval = Duration(milliseconds: 80);
  Timer? _timer;
  bool _disposed = false;
  bool? _focused, _visible;
  (Size, double)? _last, _pending;

  /// Throttle expensive updates during continuous resize. Do not restart the
  /// timer on each change, which would starve a stream until the drag ends.
  void resize(Size size, double ratio, {bool finalSize = false}) {
    if (_disposed || onSize == null) return;
    _pending = (size, ratio);
    if (_visible == false) return;
    if (finalSize || _last == null || _pending == _last) {
      flushSize();
      return;
    }
    _timer ??= Timer(_interval, flushSize);
  }

  /// Send the latest distinct size immediately on pointer release.
  void flushSize() {
    _timer?.cancel();
    _timer = null;
    if (_visible == false) return;
    final next = _pending;
    _pending = null;
    if (_disposed || next == null || _last == next) return;
    _last = next;
    if (onSize case final listener?) {
      notifyHost('resizing a surface', () => listener(next.$1, next.$2));
    }
  }

  /// Stop input before hiding a surface. Reveal it before restoring focus.
  void setActivity({required bool visible, required bool focused}) {
    if (_disposed) return;
    final active = visible && focused;
    if (!active) _focus(false);
    if (_disposed) return;
    if (visible != _visible) {
      _visible = visible;
      if (!visible) {
        _timer?.cancel();
        _timer = null;
      }
      _visibilityChanged(visible);
      if (visible) flushSize();
    }
    if (active && !_disposed && _visible == true) _focus(true);
  }

  void _focus(bool focused) {
    if (focused == _focused) return;
    _focused = focused;
    if (onFocus case final listener?) {
      notifyHost('changing surface focus', () => listener(focused));
    }
  }

  void _visibilityChanged(bool visible) {
    if (onVisibility case final listener?) {
      notifyHost('changing surface visibility', () => listener(visible));
    }
  }

  /// Idempotent, including surfaces returned by stale launch futures.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _timer?.cancel();
    _pending = null;
    if (_focused == true) _focus(false);
    if (_visible == true) _visibilityChanged(false);
    if (onDispose case final release?) {
      notifyHost('releasing a surface', release);
    }
  }
}

/// Where a [CaptionButton] goes.
enum CaptionPlacement {
  /// At the start of the title bar, before the app's icon, as Back.
  leading,

  /// Before the window's own buttons, set apart from them.
  trailing,

  /// In the window menu, above its own entries: for what is used less.
  menu,
}

/// A button a window's content puts in its title bar.
@immutable
class CaptionButton {
  const CaptionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.selected = false,
    this.placement = CaptionPlacement.trailing,
  });

  final IconData icon;

  /// Its name, in the language on screen when it shows.
  final String Function() label;
  final VoidCallback onPressed;

  /// Whether what it switches is on: the button shows as pressed.
  final bool selected;

  final CaptionPlacement placement;
}

/// What a window's content can do to the window, as the title bar would:
/// for content that draws its own, such as a program's header bar.
abstract interface class WindowActions {
  /// Moves the window with the pointer that is down, until it goes up.
  void beginMove();

  /// Sizes the window from its edge or corner [horizontal], [vertical]
  /// (each -1, 0 or 1) with the pointer that is down, until it goes up.
  void beginResize(int horizontal, int vertical);

  /// Brings the window to the front and gives it the keyboard, as after
  /// something was dropped in it.
  void activate();

  void minimize();

  /// Maximizes the window, or with [maximized] false, lets it float again.
  void maximize({bool maximized = true});

  /// Makes the window large enough for the content to be [content], if it
  /// floats and as far as the desktop has room: for content that chose a
  /// larger size itself. False when the window stays as it is.
  bool grow(Size content);

  /// Opens the window's menu where the pointer last went down in it.
  void showMenu();
}

/// Placed by the shell above a surface's content.
class WindowSurfaceScope extends InheritedWidget {
  const WindowSurfaceScope({
    super.key,
    required this.surface,
    required super.child,
  });

  final WindowSurface surface;

  @override
  bool updateShouldNotify(WindowSurfaceScope oldWidget) =>
      oldWidget.surface != surface;
}
