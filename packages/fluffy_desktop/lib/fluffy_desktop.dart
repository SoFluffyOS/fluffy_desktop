/// Import this facade to build a complete desktop. The host owns its
/// controller, providers, preferences and optional persistence adapters.
library;

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui show Image, ImageFilter;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/fluffy_files.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart' show FluffyL10n;
import 'package:intl/intl.dart' show DateFormat;
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'src/clipboard_history.dart';
import 'src/l10n.dart';
import 'src/labels.dart'
    show DesktopCommandLabel, DesktopIconSizeLabel, DesktopWidgetKindLabel;
import 'src/picture_wallpaper.dart';
import 'src/preferences.dart';

export 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
export 'package:fluffy_design/fluffy_design.dart';
export 'package:fluffy_files/fluffy_files.dart';
export 'package:fluffy_shell/fluffy_shell.dart';
export 'package:fluffy_window_manager/fluffy_window_manager.dart';

export 'src/picture_wallpaper.dart'
    show
        MemoryWallpaperStore,
        PictureWallpaper,
        WallpaperScope,
        WallpaperStore,
        maxWallpaperBytes,
        pictureSize;
export 'src/clipboard_history.dart';
export 'src/preferences.dart';
export 'l10n/generated/desktop_localizations.dart' show DesktopLocalizations;
export 'src/l10n.dart'
    show DesktopL10nContext, desktopL10n, desktopLocalizationsDelegates;
export 'src/labels.dart';
export 'src/platform_menu.dart';
export 'src/settings/settings.dart';
export 'src/tools/text_editor.dart';

part 'dock.dart';
part 'frame.dart';
part 'src/desktop_icons.dart';
part 'src/desktops.dart';
part 'src/desktop_widgets.dart';
part 'src/widget_contents.dart';
part 'src/menus.dart';
part 'src/overview.dart';
part 'src/screenshot.dart';
part 'src/switcher.dart';
part 'src/workspace.dart';

typedef IconBuilder = Widget Function(AppId app, double size);
typedef LauncherBuilder = Widget Function(
  BuildContext context,
  ValueChanged<AppId> launch,
);

/// Embed in a bounded area under a Navigator, such as a [DesktopApp]. Provide [preferences] for
/// live settings, or override just [style] or [keymap] for a custom host.
class FluffyDesktop extends StatefulWidget {
  const FluffyDesktop({
    super.key,
    required this.controller,
    this.onReady,
    this.preferences,
    this.keymap,
    this.style,
    this.iconBuilder,
    this.systemTrayBuilder,
    this.launcherBuilder,
    this.settingsId,
    this.launcherSection,
    this.launcherSectionChanges,
    this.wallpaper,
    this.wallpaperStore,
    this.secondWallpaperStore,
    this.chooseWallpaper,
    this.showClock = true,
    this.allowSnap = true,
    this.visible = true,
    this.minimizeOnBack = false,
    this.accessBuilder,
    this.notifications,
    this.clipboard,
    this.system,
    this.sound,
    this.onScreenshot,
    this.media,
  });

  final DesktopController controller;

  /// Called once per controller after the first non-empty viewport is laid out.
  /// This is a good time to restore a layout or call [DesktopController.openWorkspace].
  final ValueChanged<DesktopController>? onReady;
  final DesktopPreferences? preferences;
  final DesktopKeymap? keymap;
  final DesktopStyle? style;
  final IconBuilder? iconBuilder;
  final WidgetBuilder? systemTrayBuilder;
  final LauncherBuilder? launcherBuilder;
  final AppId? settingsId;

  /// A row of the host's own at the top of the launcher, such as the apps
  /// open on a phone. Asked each time the launcher shows.
  final LauncherSection? Function()? launcherSection;

  /// Tells when [launcherSection] would say something else: the launcher
  /// asks again, even while it shows.
  final Listenable? launcherSectionChanges;
  final Widget? wallpaper;

  /// Keeps a picture the person takes as the wallpaper, from Files or
  /// Settings. Without one, only the built-in wallpapers are offered.
  final WallpaperStore? wallpaperStore;

  /// Keeps the picture of a second screen, while
  /// [DesktopPreferences.secondWallpaper] says the desktop is on one.
  final WallpaperStore? secondWallpaperStore;

  /// Asks the person for a picture, such as with the system's photo picker,
  /// and gives its bytes, or null when they chose none. Settings offers it
  /// beside the built-in wallpapers.
  final Future<Uint8List?> Function()? chooseWallpaper;
  final Widget Function(BuildContext context, Access access)? accessBuilder;
  final bool showClock, allowSnap;

  /// Adds a bell to the dock and a notification panel. The host owns it.
  final NotificationProvider? notifications;

  /// What was copied last, which a shortcut shows to paste it again. Null
  /// leaves it out.
  final ClipboardHistory? clipboard;

  /// Shows battery status in the dock and the notification panel.
  final SystemStatus? system;

  /// The device's sound here, with its volume, in the notification panel.
  final SoundOutput? sound;

  /// Takes a picture of the whole desktop, which a button in the notification
  /// panel and a shortcut make. The host disposes it. Null leaves both out.
  final ValueChanged<ui.Image>? onScreenshot;

  /// What plays, with its controls, at the top of the notification panel.
  /// Everything inside the desktop finds it with [DesktopMediaScope.maybeOf],
  /// such as a widget the host places on it.
  final MediaProvider? media;

  /// Keep this desktop mounted offstage while another host is visible.
  final bool visible;

  /// On a host with system back navigation, preserve the active draft by
  /// minimizing its window before allowing the route to be popped.
  final bool minimizeOnBack;

  @override
  State<FluffyDesktop> createState() => _DesktopState();
}

/// How the dock shows: floating clear of windows, attached to its edge as a
/// slim strip, or hidden until the pointer reaches the edge.
enum _DockMode { floating, docked, hidden }

class _DesktopState extends State<FluffyDesktop> with WidgetsBindingObserver {
  final _focus = FocusNode(debugLabel: 'Desktop');
  final _workspace = GlobalKey(debugLabel: 'Window layer');
  final _drop = ValueNotifier<_Drop?>(null);
  final _switcher = _SwitchOrder();

  DesktopPreferences? _owned;
  bool _ready = false;
  bool _launcher = false;
  bool _notifications = false;

  /// Task view, and what each window showed as it opened.
  bool _overview = false;

  /// Whether task view has its pictures of the windows, so the windows
  /// themselves can make way for it.
  bool _overviewShot = false;
  final _shots = <WindowId, ui.Image>{};
  final _overviewFocus = FocusNode(debugLabel: 'Task view');

  /// Counts refreshes, for the icons and the wallpaper to show one.
  final _refreshes = ValueNotifier<int>(0);

  /// Where a widget being moved or resized would go: the others and the
  /// icons make room for it, live.
  final _widgetDrag = ValueNotifier<_Placed?>(null);

  /// The card task view has chosen, counted from the front window's, and
  /// how many cards its grid has in a row.
  int _overviewIndex = 0;
  int _overviewColumns = 1;

  /// The cards in task view: this desktop's windows, front first.
  List<DesktopWindow> get _overviewWindows => [
    for (final window in controller.recentWindows)
      if (window.onCurrentDesktop) window,
  ];
  bool _reveal = false;
  bool _foreground = true;

  // The dock: whether a window covers where it floats, decided when no
  // window is being dragged or resized.
  final _desk = GlobalKey(debugLabel: 'Desktop');
  final _gestures = <Object>{};
  final _watched = <DesktopWindow>{};
  DesktopPreferences? _listened;
  bool _covered = false;
  bool _coverDue = false;
  Timer? _uncover;
  Rect? _floating;
  Rect _area = Rect.zero;
  bool _interactive = true;

  /// The virtual desktop last shown, to tell a switch from other changes.
  int _desktopShown = 0;

  /// The latest switch between desktops, which the window layer slides in
  /// and a badge names.
  final _desktopSwitch = ValueNotifier<_DesktopSwitch?>(null);

  DesktopController get controller => widget.controller;

  /// Commands the host asks for through the controller.
  StreamSubscription<DesktopCommand>? _commands;
  DesktopPreferences get preferences =>
      widget.preferences ?? (_owned ??= DesktopPreferences());
  DesktopKeymap get shortcuts => widget.keymap ?? preferences.keymap;
  DesktopStyle get style => widget.style ?? preferences.style;

  // A new theme object rebuilds everything that reads it, including window
  // content. Keep one for as long as the style stays the same.
  DesktopStyle? _themed;
  late FluffyThemeData _theme;
  FluffyThemeData get theme {
    final next = style;
    if (next.accent != _themed?.accent || next.dark != _themed?.dark) {
      _themed = next;
      _theme = next.theme;
    }
    return _theme;
  }

  bool get available => controller.access == Access.available;
  _DockMode get dockMode => switch (preferences.dockBehavior) {
    DockBehavior.docked => _DockMode.docked,
    DockBehavior.overlap => _DockMode.floating,
    DockBehavior.shrink when _covered => _DockMode.docked,
    DockBehavior.hide
        when _covered && !_reveal && !_launcher && !_notifications =>
      _DockMode.hidden,
    _ => _DockMode.floating,
  };

  /// Whether the dock shows over windows that hide it, until dismissed.
  bool get _revealed =>
      preferences.dockBehavior == DockBehavior.hide && _covered && !_launcher;

  Widget icon(AppId id, double size) =>
      widget.iconBuilder?.call(id, size) ??
      AppTile(LucideIcons.layoutGrid, style.accent, size: size);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    HardwareKeyboard.instance.addHandler(_keyGoesUp);
    FocusManager.instance.addEarlyKeyEventHandler(_keyFirst);
    controller.addListener(_onDesktopChange);
    _desktopShown = controller.desktop;
    // A keymap the host made itself learns Files' commands here.
    widget.keymap?.register(FileShortcuts.all);
    _listenPreferences();
    _commands = controller.commandRequests.listen(_request);
    _watchWindows();
    _lifecycle(WidgetsBinding.instance.lifecycleState);
    // Stop a newly mounted background host accepting input before first paint.
    _activity();
  }

  /// Whether the system's brightness has been read once.
  bool _sawSystem = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // An automatic theme follows the system's, as the host passes it on.
    final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    if (!_sawSystem) {
      _sawSystem = true;
      preferences.systemIsDark(dark, quietly: true);
      return;
    }
    // Everything that reads the preferences rebuilds, after this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) preferences.systemIsDark(dark);
    });
  }

  @override
  void didUpdateWidget(FluffyDesktop oldWidget) {
    super.didUpdateWidget(oldWidget);
    _listenPreferences();
    widget.keymap?.register(FileShortcuts.all);
    if (oldWidget.controller != controller) {
      oldWidget.controller.removeListener(_onDesktopChange);
      oldWidget.controller.setSurfaceActivity(visible: false, focused: false);
      unawaited(_commands?.cancel());
      _commands = controller.commandRequests.listen(_request);
      controller.addListener(_onDesktopChange);
      for (final window in _watched) {
        window.removeListener(_scheduleCover);
      }
      _watched.clear();
      _watchWindows();
      _desktopShown = controller.desktop;
      _desktopSwitch.value = null;
      _ready = false;
      _clearOverlays();
    }
    if (!widget.visible) _clearOverlays();
    if (widget.visible != oldWidget.visible ||
        oldWidget.controller != controller) {
      _activity();
      if (widget.visible) _focusActiveAfterBuild();
    }
  }

  void _listenPreferences() {
    if (_listened == preferences) return;
    _listened?.removeListener(_scheduleCover);
    _listened = preferences..addListener(_scheduleCover);
  }

  void _watchWindows() {
    final now = controller.windows.toSet();
    // A closed window is disposed along with its listeners.
    _watched.retainWhere(now.contains);
    for (final window in now.difference(_watched)) {
      window.addListener(_scheduleCover);
    }
    _watched.addAll(now);
  }

  void _gestureStarted(Object source) => _gestures.add(source);

  void _gestureEnded(Object source) {
    if (_gestures.remove(source)) _scheduleCover();
  }

  /// Where the floating dock is, in the desktop's coordinates.
  void _measureDock(Rect rect) {
    if (rect == _floating) return;
    _floating = rect;
    _scheduleCover();
  }

  /// Checks after this frame, once the dock and windows have laid out.
  void _scheduleCover() {
    if (_coverDue || !mounted) return;
    _coverDue = true;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        _coverDue = false;
        _checkCover();
      })
      ..ensureVisualUpdate();
  }

  void _checkCover() {
    if (!mounted || _gestures.isNotEmpty) return;
    final covered = _coveredNow();
    if (covered == _covered) {
      _uncover?.cancel();
      _uncover = null;
    } else if (covered) {
      _uncover?.cancel();
      _uncover = null;
      setState(() => _covered = true);
    } else {
      // Wait a moment before floating again, so the dock never flickers.
      _uncover ??= Timer(const Duration(milliseconds: 150), () {
        _uncover = null;
        if (mounted && _gestures.isEmpty && !_coveredNow()) {
          setState(() {
            _covered = false;
            _reveal = false;
          });
        }
      });
    }
  }

  /// Whether a window overlaps the floating dock, or a maximized or snapped
  /// window touches its edge.
  bool _coveredNow() {
    final dock = _floating;
    final prefs = preferences;
    if (dock == null ||
        !available ||
        (prefs.dockBehavior != DockBehavior.shrink &&
            prefs.dockBehavior != DockBehavior.hide)) {
      return false;
    }
    for (final window in controller.windows) {
      // Windows of other desktops never cover it.
      if (!window.shown || (prefs.dockActiveOnly && !window.active)) {
        continue;
      }
      final b = window.bounds;
      final rect = Rect.fromLTWH(
        _area.left + b.x,
        _area.top + b.y,
        b.width,
        b.height,
      );
      if (rect.deflate(.5).overlaps(dock)) return true;
      if (window.placement == Placement.floating) continue;
      final touches = switch (prefs.dockEdge) {
        DockEdge.bottom => rect.bottom >= _area.bottom - 1,
        DockEdge.left => rect.left <= _area.left + 1,
        DockEdge.right => rect.right >= _area.right - 1,
      };
      if (touches) return true;
    }
    return false;
  }

  void _setViewport(Size size) {
    // The host may remove MediaQuery's inset after reducing its body height.
    final view = View.of(context);
    // What the keyboard takes of the desktop. Its inset starts at the
    // screen's edge, below the system's bar, which the host keeps clear.
    final keyboard =
        math.max(0, view.viewInsets.bottom - view.viewPadding.bottom) /
        view.devicePixelRatio;
    controller.viewport(
      size,
      transient: view.viewInsets.bottom > 0,
      normal: Size(size.width, size.height + keyboard),
    );
    if (!_ready && !size.isEmpty) {
      _ready = true;
      widget.onReady?.call(controller);
    }
  }

  void _lifecycle(AppLifecycleState? state) {
    _foreground =
        state == null ||
        state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive;
    _interactive = state == null || state == AppLifecycleState.resumed;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycle(state);
    if (!_interactive && _switcher.open) setState(_switcher.clear);
    _activity();
  }

  void _activity() {
    if (!mounted) return;
    controller.setSurfaceActivity(
      visible: widget.visible && _foreground,
      focused:
          _interactive &&
          _focus.hasFocus &&
          !_launcher &&
          !_notifications &&
          !_switcher.open,
    );
  }

  void _onFocusChange(bool focused) {
    if (!mounted) return;
    if (!focused && _switcher.open) setState(_switcher.clear);
    _activity();
  }

  void _onDesktopChange() {
    if (!available) {
      setState(_clearOverlays);
      return;
    }
    _watchWindows();
    _scheduleCover();
    final desktop = controller.desktop;
    if (desktop != _desktopShown) {
      // The desktop left still shows its last frame: keep it for its card
      // in task view.
      _takeShots(desktop: _desktopShown);
      _overviewIndex = 0;
      _desktopSwitch.value = (
        number: desktop + 1,
        count: controller.desktops,
        // The windows come in from the side the desktop is on.
        from: desktop > _desktopShown ? 1 : -1,
        serial: (_desktopSwitch.value?.serial ?? 0) + 1,
      );
      _desktopShown = desktop;
    }
    if (_drop.value case final drop?) {
      if (controller.getWindow(drop.window) == null) _drop.value = null;
    }
    _shotKeys.removeWhere((id, _) => controller.getWindow(id) == null);
    _shots.removeWhere((id, shot) {
      if (controller.getWindow(id) != null) return false;
      shot.dispose();
      return true;
    });
    if (_switcher.open && !_switcher.keepTo(controller)) {
      setState(_switcher.clear);
      _activity();
    }
    _keepKeyboardAway();
    // FocusScope cannot receive focus until its window has mounted.
    final next = controller.active;
    if (next != null && next.focus.context == null && _focus.hasFocus) {
      _focusActiveAfterBuild();
    }
  }

  /// The window in front at the last change.
  WindowId? _front;

  /// The window whose content a pointer goes down on, until its frame has
  /// brought it to the front.
  WindowId? _touchedContent;

  /// Another window that comes to the front gets the focus where it was,
  /// and a text field there opens the on-screen keyboard, though nobody asked
  /// to type. After a touch, the keyboard waits for a tap in the text. The
  /// focus stays, so a plugged-in keyboard types at once.
  void _keepKeyboardAway() {
    final next = controller.active, before = _front;
    _front = next?.id;
    // One that just opened may want the keyboard, as the Terminal does.
    if (next == null || next.id == before || next.focus.context == null) return;
    // A press in the content may be on its text, and a program's window
    // answers it with the keyboard right away.
    if (next.id == _touchedContent) return;
    // Going between two windows that show, an open keyboard stays open.
    final left = before == null ? null : controller.getWindow(before);
    if (_keyboardOpen && (left?.shown ?? false)) return;
    _hideKeyboard();
  }

  bool get _keyboardOpen => View.of(context).viewInsets.bottom > 0;

  /// Puts the on-screen keyboard away after a touch, once the focus that was
  /// asked for before this has moved, in a microtask of its own.
  void _hideKeyboard() {
    if (!widget.visible ||
        FocusManager.instance.highlightMode != FocusHighlightMode.touch) {
      return;
    }
    scheduleMicrotask(
      () => unawaited(
        SystemChannels.textInput.invokeMethod<void>('TextInput.hide'),
      ),
    );
  }

  /// Whether the on-screen keyboard was open when the launcher, the
  /// notification panel or task view took the focus from the windows.
  bool _keyboardWasOpen = false;

  /// The launcher, the panel or task view is about to open or close.
  void _noteKeyboard() {
    if (!_launcher && !_notifications && !_overview) {
      _keyboardWasOpen = _keyboardOpen;
    }
  }

  /// Gives the window in front the focus. [back] when the launcher, the panel
  /// or task view had it: a keyboard that wasn't open before stays away.
  void _focusActiveAfterBuild({bool back = false}) {
    // A window the launcher opens may want the keyboard.
    final known = controller.active;
    final returns = back && known?.focus.context != null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !widget.visible ||
          _launcher ||
          _notifications ||
          _overview ||
          _switcher.open ||
          ModalRoute.isCurrentOf(context) == false ||
          !_interactive) {
        return;
      }
      final window = controller.active, target = window?.focus ?? _focus;
      if (!target.hasFocus && target.context != null) {
        window == null ? _focus.requestFocus() : window.takeFocus();
      }
      if (returns && !_keyboardWasOpen && controller.active == known) {
        _hideKeyboard();
      }
    });
  }

  void _clearOverlays() {
    _launcher = false;
    _notifications = false;
    _overview = false;
    _overviewShot = false;
    _clearShots();
    _reveal = false;
    _drop.value = null;
    _switcher.clear();
  }

  void _showDock() {
    if (!_reveal) setState(() => _reveal = true);
  }

  void _hideDock() {
    if (_reveal) setState(() => _reveal = false);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HardwareKeyboard.instance.removeHandler(_keyGoesUp);
    FocusManager.instance.removeEarlyKeyEventHandler(_keyFirst);
    unawaited(_commands?.cancel());
    controller.removeListener(_onDesktopChange);
    controller.setSurfaceActivity(visible: false, focused: false);
    for (final window in _watched) {
      window.removeListener(_scheduleCover);
    }
    _listened?.removeListener(_scheduleCover);
    _uncover?.cancel();
    _focus.dispose();
    _overviewFocus.dispose();
    _clearShots();
    _drop.dispose();
    _desktopSwitch.dispose();
    _refreshes.dispose();
    _flashes.dispose();
    _widgetDrag.dispose();
    _owned?.dispose();
    super.dispose();
  }

  /// Opens or closes task view: this desktop's windows, and the desktops.
  void toggleOverview() {
    if (!available) return;
    _noteKeyboard();
    if (_overview) {
      setState(() {
        _overview = false;
        _overviewShot = false;
      });
      _activity();
      _focusActiveAfterBuild(back: true);
      return;
    }
    setState(() {
      _overview = true;
      _overviewIndex = 0;
      _launcher = false;
      _notifications = false;
      _switcher.clear();
    });
    _activity();
    // The windows painted behind task view: take what they show for their
    // cards, then give the front one's card the keys.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_overview) return;
      setState(() {
        _takeShots(desktop: controller.desktop);
        _overviewShot = true;
      });
      _overviewFocus.requestFocus();
      // A menu that opened task view gives focus back as it closes: take
      // it again after that.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _overview && !_overviewFocus.hasFocus) {
          _overviewFocus.requestFocus();
        }
      });
    });
  }

  /// Refreshes the desktop, as Windows' wallpaper menu does: nothing
  /// changes, but the icons pop back and a ripple crosses the wallpaper
  /// from [at], a point on the screen, or from its middle.
  void refresh({Offset? at}) {
    _refreshAt = at;
    _refreshes.value++;
  }

  /// Where the last refresh's ripple starts, on the screen.
  Offset? _refreshAt;

  /// Ctrl and the scroll wheel over the wallpaper make its icons bigger or
  /// smaller, as on Windows.
  void _zoomIcons(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final keys = HardwareKeyboard.instance;
    if (!keys.isControlPressed && !keys.isMetaPressed) return;
    final dy = event.scrollDelta.dy;
    if (dy == 0 || preferences.desktopIcons.isEmpty) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      final next = preferences.desktopIconSize.step(smaller: dy > 0);
      if (next != null) preferences.desktopIconSize = next;
    });
  }

  /// Points task view's keys at the card at [index].
  void _chooseCard(int index) {
    if (_overviewIndex != index) setState(() => _overviewIndex = index);
  }

  /// Task view's keys: the arrows, Home and End move between the cards,
  /// Enter or Space chooses one, and Delete closes its window.
  KeyEventResult _overviewKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final windows = _overviewWindows;
    if (windows.isEmpty) return KeyEventResult.ignored;
    final last = windows.length - 1;
    final at = _overviewIndex.clamp(0, last);
    final columns = math.max(1, _overviewColumns);
    final key = event.logicalKey;
    final to = switch (key) {
      LogicalKeyboardKey.arrowRight => at + 1,
      LogicalKeyboardKey.arrowLeft => at - 1,
      LogicalKeyboardKey.arrowDown => at + columns,
      LogicalKeyboardKey.arrowUp => at - columns,
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => last,
      _ => null,
    };
    if (to != null) {
      setState(() => _overviewIndex = to.clamp(0, last));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      _chooseFromOverview(windows[at].id);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.delete ||
        key == LogicalKeyboardKey.backspace) {
      controller.requestClose(windows[at].id);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// Chooses [id] from task view: it comes to the front and task view
  /// closes.
  void _chooseFromOverview(WindowId id) {
    setState(() {
      _overview = false;
      _overviewShot = false;
    });
    selectWindow(id, back: true);
  }

  final _whole = GlobalKey(debugLabel: 'Desktop');

  /// Goes up with each picture taken, for the flash.
  final _flashes = ValueNotifier(0);

  /// Gives the host a picture of the desktop, as it shows now. Taken from
  /// the notification panel, that one closes first.
  Future<void> takeScreenshot() async {
    if (_notifications) {
      toggleNotifications();
      await WidgetsBinding.instance.endOfFrame;
    }
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final boundary = _whole.currentContext?.findRenderObject();
    final taken = widget.onScreenshot;
    if (taken == null ||
        boundary is! RenderRepaintBoundary ||
        !boundary.hasSize ||
        boundary.size.isEmpty) {
      return;
    }
    // A size such as 540.845 points is 720 pixels and a rounding error, which
    // would make one more, empty row.
    final scale = MediaQuery.devicePixelRatioOf(context) * (1 - 1e-9);
    final image = await boundary.toImage(pixelRatio: scale);
    if (!mounted) return image.dispose();
    _flashes.value++;
    taken(image);
  }

  /// Keeps what desktop [desktop]'s windows show now, for their cards and
  /// the desktop's picture in task view. A minimized window keeps the one
  /// it had.
  void _takeShots({required int desktop}) {
    for (final window in controller.windows) {
      if (window.desktop != desktop || window.minimized) continue;
      final boundary = _shotKeys[window.id]?.currentContext?.findRenderObject();
      if (boundary is! RenderRepaintBoundary ||
          !boundary.hasSize ||
          !_painted(boundary)) {
        continue;
      }
      _shots.remove(window.id)?.dispose();
      _shots[window.id] = boundary.toImageSync(pixelRatio: .5);
    }
  }

  /// Whether [boundary] holds a whole frame to take a picture of.
  static bool _painted(RenderRepaintBoundary boundary) {
    var painted = true;
    assert(() {
      painted = !boundary.debugNeedsPaint;
      return true;
    }());
    return painted;
  }

  void _clearShots() {
    for (final shot in _shots.values) {
      shot.dispose();
    }
    _shots.clear();
  }

  /// The boundary around each window's frame, for task view's pictures.
  final _shotKeys = <WindowId, GlobalKey>{};
  GlobalKey _shotKey(WindowId id) =>
      _shotKeys.putIfAbsent(id, () => GlobalKey(debugLabel: 'Window $id'));

  void toggleLauncher() {
    if (!available) return;
    _noteKeyboard();
    setState(() {
      _launcher = !_launcher;
      _notifications = false;
      _overview = false;
      _overviewShot = false;
      _switcher.clear();
    });
    _activity();
    if (!_launcher) _focusActiveAfterBuild(back: true);
  }

  String? snapShortcut(Placement target) => shortcuts.binding(switch (target) {
    Placement.left => DesktopCommand.left,
    Placement.right => DesktopCommand.right,
    Placement.topLeft => DesktopCommand.topLeft,
    Placement.topRight => DesktopCommand.topRight,
    Placement.bottomLeft => DesktopCommand.bottomLeft,
    Placement.bottomRight => DesktopCommand.bottomRight,
    Placement.leftThird => DesktopCommand.leftThird,
    Placement.middleThird => DesktopCommand.middleThird,
    Placement.rightThird => DesktopCommand.rightThird,
    _ => DesktopCommand.maximize,
  });

  bool get canNotify => available && widget.notifications != null;

  void toggleNotifications() {
    if (!canNotify && !_notifications) return;
    _noteKeyboard();
    setState(() {
      _notifications = !_notifications;
      _launcher = false;
      _overview = false;
      _overviewShot = false;
      _switcher.clear();
    });
    _activity();
    if (!_notifications) _focusActiveAfterBuild(back: true);
  }

  bool _clipboardShown = false;

  /// Lists what was copied last, and pastes the text the person chooses
  /// where they were typing.
  Future<void> _showClipboard(ClipboardHistory history) async {
    if (_clipboardShown) return;
    _clipboardShown = true;
    try {
      final typing = FocusManager.instance.primaryFocus;
      await history.look();
      final area = _workspace.currentContext?.findRenderObject();
      if (!mounted || area is! RenderBox) return;
      final l10n = desktopL10n();
      final texts = history.texts;
      String? chosen;
      await showDesktopMenu(
        context,
        position: area.localToGlobal(
          Offset(area.size.width / 2 - 160, area.size.height / 5),
        ),
        label: l10n.clipboardHistory,
        byKeyboard: true,
        entries: [
          for (final text in texts)
            MenuEntry(label: _oneLine(text), onSelected: () => chosen = text),
          if (texts.isEmpty)
            MenuEntry(label: l10n.clipboardEmpty)
          else ...[
            if (texts.length > 1)
              MenuEntry(
                label: l10n.clipboardRemove,
                icon: LucideIcons.x,
                startsGroup: true,
                children: [
                  for (final text in texts)
                    MenuEntry(
                      label: _oneLine(text),
                      onSelected: () => history.remove(text),
                    ),
                ],
              ),
            MenuEntry(
              label: l10n.clipboardClear,
              icon: LucideIcons.trash2,
              startsGroup: texts.length == 1,
              onSelected: history.clear,
            ),
          ],
        ],
      );
      final text = chosen;
      if (text == null) return;
      await Clipboard.setData(ClipboardData(text: text));
      final target = typing?.context;
      if (typing == null || target == null || !target.mounted) return;
      typing.requestFocus();
      await WidgetsBinding.instance.endOfFrame;
      if (!target.mounted) return;
      Actions.maybeInvoke(
        target,
        const PasteTextIntent(SelectionChangedCause.keyboard),
      );
    } finally {
      _clipboardShown = false;
    }
  }

  /// The start of [text], as a menu shows it.
  static String _oneLine(String text) {
    final start = text.trimLeft();
    final line = start.characters
        .take(200)
        .toString()
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim()
        .characters;
    return line.length > 48 ? '${line.take(47)}…' : '$line';
  }

  /// Bring the notification's app forward when this desktop offers it,
  /// reusing its most recent window, unless the host brings it up itself.
  void openNotification(DesktopNotification notification) {
    final handled = widget.notifications?.open(notification.id) ?? false;
    if (_notifications) toggleNotifications();
    if (handled) return;
    final recent = controller.recentWindows
        .where((window) => window.app.id == notification.app)
        .firstOrNull;
    if (recent != null) {
      selectWindow(recent.id);
    } else if (controller.provider.applications.any(
      (app) => app.id == notification.app,
    )) {
      launch(notification.app);
    }
  }

  /// Shows virtual desktop [index]. False when there is none.
  bool showDesktop(int index) {
    if (!available) return false;
    if (_switcher.open) _endSwitch();
    return controller.showDesktop(index);
  }

  /// Moves [id] to virtual desktop [index], one past the last making a new
  /// one, and with [follow] goes there.
  bool moveToDesktop(WindowId id, int index, {bool follow = false}) =>
      available && controller.moveToDesktop(id, index, follow: follow);

  /// Adds a virtual desktop and goes to it.
  void newDesktop() {
    if (!available) return;
    if (controller.addDesktop() case final index?) showDesktop(index);
  }

  void launch(AppId id) {
    if (_launcher) toggleLauncher();
    controller.open(id);
    _focusActiveAfterBuild();
  }

  void selectWindow(WindowId id, {bool back = false}) {
    final returns = back || _launcher;
    if (_launcher) toggleLauncher();
    if (_switcher.open) {
      _switcher.choose(id);
      _endSwitch();
      return;
    }
    controller.activate(id);
    _focusActiveAfterBuild(back: returns);
  }

  void _cycle(bool backwards) {
    final next = _switcher.advance(controller, backwards);
    if (next == null) return;
    _activity();
    setState(() {});
  }

  /// Ends a switch: the chosen window comes to the front, or with [cancel]
  /// nothing changes.
  void _endSwitch({bool cancel = false}) {
    if (!_switcher.open) return;
    final chosen = _switcher.selected;
    setState(_switcher.clear);
    _activity();
    if (!cancel) controller.activate(chosen);
    _focusActiveAfterBuild();
  }

  /// Closes the window the switch has chosen, and keeps switching.
  void _closeChosen() {
    final chosen = _switcher.selected;
    controller.requestClose(chosen);
    if (!_switcher.keepTo(controller)) _switcher.clear();
    setState(() {});
  }

  /// The keys a switch takes while it shows, as Alt + Tab's do: arrows
  /// move, Enter or Space chooses, Delete closes the chosen window.
  bool _switchKey(LogicalKeyboardKey key) {
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.arrowDown) {
      _cycle(false);
      return true;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowUp) {
      _cycle(true);
      return true;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      _endSwitch();
      return true;
    }
    if (key == LogicalKeyboardKey.delete ||
        key == LogicalKeyboardKey.backspace) {
      _closeChosen();
      return true;
    }
    return false;
  }

  /// Ends a switch once its keys go up. Seen here, before focus, because a
  /// window's content may take the key-up for itself, such as a phone app
  /// that gets every key.
  bool _keyGoesUp(KeyEvent event) {
    if (_switcher.open && event is KeyUpEvent && !_switcher.modifiersHeld) {
      _endSwitch();
    }
    return false;
  }

  /// Keys the desktop took as they went down. The window in front hears
  /// neither their repeats nor their release.
  final _taken = <PhysicalKeyboardKey>{};

  /// The desktop's shortcuts, and the switcher's keys while it shows, before
  /// the window that has the focus: a terminal or another system's program
  /// takes every key it gets.
  KeyEventResult _keyFirst(KeyEvent event) {
    if (event is! KeyDownEvent) {
      final taken = event is KeyUpEvent
          ? _taken.remove(event.physicalKey)
          : _taken.contains(event.physicalKey);
      return taken ? KeyEventResult.handled : KeyEventResult.ignored;
    }
    _taken.remove(event.physicalKey);
    if (!_focus.hasFocus ||
        !widget.visible ||
        !_interactive ||
        !available ||
        _claimed(event) ||
        !_runKey(event)) {
      return KeyEventResult.ignored;
    }
    _taken.add(event.physicalKey);
    return KeyEventResult.handled;
  }

  /// Whether the active window needs [event] itself, as a game does.
  bool _claimed(KeyDownEvent event) =>
      !_switcher.open &&
      !_launcher &&
      !_notifications &&
      !_overview &&
      (controller.active?.surface?.claimsKey?.call(event) ?? false);

  bool _runKey(KeyDownEvent event) {
    if (_switcher.open) {
      if (event.logicalKey == LogicalKeyboardKey.escape) {
        _endSwitch(cancel: true);
        return true;
      }
      if (_switchKey(event.logicalKey)) return true;
    }
    final action = shortcuts.lookup(DesktopKeymap.chord(event));
    return action != null && _run(action);
  }

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    if (!widget.visible || !_interactive || !available) {
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    // F5 on the wallpaper refreshes, as on Windows.
    if (event.logicalKey == LogicalKeyboardKey.f5 && _focus.hasPrimaryFocus) {
      refresh();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (_launcher) {
        toggleLauncher();
        return KeyEventResult.handled;
      }
      if (_notifications) {
        toggleNotifications();
        return KeyEventResult.handled;
      }
      if (_overview) {
        toggleOverview();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  /// Runs [action] for the host. With no keys held to let go of, a switch
  /// between windows ends at once.
  void _request(DesktopCommand action) {
    if (!_interactive || !available) return;
    _run(action);
    if (_switcher.open) _endSwitch();
  }

  /// Runs [action] as its shortcut does. False when it does not apply now,
  /// such as a window command with no window.
  bool _run(DesktopCommand action) {
    if (!widget.visible) return false;
    if (action == DesktopCommand.screenshot) {
      if (widget.onScreenshot == null) return false;
      unawaited(takeScreenshot());
      return true;
    }
    if ((_launcher &&
            action != DesktopCommand.launcher &&
            action != DesktopCommand.notifications) ||
        (_notifications &&
            action != DesktopCommand.notifications &&
            action != DesktopCommand.launcher)) {
      return false;
    }
    if (action == DesktopCommand.cycle || action == DesktopCommand.previous) {
      _cycle(action == DesktopCommand.previous);
      return true;
    }
    if (action == DesktopCommand.close && _switcher.open) {
      _closeChosen();
      return true;
    }
    if (_switcher.open) _endSwitch();
    if (action == DesktopCommand.overview) {
      toggleOverview();
      return true;
    }
    // Going between desktops keeps task view open, on the desktop gone to.
    if (_overview &&
        action != DesktopCommand.previousDesktop &&
        action != DesktopCommand.nextDesktop &&
        action.desktopIndex == null) {
      toggleOverview();
    }
    if (action == DesktopCommand.launcher) {
      toggleLauncher();
      return true;
    }
    if (action == DesktopCommand.notifications) {
      if (!canNotify) return false;
      toggleNotifications();
      return true;
    }
    if (action == DesktopCommand.clipboard) {
      final history = widget.clipboard;
      if (history == null) return false;
      unawaited(_showClipboard(history));
      return true;
    }
    if (action == DesktopCommand.settings) {
      final settings = widget.settingsId;
      if (settings == null) return false;
      launch(settings);
      return true;
    }
    if (action.desktopIndex case final index?) return showDesktop(index);
    final here = controller.desktop;
    if (action == DesktopCommand.previousDesktop) return showDesktop(here - 1);
    if (action == DesktopCommand.nextDesktop) return showDesktop(here + 1);
    final active = controller.active;
    if (action == DesktopCommand.moveToPreviousDesktop ||
        action == DesktopCommand.moveToNextDesktop) {
      if (active == null) return false;
      final step = action == DesktopCommand.moveToNextDesktop ? 1 : -1;
      return moveToDesktop(active.id, here + step, follow: true);
    }
    if (active == null || (action.isSnap && !widget.allowSnap)) {
      return false;
    }
    _windowAction(controller, active, action);
    return true;
  }

  Widget _backScope(BuildContext context, Widget? child) {
    final minimize = widget.minimizeOnBack && controller.active != null;
    return PopScope(
      canPop:
          !widget.visible ||
          (!_launcher &&
              !_notifications &&
              !_overview &&
              !_switcher.open &&
              !minimize),
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !widget.visible) return;
        if (_launcher) {
          toggleLauncher();
          return;
        }
        if (_notifications) {
          toggleNotifications();
          return;
        }
        if (_switcher.open) {
          _endSwitch(cancel: true);
          return;
        }
        if (_overview) {
          toggleOverview();
          return;
        }
        if (controller.active case final window? when widget.minimizeOnBack) {
          controller.minimize(window.id);
        }
      },
      child: child!,
    );
  }

  /// Keeps the picture of the screen the desktop is on.
  WallpaperStore? get _pictures => preferences.secondWallpaper
      ? widget.secondWallpaperStore
      : widget.wallpaperStore;

  /// Takes [bytes] as the wallpaper: stores them, then shows them.
  Future<bool> _usePicture(Uint8List bytes) async {
    final store = _pictures;
    if (store == null || await pictureSize(bytes) == null) return false;
    await store.write(bytes);
    if (!mounted) return true;
    preferences.usePicture(DateTime.now().microsecondsSinceEpoch.toString());
    return true;
  }

  Future<bool?> _choosePicture() async {
    final bytes = await widget.chooseWallpaper?.call();
    if (bytes == null) return null;
    return _usePicture(bytes);
  }

  /// Deletes the picture, so no copy of it stays behind.
  Future<void> _removePicture() async {
    await _pictures?.delete();
    if (mounted) preferences.forgetPicture();
  }

  Widget _withPictures(Widget child) {
    final store = _pictures;
    if (store == null) return child;
    return WallpaperScope(
      store: store,
      picture: preferences.picture,
      use: _usePicture,
      choose: widget.chooseWallpaper == null ? null : _choosePicture,
      remove: _removePicture,
      child: FileWallpaperScope(
        use: _usePicture,
        maxBytes: maxWallpaperBytes,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final desktop = Localizations.override(
      context: context,
      delegates: desktopLocalizationsDelegates,
      child: ListenableBuilder(listenable: preferences, builder: _build),
    );
    if (widget.media case final media?) {
      return DesktopMediaScope(media: media, child: desktop);
    }
    return desktop;
  }

  /// Finger sizes with Touch mode on, or on a phone's small screen. A
  /// computer's window is never taken for a phone, however small. The host's
  /// own platform: the desktop's theme says Linux everywhere.
  FluffyDensity _density(MediaQueryData media) {
    if (preferences.touchMode) return FluffyDensity.compactTouch;
    final phone =
        FluffyDensity.forPlatform(defaultTargetPlatform).isTouch &&
        media.size.shortestSide < 540;
    return phone ? FluffyDensity.compactTouch : FluffyDensity.pointer;
  }

  Widget _build(BuildContext context, Widget? _) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        disableAnimations: media.disableAnimations || preferences.reduceMotion,
        // The desktop's own theme, which needn't be the system's: windows'
        // glass goes by it.
        platformBrightness: style.dark ? Brightness.dark : Brightness.light,
      ),
      child: FluffyTheme(
        data: theme,
        child: DesktopLookScope(
          look: preferences.look,
          child: FileOpenScope(
            singleClick: preferences.singleClick,
            expandOnGo: preferences.expandOnGo,
            child: KeymapScope(
              keymap: shortcuts,
              child: _withPictures(
                FluffyDensityScope(
                  density: _density(media),
                  child: Offstage(
                    offstage: !widget.visible,
                    child: TickerMode(
                      enabled: widget.visible,
                      child: ColoredBox(
                        color: DesktopPalette(theme).surface,
                        child: Focus(
                          focusNode: _focus,
                          autofocus: widget.visible,
                          canRequestFocus: widget.visible,
                          descendantsAreFocusable: widget.visible,
                          onFocusChange: _onFocusChange,
                          onKeyEvent: _key,
                          child: ListenableBuilder(
                            listenable: controller,
                            builder: _backScope,
                            child: _Pictured(
                              shell: this,
                              child: _Workspace(shell: this),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
