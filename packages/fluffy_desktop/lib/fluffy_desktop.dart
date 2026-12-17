/// Import this facade to build a complete desktop. The host owns its
/// controller, providers, preferences and optional persistence adapters.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'src/notifications.dart';
import 'src/preferences.dart';

export 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
export 'package:fluffy_design/fluffy_design.dart';
export 'package:fluffy_window_manager/fluffy_window_manager.dart';

export 'src/files/file_workspace.dart';
export 'src/notifications.dart';
export 'src/preferences.dart';
export 'src/settings/settings.dart';
export 'src/files/file_browser.dart';
export 'src/tools/text_editor.dart';

part 'dock.dart';
part 'frame.dart';
part 'src/launcher.dart';
part 'src/menus.dart';
part 'src/notification_panel.dart';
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
    this.wallpaper,
    this.showClock = true,
    this.allowSnap = true,
    this.visible = true,
    this.minimizeOnBack = false,
    this.accessBuilder,
    this.notifications,
    this.system,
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
  final Widget? wallpaper;
  final Widget Function(BuildContext context, Access access)? accessBuilder;
  final bool showClock, allowSnap;

  /// Adds a bell to the dock and a notification panel. The host owns it.
  final NotificationProvider? notifications;

  /// Shows battery status in the dock and the notification panel.
  final SystemStatus? system;

  /// Keep this desktop mounted offstage while another host is visible.
  final bool visible;

  /// On a host with system back navigation, preserve the active draft by
  /// minimizing its window before allowing the route to be popped.
  final bool minimizeOnBack;

  @override
  State<FluffyDesktop> createState() => _DesktopState();
}

class _DesktopState extends State<FluffyDesktop> with WidgetsBindingObserver {
  final _focus = FocusNode(debugLabel: 'Desktop');
  final _workspace = GlobalKey(debugLabel: 'Window layer');
  final _drop = ValueNotifier<_Drop?>(null);
  final _switcher = _SwitchOrder();

  DesktopPreferences? _owned;
  bool _ready = false;
  bool _launcher = false;
  bool _notifications = false;
  bool _reveal = false;
  bool _foreground = true;
  bool _interactive = true;

  DesktopController get controller => widget.controller;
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
  bool get hideDock =>
      preferences.hideDock &&
      controller.active?.placement == Placement.maximized;

  Widget icon(AppId id, double size) =>
      widget.iconBuilder?.call(id, size) ??
      AppTile(LucideIcons.layoutGrid, style.accent, size: size);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller.addListener(_onDesktopChange);
    _lifecycle(WidgetsBinding.instance.lifecycleState);
    // Stop a newly mounted background host accepting input before first paint.
    _activity();
  }

  @override
  void didUpdateWidget(FluffyDesktop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != controller) {
      oldWidget.controller.removeListener(_onDesktopChange);
      oldWidget.controller.setSurfaceActivity(visible: false, focused: false);
      controller.addListener(_onDesktopChange);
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

  void _setViewport(Size size) {
    // The host may remove MediaQuery's inset after reducing its body height.
    controller.viewport(
      size,
      transient: View.of(context).viewInsets.bottom > 0,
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
    if (!hideDock) _reveal = false;
    if (_drop.value case final drop?) {
      if (controller.getWindow(drop.window) == null) _drop.value = null;
    }
    if (_switcher.open && !_switcher.validFor(controller)) {
      setState(_switcher.clear);
      _activity();
    }
    // FocusScope cannot receive focus until its window has mounted.
    final next = controller.active;
    if (next != null && next.focus.context == null && _focus.hasFocus) {
      _focusActiveAfterBuild();
    }
  }

  void _focusActiveAfterBuild() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !widget.visible ||
          _launcher ||
          _notifications ||
          _switcher.open ||
          ModalRoute.isCurrentOf(context) == false ||
          !_interactive) {
        return;
      }
      final target = controller.active?.focus ?? _focus;
      if (!target.hasFocus && target.context != null) target.requestFocus();
    });
  }

  void _clearOverlays() {
    _launcher = false;
    _notifications = false;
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
    controller.removeListener(_onDesktopChange);
    controller.setSurfaceActivity(visible: false, focused: false);
    _focus.dispose();
    _drop.dispose();
    _owned?.dispose();
    super.dispose();
  }

  void toggleLauncher() {
    if (!available) return;
    setState(() {
      _launcher = !_launcher;
      _notifications = false;
      _switcher.clear();
    });
    _activity();
    if (!_launcher) _focusActiveAfterBuild();
  }

  String? snapShortcut(Placement target) => shortcuts.binding(switch (target) {
    Placement.left => DesktopCommand.left,
    Placement.right => DesktopCommand.right,
    Placement.topLeft => DesktopCommand.topLeft,
    Placement.topRight => DesktopCommand.topRight,
    Placement.bottomLeft => DesktopCommand.bottomLeft,
    Placement.bottomRight => DesktopCommand.bottomRight,
    _ => DesktopCommand.maximize,
  });

  bool get canNotify => available && widget.notifications != null;

  void toggleNotifications() {
    if (!canNotify && !_notifications) return;
    setState(() {
      _notifications = !_notifications;
      _launcher = false;
      _switcher.clear();
    });
    _activity();
    if (!_notifications) _focusActiveAfterBuild();
  }

  /// Bring the notification's app forward when this desktop offers it,
  /// reusing its most recent window.
  void openNotification(DesktopNotification notification) {
    widget.notifications?.open(notification.id);
    if (_notifications) toggleNotifications();
    final recent = controller.windows
        .where((window) => window.app.id == notification.app)
        .lastOrNull;
    if (recent != null) {
      selectWindow(recent.id);
    } else if (controller.provider.applications.any(
      (app) => app.id == notification.app,
    )) {
      launch(notification.app);
    }
  }

  void launch(AppId id) {
    if (_launcher) toggleLauncher();
    controller.open(id);
    _focusActiveAfterBuild();
  }

  void selectWindow(WindowId id) {
    if (_launcher) toggleLauncher();
    if (_switcher.open) _endSwitch();
    controller.activate(id);
    _focusActiveAfterBuild();
  }

  void _cycle(bool backwards) {
    final next = _switcher.advance(controller, backwards);
    if (next == null) return;
    _activity();
    controller.activate(next);
    setState(() {});
  }

  void _endSwitch({bool cancel = false}) {
    if (!_switcher.open) return;
    final original = _switcher.order.first;
    setState(_switcher.clear);
    _activity();
    if (cancel) controller.activate(original);
    _focusActiveAfterBuild();
  }

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    if (!widget.visible || !_interactive || !available) {
      return KeyEventResult.ignored;
    }
    if (_switcher.open && event is KeyUpEvent && !_switcher.modifiersHeld) {
      _endSwitch();
    }
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (_launcher) {
        toggleLauncher();
        return KeyEventResult.handled;
      }
      if (_notifications) {
        toggleNotifications();
        return KeyEventResult.handled;
      }
      if (_switcher.open) {
        _endSwitch(cancel: true);
        return KeyEventResult.handled;
      }
    }
    final action = shortcuts.lookup(DesktopKeymap.chord(event));
    if (action == null ||
        (_launcher &&
            action != DesktopCommand.launcher &&
            action != DesktopCommand.notifications) ||
        (_notifications &&
            action != DesktopCommand.notifications &&
            action != DesktopCommand.launcher)) {
      return KeyEventResult.ignored;
    }
    if (action == DesktopCommand.cycle || action == DesktopCommand.previous) {
      _cycle(action == DesktopCommand.previous);
      return KeyEventResult.handled;
    }
    if (_switcher.open) _endSwitch();
    if (action == DesktopCommand.launcher) {
      toggleLauncher();
      return KeyEventResult.handled;
    }
    if (action == DesktopCommand.notifications) {
      if (!canNotify) return KeyEventResult.ignored;
      toggleNotifications();
      return KeyEventResult.handled;
    }
    if (action == DesktopCommand.settings) {
      final settings = widget.settingsId;
      if (settings == null) return KeyEventResult.ignored;
      launch(settings);
      return KeyEventResult.handled;
    }
    final active = controller.active;
    if (active == null || (action.isSnap && !widget.allowSnap)) {
      return KeyEventResult.ignored;
    }
    _windowAction(controller, active, action);
    return KeyEventResult.handled;
  }

  Widget _backScope(BuildContext context, Widget? child) {
    final minimize = widget.minimizeOnBack && controller.active != null;
    return PopScope(
      canPop:
          !widget.visible ||
          (!_launcher && !_notifications && !_switcher.open && !minimize),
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
        if (controller.active case final window? when widget.minimizeOnBack) {
          controller.minimize(window.id);
        }
      },
      child: child!,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: preferences,
    builder: (context, _) {
      final media = MediaQuery.of(context);
      return MediaQuery(
        data: media.copyWith(
          disableAnimations:
              media.disableAnimations || preferences.reduceMotion,
        ),
        child: FluffyTheme(
          data: theme,
          child: FluffyDensityScope(
            density: media.size.shortestSide < 540
                ? FluffyDensity.compactTouch
                : FluffyDensity.pointer,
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
                      child: _Workspace(shell: this),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
