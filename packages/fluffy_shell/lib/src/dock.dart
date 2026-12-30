import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/gestures.dart'
    show DragStartBehavior, PointerDeviceKind;
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'centre_of.dart';
import 'dock_reorder.dart';
import 'l10n.dart';
import 'notifications.dart';
import 'scroll_lane.dart';
import 'sound.dart';
import 'status_pill.dart';

/// An app or one of its windows, as the dock shows it, with the host's own
/// window id of type [T].
@immutable
class DockEntry<T> {
  const DockEntry({
    required this.app,
    this.window,
    this.number = 1,
    this.active = false,
    this.minimized = false,
    this.multiple = false,
  });

  final Application app;

  /// The window's id, or null for an app that isn't open.
  final T? window;

  /// The window's number among the app's, as in "Notes 2".
  final int number;

  /// Whether the window is the one in front, which gets the longer mark.
  final bool active;

  /// Whether the window is minimized, which gets a hollow mark.
  final bool minimized;

  /// Whether the app has more than one window: the icon shows [number].
  final bool multiple;
}

/// The screen edge the dock sits on.
enum DockEdge {
  bottom,
  left,
  right;

  /// Whether the dock runs down the side of the screen.
  bool get vertical => this != bottom;
}

/// How long the strip is while the dock is attached to its edge.
enum DockedStyle { fit, full }

/// The dock's sizes, floating and attached to its edge, for the user's
/// choices.
class DockMetrics {
  const DockMetrics({
    required this.icon,
    required this.dockedIcon,
    required this.touch,
  });

  /// The sizes for icons of [size] floating and [dockedSize] in the strip,
  /// on a [compact] screen or a [touch] one.
  factory DockMetrics.sized({
    required double size,
    required double dockedSize,
    required bool compact,
    required bool touch,
  }) => DockMetrics(
    icon: compact ? math.min(size, 34) : size,
    // A finger needs 40 point targets: the strip keeps 32 point icons.
    dockedIcon: touch ? math.max(dockedSize, 32) : dockedSize,
    touch: touch,
  );

  /// The floating dock's icon size.
  final double icon;

  /// The strip's icon size.
  final double dockedIcon;
  final bool touch;

  /// The gap between the floating dock and its edge.
  static const margin = 12.0;

  double get chip => icon + 8;
  double get thickness => chip + 12;

  /// The depth the floating dock takes from its edge.
  double get extent => thickness + 2 * margin;

  /// Strip targets stay at least 28 points, above the 24 point minimum.
  double get dockedChip => math.max(touch ? 40 : 28, dockedIcon + 8);

  /// The space around the strip's targets, the same on every side.
  static const stripPad = 4.0;

  /// The depth of the strip, which the work area always leaves free.
  double get strip => dockedChip + 2 * stripPad;

  @override
  bool operator ==(Object other) =>
      other is DockMetrics &&
      other.icon == icon &&
      other.dockedIcon == dockedIcon &&
      other.touch == touch;

  @override
  int get hashCode => Object.hash(icon, dockedIcon, touch);
}

/// A dock on a screen edge: floating, or attached as a slim strip. It moves
/// between the two with position, size and corners together, or
/// cross-fades with reduced motion.
///
/// It shows the launcher button, the [pinned] apps, the [running] ones that
/// aren't pinned, the status buttons and the clock. [T] is the host's type
/// of window id.
class Dock<T> extends StatefulWidget {
  const Dock({
    super.key,
    required this.pinned,
    required this.running,
    required this.appIcon,
    required this.onPress,
    required this.metrics,
    required this.edge,
    this.onMenu,
    this.onReorder,
    this.docked = false,
    this.dockedStyle = DockedStyle.fit,
    this.magnify = false,
    this.indicator = 4,
    this.glass = true,
    this.onLauncher,
    this.launcherOpen = false,
    this.launcherKeys,
    this.notifications,
    this.onNotifications,
    this.notificationsKeys,
    this.notificationsOpen = false,
    this.system,
    this.sound,
    this.onSettings,
    this.settingsOpen = false,
    this.settingsKeys,
    this.showClock = true,
    this.tray,
    this.status,
    this.onHide,
    this.measureIn,
    this.onFloatingBounds,
  });

  /// The pinned apps, one entry per app, or per window of an open one.
  final List<DockEntry<T>> pinned;

  /// The open apps that aren't pinned, one entry per window.
  final List<DockEntry<T>> running;

  /// An app's icon at a size in points.
  final Widget Function(AppId app, double size) appIcon;

  /// Called when an entry is pressed: open the app, or bring its window
  /// forward, or minimize the active one.
  final ValueChanged<DockEntry<T>> onPress;

  /// Opens an entry's menu at a point on screen, on a right-click or a
  /// long press.
  final void Function(BuildContext context, DockEntry<T> entry, Offset point)?
  onMenu;

  /// Puts the pinned apps in a new order, after one was dragged along the
  /// dock; an open app dropped among them comes in the list to be pinned.
  /// Null keeps the icons where they are.
  final ValueChanged<List<AppId>>? onReorder;

  final DockMetrics metrics;
  final DockEdge edge;

  /// Whether the dock is the slim strip attached to its edge.
  final bool docked;

  /// How long the strip is.
  final DockedStyle dockedStyle;

  /// Whether a floating dock's icon grows under the pointer.
  final bool magnify;

  /// How long the active window's mark grows, in points; 4 keeps a dot.
  final double indicator;

  /// Whether the dock is frosted glass, or solid.
  final bool glass;

  /// Opens or closes the launcher; null leaves out its button.
  final VoidCallback? onLauncher;
  final bool launcherOpen;

  /// The keys that open the launcher, as a person reads them, for its
  /// tooltip. Null when it has none.
  final String? launcherKeys;

  /// The bell's notifications; null leaves out the bell.
  final NotificationProvider? notifications;
  final VoidCallback? onNotifications;
  final bool notificationsOpen;

  /// The keys that open the notifications, as a person reads them, for the
  /// bell's tooltip. Null when they have none.
  final String? notificationsKeys;

  /// The battery shown beside the clock.
  final SystemStatus? system;

  /// The device's sound, shown in the status button.
  final SoundOutput? sound;

  /// Opens the desktop's Settings. Its gear is in the notification panel;
  /// the dock shows one only where there is no panel to hold it.
  final VoidCallback? onSettings;
  final bool settingsOpen;
  final String? settingsKeys;
  final bool showClock;

  /// The host's own controls beside the clock, placed in a [DockTray].
  final WidgetBuilder? tray;

  /// Buttons before the bell, as a virtual desktops switch, at the size
  /// the dock gives.
  final List<Widget> Function(DockButtonSize size)? status;

  /// Hides the dock: shows a hide button, and hides on a tap outside.
  final VoidCallback? onHide;

  /// Where [onFloatingBounds] measures from: its render box, or the
  /// screen when null.
  final GlobalKey? measureIn;

  /// Told where the floating dock is, to know when windows cover it.
  final ValueChanged<Rect>? onFloatingBounds;

  @override
  State<Dock<T>> createState() => _DockState<T>();
}

/// The size of a status button in the dock, and its icon's and corners'.
typedef DockButtonSize = ({double size, double iconSize, double radius});

class _DockState<T> extends State<Dock<T>> with SingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 200);
  final _panel = GlobalKey(debugLabel: 'Dock');

  // While reduced motion cross-fades, both docks are on screen at once.
  final _strip = GlobalKey(debugLabel: 'Docked dock');
  late final _docking = AnimationController(
    vsync: this,
    duration: _duration,
    value: widget.docked ? 1 : 0,
  );

  @override
  void didUpdateWidget(Dock<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.docked == widget.docked) return;
    final target = widget.docked ? 1.0 : 0.0;
    if (MediaQuery.disableAnimationsOf(context)) {
      _docking.value = target;
    } else {
      _docking.animateTo(target, curve: Curves.easeInOutCubicEmphasized);
    }
  }

  final _reorder = DockReorder();

  @override
  void dispose() {
    _docking.dispose();
    _reorder.dispose();
    super.dispose();
  }

  /// Tells the host where the dock floats, to know when windows cover it.
  void _measure() {
    final report = widget.onFloatingBounds;
    if (!mounted || report == null || widget.docked || _docking.value != 0) {
      return;
    }
    final panel = _panel.currentContext?.findRenderObject();
    final within = widget.measureIn?.currentContext?.findRenderObject();
    if (panel is! RenderBox ||
        (widget.measureIn != null && within is! RenderBox) ||
        !panel.hasSize ||
        !panel.attached) {
      return;
    }
    report(
      MatrixUtils.transformRect(
        panel.getTransformTo(within is RenderBox ? within : null),
        Offset.zero & panel.size,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    if (MediaQuery.disableAnimationsOf(context)) {
      return AnimatedSwitcher(
        duration: DesktopStyle.motion,
        layoutBuilder: (current, previous) =>
            Stack(children: [...previous, ?current]),
        child: KeyedSubtree(
          key: ValueKey(widget.docked),
          child: _at(widget.docked ? 1 : 0),
        ),
      );
    }
    return AnimatedBuilder(
      animation: _docking,
      builder: (context, _) {
        if (_docking.value == 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
        }
        return _at(_docking.value);
      },
    );
  }

  /// The dock [t] of the way from floating to its strip.
  Widget _at(double t) {
    final m = widget.metrics;
    final edge = widget.edge;
    final full = widget.dockedStyle == DockedStyle.full;
    double lerp(double a, double b) => a + (b - a) * t;
    final margin = lerp(DockMetrics.margin, 0);
    // Floating, the dock rounds like a window. Docked, corners away from
    // the edge round like an island and corners on it go square.
    final look = DesktopLook.of(context);
    final away = Radius.circular(
      lerp(look.radius, full ? 0 : look.islandRadius),
    );
    final onEdge = Radius.circular(lerp(look.radius, 0));
    final shape = switch (edge) {
      DockEdge.bottom => BorderRadius.vertical(top: away, bottom: onEdge),
      DockEdge.left => BorderRadius.horizontal(left: onEdge, right: away),
      DockEdge.right => BorderRadius.horizontal(left: away, right: onEdge),
    };
    return Padding(
      padding: switch (edge) {
        DockEdge.bottom => EdgeInsets.only(bottom: margin),
        DockEdge.left => EdgeInsets.only(left: margin),
        DockEdge.right => EdgeInsets.only(right: margin),
      },
      child: Align(
        alignment: switch (edge) {
          DockEdge.bottom => Alignment.bottomCenter,
          DockEdge.left => Alignment.centerLeft,
          DockEdge.right => Alignment.centerRight,
        },
        child: _Panel<T>(
          dock: widget,
          reorder: _reorder,
          panelKey: t == 1 && MediaQuery.disableAnimationsOf(context)
              ? _strip
              : _panel,
          edge: edge,
          icon: lerp(m.icon, m.dockedIcon),
          chip: lerp(m.chip, m.dockedChip),
          thickness: lerp(m.thickness, m.strip),
          shape: shape,
          inset: lerp(8, 0),
          fill: full ? t : 0,
          docked: t > .5,
          magnify: t == 0 && widget.magnify,
        ),
      ),
    );
  }
}

class _Panel<T> extends StatelessWidget {
  const _Panel({
    required this.dock,
    required this.reorder,
    required this.panelKey,
    required this.edge,
    required this.icon,
    required this.chip,
    required this.thickness,
    required this.shape,
    required this.inset,
    required this.fill,
    required this.docked,
    required this.magnify,
  });
  final Dock<T> dock;
  final DockReorder reorder;
  final GlobalKey panelKey;
  final DockEdge edge;

  /// Sizes of an app icon, of its target and of the dock across its edge.
  final double icon, chip, thickness;
  final BorderRadius shape;

  /// The space kept from the screen's sides along the edge.
  final double inset;

  /// How much of the edge's length the dock fills at least, from 0 to 1.
  final double fill;
  final bool docked, magnify;

  /// The space between the dock's edge and its targets, the same on every
  /// side.
  double get pad => (thickness - chip) / 2;

  /// The corner radius of a target [size] across. Its highlight wraps the
  /// icon tile inside it: the tile's radius plus the space around it, so
  /// the two curves stay parallel, as on Apple's platforms.
  double radiusFor(double size) => icon * .27 + math.max(0, size - icon) / 2;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _build);

  Widget _build(BuildContext context, BoxConstraints box) {
    final vertical = edge.vertical;
    final axis = vertical ? Axis.vertical : Axis.horizontal;
    final space = vertical ? box.maxHeight : box.maxWidth;
    final compact = space < 530;
    final colors = context.palette;
    final canHide = dock.onHide != null;
    final showClock = dock.showClock;
    final pinned = dock.pinned;
    final running = dock.running;
    // Each app once, with how many icons it shows: one per window.
    List<(AppId, int)> apps(List<DockEntry<T>> entries) {
      final counts = <AppId, int>{};
      for (final entry in entries) {
        counts.update(entry.app.id, (n) => n + 1, ifAbsent: () => 1);
      }
      return [
        for (final MapEntry(:key, :value) in counts.entries) (key, value),
      ];
    }

    final pinnedApps = apps(pinned);
    reorder.lay([...pinnedApps, ...apps(running)], pinnedApps.length);
    _DockIcon<T> tile(DockEntry<T> entry) => _DockIcon<T>(
      key: switch (entry.window) {
        null => ValueKey(entry.app.id.value),
        final window => ValueKey<T>(window),
      },
      dock: dock,
      reorder: dock.onReorder == null ? null : reorder,
      entry: entry,
      edge: edge,
      icon: icon,
      chip: chip,
      thickness: thickness,
      radius: radiusFor(chip),
      magnify: magnify,
    );
    List<Widget> icons(Iterable<DockEntry<T>> entries) => [
      for (final entry in entries) tile(entry),
    ];
    // Dividers keep the floating dock's proportions at every size.
    final indent = (thickness * 16 / 60).roundToDouble();
    final divider = vertical
        ? FluffyDivider(
            extent: 14,
            indent: indent,
            endIndent: indent,
            color: colors.hairline,
          )
        : FluffyDivider.vertical(
            extent: 14,
            indent: indent,
            endIndent: indent,
            color: colors.hairline,
          );

    final length = math.max(1.0, space - 2 * inset);
    final showTime = showClock && length >= (canHide ? 420 : 332);
    final DockButtonSize button = (
      size: docked ? chip : chip - 8,
      iconSize: math.max(14.0, icon / 2),
      radius: radiusFor(docked ? chip : chip - 8),
    );
    // On a narrow screen the time goes below the tray.
    final overClock = compact && showTime && !vertical;
    final trayBuilder = dock.tray;
    final tray = trayBuilder == null
        ? null
        : DockTray(
            axis: axis,
            docked: docked,
            edge: edge,
            button: button,
            overClock: overClock,
            child: Builder(builder: trayBuilder),
          );
    final traySlot = tray == null
        ? null
        : ConstrainedBox(
            constraints: vertical
                ? BoxConstraints(
                    maxWidth: thickness - 4,
                    maxHeight: thickness * 4,
                  )
                : BoxConstraints(
                    maxWidth: compact
                        ? (length - 232).clamp(96.0, 144.0)
                        : length * .37,
                  ),
            child: FittedBox(fit: BoxFit.scaleDown, child: tray),
          );
    // The strip has room for the time alone; down a side it stacks.
    final time = vertical
        ? SizedBox(
            width: thickness - 6,
            child: _Clock(compact: true, stacked: true),
          )
        : ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 100),
            child: _Clock(compact: compact || thickness < 50),
          );
    final notifications = dock.notifications;
    final system = dock.system;
    final status = [
      ...?dock.status?.call(button),
      if (notifications != null || system?.battery != null)
        DockStatusPill(
          notifications: notifications,
          system: compact ? null : system,
          sound: dock.sound,
          open: dock.notificationsOpen,
          onPressed: dock.onNotifications,
          keys: dock.notificationsKeys,
          size: button.size,
          iconSize: button.iconSize,
          radius: button.radius,
          vertical: vertical,
        ),
      if ((notifications, dock.onSettings) case (null, final onSettings?))
        DesktopIconButton(
          label: shellL10n().panelSettings,
          tooltip: _withKeys(shellL10n().panelSettings, dock.settingsKeys),
          icon: LucideIcons.settings,
          size: button.size,
          iconSize: button.iconSize,
          radius: button.radius,
          background: dock.settingsOpen ? colors.selected : null,
          onPressed: onSettings,
        ),
    ];
    // The icon lane scrolls on its own. The launcher and tray never scroll
    // offscreen, even with many independent instances of the same app.
    final minimum = compact ? 290.0 : 420.0;
    final children = [
      if (dock.onLauncher case final onLauncher?)
        // The launcher sits among the apps as one of them: a tile the
        // size of their icons, on a target the size of theirs.
        DesktopButton(
          tooltip: _withKeys(shellL10n().dockLauncher, dock.launcherKeys),
          semanticLabel: shellL10n().dockLauncher,
          width: chip,
          height: chip,
          radius: radiusFor(chip),
          background: dock.launcherOpen ? colors.selected : null,
          onPressed: onLauncher,
          child: Container(
            width: icon,
            height: icon,
            decoration: roundedDecoration(
              BorderRadius.circular(icon * .27),
              color: colors.well,
            ),
            child: Icon(
              dock.launcherOpen ? LucideIcons.x : LucideIcons.search,
              size: math.max(14, icon * .55),
            ),
          ),
        ),
      if (pinned.isNotEmpty || running.isNotEmpty) ...[
        divider,
        Flexible(
          child: ScrollLane(
            axis: axis,
            child: Flex(
              direction: axis,
              mainAxisSize: MainAxisSize.min,
              children: [
                ...icons(pinned),
                if (pinned.isNotEmpty && running.isNotEmpty) divider,
                ...icons(running),
              ],
            ),
          ),
        ),
      ],
      if ((dock.onLauncher != null ||
              pinned.isNotEmpty ||
              running.isNotEmpty) &&
          (traySlot != null || showTime || status.isNotEmpty))
        divider,
      ...status,
      if (traySlot != null && overClock)
        // Together as high as an app, so they keep an app's gap to the
        // dock's edges.
        SizedBox(
          height: chip,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(child: traySlot),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 16),
                child: time,
              ),
            ],
          ),
        )
      else ...[
        ?traySlot,
        if (showTime) time,
      ],
      if (canHide)
        DesktopIconButton(
          label: shellL10n().dockHide,
          icon: switch (edge) {
            DockEdge.bottom => LucideIcons.chevronDown,
            DockEdge.left => LucideIcons.chevronLeft,
            DockEdge.right => LucideIcons.chevronRight,
          },
          onPressed: dock.onHide,
        ),
      // The status button and the tray's are smaller than the apps: the
      // difference at the end keeps their gap to the dock's edge the same
      // as to its top and bottom, so their hover nests in its corner.
      if (status.isNotEmpty || traySlot != null || canHide)
        SizedBox.square(dimension: (chip - button.size) / 2),
    ];
    final most = math.max(length, minimum);
    final least = math.min(fill * space, most);
    return Padding(
      padding: vertical
          ? EdgeInsets.symmetric(vertical: inset)
          : EdgeInsets.symmetric(horizontal: inset),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: vertical
              ? BoxConstraints(maxHeight: most, minHeight: least)
              : BoxConstraints(maxWidth: most, minWidth: least),
          child: TapRegion(
            onTapOutside: canHide ? (_) => dock.onHide!() : null,
            child: GlassPanel(
              key: panelKey,
              dock: true,
              blur: dock.glass,
              borderRadius: shape,
              child: SizedBox(
                width: vertical ? thickness : null,
                height: vertical ? null : thickness,
                child: Padding(
                  padding: vertical
                      ? EdgeInsets.symmetric(vertical: pad)
                      : EdgeInsets.symmetric(horizontal: pad),
                  child: Flex(
                    direction: axis,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: children,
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

class _DockIcon<T> extends StatefulWidget {
  const _DockIcon({
    super.key,
    required this.dock,
    required this.reorder,
    required this.entry,
    required this.edge,
    required this.icon,
    required this.chip,
    required this.thickness,
    required this.radius,
    this.magnify = false,
  });
  final Dock<T> dock;

  /// Drags the app along the dock; null when it can't move.
  final DockReorder? reorder;
  final DockEntry<T> entry;
  final DockEdge edge;
  final double icon, chip, thickness;

  /// The target's corner radius, nested in the dock's.
  final double radius;
  final bool magnify;
  @override
  State<_DockIcon<T>> createState() => _DockIconState<T>();
}

class _DockIconState<T> extends State<_DockIcon<T>> {
  bool _selected = false;
  bool _hover = false;
  double _from = 0;

  double _along(Offset point) => widget.edge.vertical ? point.dy : point.dx;

  /// A drag that never got past the slop was a click with a shaky hand.
  void _drop(DockReorder reorder) {
    final (:moved, :pinned) = reorder.end();
    if (!moved) widget.dock.onPress(widget.entry);
    if (pinned != null) widget.dock.onReorder?.call(pinned);
  }

  /// The icon, moved along the dock while it or another is dragged.
  Widget _shifted(Widget child) {
    final reorder = widget.reorder;
    if (reorder == null) return child;
    final app = widget.entry.app.id;
    final vertical = widget.edge.vertical;
    // A mouse drags the app along the dock. A finger's drag scrolls it,
    // and its long press opens the menu.
    return GestureDetector(
      supportedDevices: const {PointerDeviceKind.mouse},
      dragStartBehavior: DragStartBehavior.down,
      onPanStart: (details) {
        _from = _along(details.localPosition);
        reorder.start(app, widget.chip + 4);
      },
      onPanUpdate: (details) =>
          reorder.update(_along(details.localPosition) - _from),
      onPanEnd: (_) => _drop(reorder),
      onPanCancel: reorder.cancel,
      child: ListenableBuilder(
        listenable: reorder,
        child: child,
        builder: (context, child) => TweenAnimationBuilder<double>(
          tween: Tween(end: reorder.shift(app)),
          duration:
              reorder.dragging == app ||
                  reorder.settling ||
                  MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : DesktopStyle.motion,
          curve: Curves.easeOutCubic,
          child: child,
          builder: (context, shift, child) => Transform.translate(
            offset: vertical ? Offset(0, shift) : Offset(shift, 0),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dock = widget.dock;
    final entry = widget.entry;
    final open = entry.window != null;
    final app = entry.app;
    final selected = open && entry.active;
    final colors = context.palette;
    final chip = widget.chip;
    // Open apps have a dot. The active one's can grow into a bar.
    final length = selected ? dock.indicator : 4.0;
    final edge = widget.edge;
    final vertical = edge.vertical;
    if (selected && !_selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Scrollable.ensureVisible(context, alignment: .5);
      });
    }
    _selected = selected;

    void menu(Offset point) => dock.onMenu?.call(context, entry, point);

    final label = !open
        ? shellL10n().appOpenNamed(app.title)
        : shellL10n().windowNumbered(app.title, entry.number);
    // The button creates its own semantics node. Keep its name, status and
    // long-press menu on the same control for assistive technology. The
    // menu's gestures stay out of it: their recognizer would add a tap
    // that does nothing, and take the button's place.
    return MergeSemantics(
      child: GestureDetector(
        excludeFromSemantics: true,
        onSecondaryTapUp: (details) => menu(details.globalPosition),
        onLongPressStart: (details) => menu(details.globalPosition),
        child: _shifted(
          Semantics(
            label: label,
            selected: selected,
            onLongPress: switch (dock.onMenu) {
              null => null,
              _ => () => menu(centreOf(context)),
            },
            hint: !open
                ? shellL10n().appLaunch
                : entry.minimized
                ? shellL10n().windowRestore
                : entry.active && !dock.launcherOpen
                ? shellL10n().windowMinimize
                : shellL10n().windowActivate,
            child: SizedBox(
              width: vertical ? widget.thickness : chip + 4,
              height: vertical ? chip + 4 : widget.thickness,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _Magnify(
                    enabled: widget.magnify,
                    hover: _hover,
                    onHover: (hover) => setState(() => _hover = hover),
                    child: DesktopButton(
                      width: chip,
                      height: chip,
                      radius: widget.radius,
                      background: selected ? colors.well : null,
                      onPressed: () => dock.onPress(entry),
                      // Android can expose a tooltip separately from the button
                      // name. Keep this copy purely visual on every platform.
                      child: ExcludeSemantics(
                        child: FluffyTooltip(
                          message: label,
                          child: SizedBox.square(
                            dimension: chip,
                            child: Center(
                              child: dock.appIcon(app.id, widget.icon),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Below 24 points the window number would cover the icon.
                  if (entry.multiple && open && widget.icon >= 24)
                    Positioned(
                      top: 3,
                      right: 0,
                      child: IgnorePointer(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 1,
                          ),
                          decoration: roundedDecoration(
                            BorderRadius.circular(6),
                            color: colors.raised,
                            side: BorderSide(color: colors.hairline),
                          ),
                          child: Text(
                            '${entry.number}',
                            semanticsLabel: '',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (open)
                    Positioned(
                      bottom: edge == DockEdge.bottom ? 2 : null,
                      left: edge == DockEdge.left ? 2 : null,
                      right: edge == DockEdge.right ? 2 : null,
                      child: IgnorePointer(
                        child: AnimatedContainer(
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : DesktopStyle.motion,
                          width: vertical ? 4 : length,
                          height: vertical ? length : 4,
                          decoration: roundedDecoration(
                            BorderRadius.circular(4),
                            color: entry.minimized
                                ? FluffyColors.transparent
                                : selected
                                ? colors.primary
                                : colors.onSurface,
                            side: entry.minimized
                                ? BorderSide(color: colors.secondaryText)
                                : BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Clock extends StatefulWidget {
  const _Clock({required this.compact, this.stacked = false});
  final bool compact;

  /// Hours over minutes, to fit down the side of the screen.
  final bool stacked;

  @override
  State<_Clock> createState() => _ClockState();
}

class _ClockState extends State<_Clock> {
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (TickerMode.valuesOf(context).enabled) _schedule();
  }

  void _schedule() {
    final now = DateTime.now();
    final next = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );
    _timer = Timer(next.difference(now), () {
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Semantics(
      container: true,
      child: FluffyTooltip(
        message: _fullDate(now),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: widget.stacked
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.end,
              children: [
                Text(
                  _time(
                    now,
                    MediaQuery.alwaysUse24HourFormatOf(context),
                    stacked: widget.stacked,
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                if (!widget.compact)
                  Text(
                    _shortDate(now),
                    style: TextStyle(
                      fontSize: 11,
                      color: context.palette.secondaryText,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _time(DateTime now, bool twentyFour, {bool stacked = false}) {
  final minute = '${now.minute}'.padLeft(2, '0');
  final gap = stacked ? '\n' : ':';
  if (twentyFour) return '${'${now.hour}'.padLeft(2, '0')}$gap$minute';
  final hour = now.hour % 12;
  // The language's own AM or PM, such as SA or CH in Vietnamese.
  final half = DateFormat('a', FluffyL10n.current.toLanguageTag()).format(now);
  return '${hour == 0 ? 12 : hour}$gap$minute${stacked ? '\n' : ' '}$half';
}

String _shortDate(DateTime now) =>
    DateFormat.yMMMd(FluffyL10n.current.toLanguageTag()).format(now);

String _fullDate(DateTime now) =>
    DateFormat.yMMMMEEEEd(FluffyL10n.current.toLanguageTag()).format(now);

/// Enlarges a floating dock icon under the pointer, within the dock.
class _Magnify extends StatelessWidget {
  const _Magnify({
    required this.enabled,
    required this.hover,
    required this.onHover,
    required this.child,
  });
  final bool enabled, hover;
  final ValueChanged<bool> onHover;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: AnimatedScale(
        scale: hover ? 1.2 : 1,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : DesktopStyle.motion,
        curve: Curves.easeOutCubic,
        child: child,
      ),
    );
  }
}

/// Where a system tray built by [Dock.tray] sits:
/// down the side of the screen, or in the slim docked strip. A tray can
/// stack its controls or leave out labels to fit.
class DockTray extends InheritedWidget {
  const DockTray({
    super.key,
    required this.axis,
    required this.docked,
    this.edge = DockEdge.bottom,
    this.button,
    this.overClock = false,
    required super.child,
  });

  /// The size, icon size and corner radius of the dock's own buttons, such
  /// as its bell: a tray's buttons take them, so their hover nests in the
  /// dock's corners as the bell's does.
  final DockButtonSize? button;

  /// The screen edge the dock is on. A control that marks something open
  /// puts its dot on this side, as the dock's icons do.
  final DockEdge edge;

  /// The direction the dock runs: vertical down the side of the screen.
  final Axis axis;

  /// Whether the dock is the slim strip attached to its edge.
  final bool docked;

  /// Whether the time sits below the tray, as on a phone. There is little
  /// height then, so a tray does well to leave out its own gaps.
  final bool overClock;

  /// The tray's place in the dock, or null outside one.
  static DockTray? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DockTray>();

  @override
  bool updateShouldNotify(DockTray oldWidget) =>
      axis != oldWidget.axis ||
      docked != oldWidget.docked ||
      overClock != oldWidget.overClock ||
      button != oldWidget.button ||
      edge != oldWidget.edge;
}

/// [name] with the [keys] that press it, for a tooltip, or [name] alone.
String _withKeys(String name, String? keys) => switch (keys) {
  final keys? => shellL10n().withKeys(name, keys),
  null => name,
};
