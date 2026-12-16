import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

export 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
export 'package:fluffy_design/fluffy_design.dart';
export 'package:fluffy_window_manager/fluffy_window_manager.dart';
part 'frame.dart';
part 'dock.dart';

typedef IconBuilder = Widget Function(AppId app, double size);
typedef LauncherBuilder = Widget Function(
  BuildContext context,
  ValueChanged<AppId> launch,
);

class FluffyDesktop extends StatefulWidget {
  const FluffyDesktop({
    super.key,
    required this.controller,
    required this.keymap,
    this.style = const DesktopStyle(),
    this.iconBuilder,
    this.systemTrayBuilder,
    this.launcherBuilder,
    this.settingsId,
    this.wallpaper,
    this.showClock = true,
    this.allowSnap = true,
  });
  final DesktopController controller;
  final DesktopKeymap keymap;
  final DesktopStyle style;
  final IconBuilder? iconBuilder;
  final WidgetBuilder? systemTrayBuilder;
  final LauncherBuilder? launcherBuilder;
  final AppId? settingsId;
  final Widget? wallpaper;
  final bool showClock, allowSnap;
  @override
  State<FluffyDesktop> createState() => _DesktopState();
}

class _DesktopState extends State<FluffyDesktop> {
  DesktopController get c => widget.controller;
  bool launcher = false;
  final desktopFocus = FocusNode();
  Widget icon(AppId id, double size) =>
      widget.iconBuilder?.call(id, size) ??
      AppTile(Icons.apps, widget.style.accent, size: size);
  @override
  void initState() {
    super.initState();
    c.addListener(_onDesktopChange);
  }

  void _onDesktopChange() {
    // A newly opened scope cannot take focus until its frame is mounted.
    // Without this handoff the previous editor keeps receiving IME input.
    final next = c.active;
    if (next != null && next.focus.context == null && desktopFocus.hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            !launcher &&
            c.active == next &&
            next.focus.context != null &&
            !next.focus.hasFocus) {
          next.focus.requestFocus();
        }
      });
    }
    if (launcher && c.access != Access.available) {
      setState(() => launcher = false);
    }
  }

  @override
  void didUpdateWidget(FluffyDesktop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != c) {
      oldWidget.controller.removeListener(_onDesktopChange);
      c.addListener(_onDesktopChange);
      launcher = false;
    }
  }

  @override
  void dispose() {
    c.removeListener(_onDesktopChange);
    desktopFocus.dispose();
    super.dispose();
  }

  void toggle() {
    setState(() => launcher = !launcher);
    if (!launcher) (c.active?.focus ?? desktopFocus).requestFocus();
  }

  void launch(AppId id) {
    if (launcher) toggle();
    c.open(id);
  }

  KeyEventResult key(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape &&
        launcher) {
      toggle();
      return KeyEventResult.handled;
    }
    final action = widget.keymap.lookup(DesktopKeymap.chord(event));
    if (action == null || c.access != Access.available) {
      return KeyEventResult.ignored;
    }
    if (launcher && action != DesktopCommand.launcher) {
      return KeyEventResult.ignored;
    }
    final id = c.active?.id;
    switch (action) {
      case DesktopCommand.launcher:
        toggle();
      case DesktopCommand.cycle:
        c.cycle();
      case DesktopCommand.previous:
        final others = c.windows.reversed.where(
          (w) => !w.minimized && !w.active,
        );
        if (others.isNotEmpty) c.activate(others.first.id);
      case DesktopCommand.settings:
        final settings = widget.settingsId;
        if (settings == null) return KeyEventResult.ignored;
        launch(settings);
      case DesktopCommand.maximize:
        if (id != null) {
          if (c.active?.placement == Placement.maximized) {
            c.restore(id);
          } else {
            c.maximize(id);
          }
        }
      case DesktopCommand.minimize:
        if (id != null) c.minimize(id);
      case DesktopCommand.restore:
        if (id != null) c.restore(id);
      case DesktopCommand.topLeft:
      case DesktopCommand.topRight:
      case DesktopCommand.bottomLeft:
      case DesktopCommand.bottomRight:
        if (id != null && widget.allowSnap) {
          c.place(id, Placement.values.byName(action.name));
        }
      case DesktopCommand.close:
        if (id != null) c.close(id);
      case DesktopCommand.left:
      case DesktopCommand.right:
        if (id != null && widget.allowSnap) {
          c.snap(id, left: action == DesktopCommand.left);
        }
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Theme(
    data: widget.style.theme,
    child: Material(
      child: Focus(
        focusNode: desktopFocus,
        autofocus: true,
        onKeyEvent: key,
        child: LayoutBuilder(
          builder: (context, box) {
            final bar = math.min(76.0, box.maxHeight * .32);
            final size = Size(box.maxWidth, box.maxHeight - bar);
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) c.viewport(size);
            });
            return ListenableBuilder(
              listenable: c,
              builder: (context, _) {
                final available = c.access == Access.available;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    widget.wallpaper ?? const Aurora(),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onSecondaryTapUp: available ? (_) => toggle() : null,
                      onLongPress: available ? toggle : null,
                      onTap: desktopFocus.requestFocus,
                    ),
                    if (!available)
                      Center(
                        child: Chip(
                          avatar: const Icon(Icons.link_off),
                          label: Text(
                            c.access == Access.denied
                                ? 'Access denied'
                                : 'Disconnected',
                          ),
                        ),
                      ),
                    Positioned(
                      left: 0,
                      top: 0,
                      width: size.width,
                      height: size.height,
                      child: ClipRect(
                        child: Stack(
                          children: [
                            for (final w in c.windows)
                              _Frame(
                                key: ObjectKey(w),
                                window: w,
                                controller: c,
                                icon: icon(w.app.id, 18),
                                allowSnap: widget.allowSnap,
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (launcher && available) ...[
                      GestureDetector(
                        onTap: toggle,
                        child: const ColoredBox(color: Colors.black38),
                      ),
                      Positioned.fill(
                        bottom: bar,
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: 520,
                              maxHeight: 420,
                            ),
                            child: Material(
                              color: Theme.of(context).colorScheme.surface,
                              elevation: 20,
                              borderRadius: BorderRadius.circular(22),
                              clipBehavior: Clip.antiAlias,
                              child:
                                  widget.launcherBuilder?.call(
                                    context,
                                    launch,
                                  ) ??
                                  _Launcher(
                                    apps: c.provider.applications,
                                    launch: launch,
                                    icon: icon,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: bar,
                      child: Center(child: _Dock(shell: this)),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    ),
  );
}

Future<void> _menu(
  BuildContext context,
  Offset point,
  DesktopWindow w,
  DesktopController c,
  bool snap,
) async {
  final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
  final p = overlay.globalToLocal(point);
  final command = await showMenu<VoidCallback>(
    context: context,
    position: RelativeRect.fromRect(p & Size.zero, Offset.zero & overlay.size),
    items: [
      for (final entry in <String, VoidCallback>{
        if (snap) 'Snap left': () => c.snap(w.id, left: true),
        if (snap) 'Snap right': () => c.snap(w.id, left: false),
        if (w.placement != Placement.floating || w.minimized)
          'Restore': () => c.restore(w.id),
        if (w.placement != Placement.maximized)
          'Maximize': () => c.maximize(w.id),
        if (!w.minimized) 'Minimize': () => c.minimize(w.id),
        'Close': () => c.close(w.id),
      }.entries)
        PopupMenuItem(value: entry.value, child: Text(entry.key)),
    ],
  );
  if (context.mounted) command?.call();
}
