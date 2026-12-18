part of 'fluffy_desktop.dart';

/// The dock's sizes, floating and attached to its edge, for the user's
/// choices.
class _DockMetrics {
  const _DockMetrics({
    required this.icon,
    required this.dockedIcon,
    required this.touch,
  });

  factory _DockMetrics.of(
    DesktopPreferences prefs, {
    required bool compact,
    required bool touch,
  }) => _DockMetrics(
    icon: compact ? math.min(prefs.dockSize, 34) : prefs.dockSize,
    // A finger needs 40 point targets: the strip keeps 32 point icons.
    dockedIcon: touch ? math.max(prefs.dockedSize, 32) : prefs.dockedSize,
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
      other is _DockMetrics &&
      other.icon == icon &&
      other.dockedIcon == dockedIcon &&
      other.touch == touch;

  @override
  int get hashCode => Object.hash(icon, dockedIcon, touch);
}

/// Moves the dock between floating and its strip: position, size and
/// corners together, or a cross-fade with reduced motion.
class _DockHost extends StatefulWidget {
  const _DockHost({
    required this.shell,
    required this.docked,
    required this.metrics,
    required this.edge,
  });
  final _DesktopState shell;
  final bool docked;
  final _DockMetrics metrics;
  final DockEdge edge;

  @override
  State<_DockHost> createState() => _DockHostState();
}

class _DockHostState extends State<_DockHost>
    with SingleTickerProviderStateMixin {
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
  void didUpdateWidget(_DockHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.docked == widget.docked) return;
    final target = widget.docked ? 1.0 : 0.0;
    if (MediaQuery.disableAnimationsOf(context)) {
      _docking.value = target;
    } else {
      _docking.animateTo(target, curve: Curves.easeInOutCubicEmphasized);
    }
  }

  @override
  void dispose() {
    _docking.dispose();
    super.dispose();
  }

  /// Tells the shell where the dock floats, to know when windows cover it.
  void _measure() {
    if (!mounted || widget.docked || _docking.value != 0) return;
    final panel = _panel.currentContext?.findRenderObject();
    final desk = widget.shell._desk.currentContext?.findRenderObject();
    if (panel is! RenderBox ||
        desk is! RenderBox ||
        !panel.hasSize ||
        !panel.attached) {
      return;
    }
    widget.shell._measureDock(
      MatrixUtils.transformRect(
        panel.getTransformTo(desk),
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
    final full = widget.shell.preferences.dockedStyle == DockedStyle.full;
    double lerp(double a, double b) => a + (b - a) * t;
    final margin = lerp(_DockMetrics.margin, 0);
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
        child: _Dock(
          shell: widget.shell,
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
          magnify: t == 0 && widget.shell.preferences.dockMagnify,
        ),
      ),
    );
  }
}

class _Dock extends StatelessWidget {
  const _Dock({
    required this.shell,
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
  final _DesktopState shell;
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
    final canHide = shell._revealed;
    final showClock = shell.widget.showClock && shell.preferences.showClock;
    final applications = shell.available
        ? shell.controller.provider.applications.toList()
        : <Application>[];
    final windows = <AppId, List<DesktopWindow>>{};
    for (final window in shell.controller.windows) {
      (windows[window.app.id] ??= []).add(window);
    }
    for (final group in windows.values) {
      group.sort((a, b) => a.id.value.compareTo(b.id.value));
    }
    final pinned = applications
        .where(
          (a) => shell.preferences.isPinned(a.id, byDefault: a.pinnedByDefault),
        )
        .toList();
    final running = applications
        .where(
          (a) =>
              !shell.preferences.isPinned(a.id, byDefault: a.pinnedByDefault) &&
              windows.containsKey(a.id),
        )
        .toList();
    _DockIcon tile(Application app, [DesktopWindow? window]) => _DockIcon(
      key: window == null ? null : ObjectKey(window),
      shell: shell,
      app: app,
      window: window,
      edge: edge,
      icon: icon,
      chip: chip,
      thickness: thickness,
      radius: radiusFor(chip),
      magnify: magnify,
      multiple: window != null && windows[app.id]!.length > 1,
    );
    List<Widget> icons(Iterable<Application> apps) => [
      for (final app in apps)
        if (!windows.containsKey(app.id))
          tile(app)
        else
          for (final window in windows[app.id]!) tile(app, window),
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
    final trayBuilder = shell.widget.systemTrayBuilder;
    final tray = trayBuilder == null
        ? null
        : DockTray(
            axis: axis,
            docked: docked,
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
    final notifications = shell.available ? shell.widget.notifications : null;
    final system = shell.widget.system;
    final status = [
      if (shell.available && shell.controller.desktops > 1)
        _DesktopsButton(
          shell: shell,
          size: docked ? chip : chip - 8,
          iconSize: math.max(14, icon / 2),
          radius: radiusFor(docked ? chip : chip - 8),
        ),
      if (notifications != null)
        _Bell(
          shell: shell,
          provider: notifications,
          size: docked ? chip : chip - 8,
          iconSize: math.max(14, icon / 2),
          radius: radiusFor(docked ? chip : chip - 8),
        ),
      if (system != null && !compact)
        _Battery(status: system, iconOnly: vertical),
    ];
    // The icon lane scrolls on its own. The launcher and tray never scroll
    // offscreen, even with many independent instances of the same app.
    final minimum = compact ? 290.0 : 420.0;
    final children = [
      if (shell.available)
        // The launcher sits among the apps as one of them: a tile the
        // size of their icons, on a target the size of theirs.
        DesktopButton(
          tooltip: desktopL10n().dockLauncher,
          width: chip,
          height: chip,
          radius: radiusFor(chip),
          background: shell._launcher ? colors.selected : null,
          onPressed: shell.toggleLauncher,
          child: Container(
            width: icon,
            height: icon,
            decoration: roundedDecoration(
              BorderRadius.circular(icon * .27),
              color: colors.well,
            ),
            child: Icon(
              shell._launcher ? LucideIcons.x : LucideIcons.search,
              size: math.max(14, icon * .55),
            ),
          ),
        ),
      if (pinned.isNotEmpty || running.isNotEmpty) ...[
        divider,
        Flexible(
          child: _Lane(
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
      if (shell.available &&
          (traySlot != null || showTime || status.isNotEmpty))
        divider,
      ...status,
      if (traySlot != null && compact && showTime && !vertical)
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: traySlot),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 16),
              child: time,
            ),
          ],
        )
      else ...[
        ?traySlot,
        if (showTime) time,
      ],
      if (canHide)
        DesktopIconButton(
          label: desktopL10n().dockHide,
          icon: switch (edge) {
            DockEdge.bottom => LucideIcons.chevronDown,
            DockEdge.left => LucideIcons.chevronLeft,
            DockEdge.right => LucideIcons.chevronRight,
          },
          onPressed: shell._hideDock,
        ),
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
            onTapOutside: canHide ? (_) => shell._hideDock() : null,
            child: GlassPanel(
              key: panelKey,
              dock: true,
              blur: shell.preferences.translucent,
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

/// Scrolls the dock's icons on their own. Across a horizontal lane, also
/// accept a conventional mouse wheel; leave horizontal trackpad gestures to
/// the scrollable itself.
class _Lane extends StatefulWidget {
  const _Lane({required this.axis, required this.child});
  final Axis axis;
  final Widget child;

  /// How far the fade at a clipped end reaches.
  static const fade = 20.0;

  @override
  State<_Lane> createState() => _LaneState();
}

/// Fades an end of the lane while icons are hidden past it, so a cut icon
/// reads as more to scroll to.
class _LaneState extends State<_Lane> {
  bool _before = false, _after = false;

  bool _measure(ScrollMetrics metrics) {
    final before = metrics.extentBefore > .5;
    final after = metrics.extentAfter > .5;
    if (before != _before || after != _after) {
      // Metrics arrive during layout; show the change on the next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _before = before;
            _after = after;
          });
        }
      });
    }
    return false;
  }

  Widget _scrolls(BuildContext context) => SingleChildScrollView(
    scrollDirection: widget.axis,
    child: widget.axis == Axis.vertical
        ? widget.child
        : Builder(
            builder: (context) => Listener(
              behavior: HitTestBehavior.translucent,
              onPointerSignal: (event) {
                if (event is! PointerScrollEvent ||
                    event.scrollDelta.dx != 0 ||
                    event.scrollDelta.dy == 0) {
                  return;
                }
                final position = Scrollable.of(context).position;
                final delta = event.scrollDelta.dy;
                if (delta > 0
                    ? position.extentAfter > 0
                    : position.extentBefore > 0) {
                  GestureBinding.instance.pointerSignalResolver.register(
                    event,
                    (_) => position.pointerScroll(delta),
                  );
                }
              },
              child: widget.child,
            ),
          ),
  );

  @override
  Widget build(BuildContext context) {
    final lane = NotificationListener<ScrollMetricsNotification>(
      onNotification: (note) => _measure(note.metrics),
      child: NotificationListener<ScrollNotification>(
        onNotification: (note) => _measure(note.metrics),
        child: _scrolls(context),
      ),
    );
    // One shape of tree in every state, so the lane keeps its place.
    final vertical = widget.axis == Axis.vertical;
    final direction = Directionality.of(context);
    return ShaderMask(
      blendMode: _before || _after ? BlendMode.dstIn : BlendMode.dst,
      shaderCallback: (rect) {
        final length = vertical ? rect.height : rect.width;
        final edge = length <= 0 ? 0.0 : math.min(.4, _Lane.fade / length);
        return LinearGradient(
          begin: vertical
              ? Alignment.topCenter
              : AlignmentDirectional.centerStart.resolve(direction),
          end: vertical
              ? Alignment.bottomCenter
              : AlignmentDirectional.centerEnd.resolve(direction),
          colors: [
            _before ? FluffyColors.transparent : FluffyColors.white,
            FluffyColors.white,
            FluffyColors.white,
            _after ? FluffyColors.transparent : FluffyColors.white,
          ],
          stops: [0, edge, 1 - edge, 1],
        ).createShader(rect);
      },
      // Names the faded ends, for tests.
      child: MetaData(metaData: (_before, _after), child: lane),
    );
  }
}

class _DockIcon extends StatefulWidget {
  const _DockIcon({
    super.key,
    required this.shell,
    required this.app,
    required this.edge,
    required this.icon,
    required this.chip,
    required this.thickness,
    required this.radius,
    this.window,
    this.multiple = false,
    this.magnify = false,
  });
  final _DesktopState shell;
  final Application app;
  final DesktopWindow? window;
  final DockEdge edge;
  final double icon, chip, thickness;

  /// The target's corner radius, nested in the dock's.
  final double radius;
  final bool multiple, magnify;
  @override
  State<_DockIcon> createState() => _DockIconState();
}

class _DockIconState extends State<_DockIcon> {
  bool _selected = false;
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    final window = widget.window;
    final app = widget.app;
    final selected = window?.active ?? false;
    final colors = context.palette;
    final chip = widget.chip;
    // Open apps have a dot. The active one's can grow into a bar.
    final length = selected ? shell.preferences.indicator : 4.0;
    final edge = widget.edge;
    final vertical = edge.vertical;
    if (selected && !_selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Scrollable.ensureVisible(context, alignment: .5);
      });
    }
    _selected = selected;

    void menu(Offset point) {
      if (window == null) {
        _appMenu(context, shell, app, point);
      } else {
        _windowMenu(context, shell, window, point, dock: true);
      }
    }

    void press() {
      if (window == null) {
        shell.launch(app.id);
      } else if (window.active && !shell._launcher) {
        shell.controller.minimize(window.id);
      } else {
        shell.selectWindow(window.id);
      }
    }

    final label = window == null
        ? desktopL10n().appOpenNamed(app.title)
        : desktopL10n().windowNumbered(app.title, window.number);
    // The button creates its own semantics node. Keep its name, status and
    // long-press menu on the same control for assistive technology.
    return MergeSemantics(
      child: GestureDetector(
        onSecondaryTapUp: (details) => menu(details.globalPosition),
        onLongPressStart: (details) => menu(details.globalPosition),
        child: Semantics(
          label: label,
          selected: selected,
          hint: window == null
              ? desktopL10n().appLaunch
              : window.minimized
              ? desktopL10n().windowRestore
              : window.active && !shell._launcher
              ? desktopL10n().windowMinimize
              : desktopL10n().windowActivate,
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
                    onPressed: press,
                    // Android can expose a tooltip separately from the button
                    // name. Keep this copy purely visual on every platform.
                    child: ExcludeSemantics(
                      child: FluffyTooltip(
                        message: label,
                        child: SizedBox.square(
                          dimension: chip,
                          child: Center(child: shell.icon(app.id, widget.icon)),
                        ),
                      ),
                    ),
                  ),
                ),
                // Below 24 points the window number would cover the icon.
                if (widget.multiple && window != null && widget.icon >= 24)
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
                          '${window.number}',
                          semanticsLabel: '',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (window != null)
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
                          color: window.minimized
                              ? FluffyColors.transparent
                              : selected
                              ? colors.primary
                              : colors.onSurface,
                          side: window.minimized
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
    );
  }
}

/// Opens the notification panel. Only the bell rebuilds as notifications
/// arrive.
class _Bell extends StatelessWidget {
  const _Bell({
    required this.shell,
    required this.provider,
    required this.size,
    required this.iconSize,
    required this.radius,
  });
  final _DesktopState shell;
  final NotificationProvider provider;
  final double size, iconSize, radius;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: provider,
    builder: (context, _) {
      final colors = context.palette;
      final count = provider.notifications.length;
      // On the strip the badge shrinks with the bell, to leave it readable.
      final badge = size < 36 ? 13.0 : 17.0;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          DesktopIconButton(
            label: count == 0
                ? desktopL10n().notifications
                : desktopL10n().notificationsNew(count),
            icon: provider.doNotDisturb ?? false
                ? LucideIcons.bellOff
                : LucideIcons.bell,
            onPressed: shell.toggleNotifications,
            size: size,
            iconSize: iconSize,
            radius: radius,
            background: shell._notifications ? colors.selected : null,
          ),
          if (count > 0)
            Positioned(
              top: size < 36 ? 1 : 3,
              right: size < 36 ? 0 : 2,
              child: IgnorePointer(
                child: Container(
                  constraints: BoxConstraints(minWidth: badge),
                  height: badge,
                  padding: EdgeInsets.symmetric(horizontal: badge / 4),
                  alignment: Alignment.center,
                  decoration: roundedDecoration(
                    BorderRadius.circular(9),
                    color: const Color(0xffd93a2f),
                    side: BorderSide(color: colors.surface, width: 1.5),
                  ),
                  child: Text(
                    count > 9 ? '9+' : '$count',
                    semanticsLabel: '',
                    style: TextStyle(
                      color: FluffyColors.white,
                      fontSize: badge < 17 ? 8 : 10,
                      height: 1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

IconData _batteryIcon(BatteryStatus battery) => battery.charging
    ? LucideIcons.batteryCharging
    : battery.level >= 75
    ? LucideIcons.batteryFull
    : battery.level >= 40
    ? LucideIcons.batteryMedium
    : battery.level >= 15
    ? LucideIcons.batteryLow
    : LucideIcons.batteryWarning;

class _Battery extends StatelessWidget {
  const _Battery({required this.status, this.iconOnly = false});
  final SystemStatus status;

  /// Leaves the level to the tooltip, in a strip or down a side.
  final bool iconOnly;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: status,
    builder: (context, _) {
      final battery = status.battery;
      if (battery == null) return const SizedBox.shrink();
      final low = !battery.charging && battery.level < 15;
      return Semantics(
        container: true,
        label: desktopL10n().batteryLabel(battery.level, battery.description),
        excludeSemantics: true,
        child: FluffyTooltip(
          message: battery.description,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                Icon(
                  _batteryIcon(battery),
                  size: 19,
                  color: low ? context.palette.error : null,
                ),
                if (!iconOnly)
                  Text(
                    desktopL10n().batteryLevel(battery.level),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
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

/// Where a system tray built by [FluffyDesktop.systemTrayBuilder] sits:
/// down the side of the screen, or in the slim docked strip. A tray can
/// stack its controls or leave out labels to fit.
class DockTray extends InheritedWidget {
  const DockTray({
    super.key,
    required this.axis,
    required this.docked,
    required super.child,
  });

  /// The direction the dock runs: vertical down the side of the screen.
  final Axis axis;

  /// Whether the dock is the slim strip attached to its edge.
  final bool docked;

  /// The tray's place in the dock, or null outside one.
  static DockTray? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DockTray>();

  @override
  bool updateShouldNotify(DockTray oldWidget) =>
      axis != oldWidget.axis || docked != oldWidget.docked;
}
