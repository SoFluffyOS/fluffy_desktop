part of 'fluffy_desktop.dart';

class _Frame extends StatefulWidget {
  const _Frame({super.key, required this.window, required this.shell});
  final DesktopWindow window;
  final _DesktopState shell;

  @override
  State<_Frame> createState() => _FrameState();
}

class _FrameState extends State<_Frame> {
  _DesktopState get shell => widget.shell;
  DesktopController get controller => shell.controller;
  DesktopWindow get window => widget.window;
  double _fraction = .5;
  double _captionY = 0;

  void _beginDrag(DragStartDetails details) {
    shell._gestureStarted(this);
    final width = window.bounds.width;
    if (width <= 0) return;
    _fraction = details.localPosition.dx / width;
    _captionY = details.localPosition.dy;
  }

  void _drag(DragUpdateDetails details) => _dragAt(details.globalPosition);

  void _dragAt(Offset position) {
    final box = shell._workspace.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final local = box.globalToLocal(position);
    controller.dragTo(
      window.id,
      local,
      fraction: _fraction,
      captionY: _captionY,
    );
    if (!shell.widget.allowSnap ||
        !shell.preferences.edgeSnap ||
        !window.resizable) {
      return;
    }
    final target = Placement.target(local.dx, local.dy, controller.workArea);
    shell._drop.value = target == null
        ? null
        : (window: window.id, target: target);
  }

  void _finishDrag({bool cancel = false}) {
    if (!mounted) return;
    final drop = shell._drop.value;
    if (drop != null && drop.window == window.id) {
      shell._drop.value = null;
      if (!cancel && shell.widget.allowSnap && shell.preferences.edgeSnap) {
        controller.place(window.id, drop.target);
      }
    }
    // The dock decides whether it is covered once the window has landed.
    shell._gestureEnded(this);
  }

  @override
  void dispose() {
    _stopFollowing();
    shell._gestureEnded(this);
    super.dispose();
  }

  /// The pointer that is down in the window, where it went down.
  PointerDownEvent? _down;

  /// Where a pointer last went down in the window, in global coordinates.
  Offset? _lastDown;

  void _activate(PointerDownEvent event) {
    _down = event;
    _lastDown = event.position;
    if (!window.active) controller.activate(window.id);
    if (!window.focus.hasFocus) window.focus.requestFocus();
    shell._touchedContent = null;
  }

  void _lift(PointerEvent event) {
    if (_down?.pointer == event.pointer) _down = null;
  }

  /// Follows the pointer that is down, for content that moves or sizes its
  /// window from a title bar of its own.
  PointerRoute? _following;

  void _follow(
    void Function(PointerMoveEvent event) onMove,
    void Function({required bool cancel}) onEnd,
  ) {
    final down = _down;
    if (down == null || _following != null) return;
    shell._gestureStarted(this);
    void route(PointerEvent event) {
      if (event.pointer != down.pointer) return;
      switch (event) {
        case PointerMoveEvent():
          onMove(event);
        case PointerUpEvent() || PointerCancelEvent():
          _stopFollowing();
          onEnd(cancel: event is PointerCancelEvent);
      }
    }

    _following = route;
    GestureBinding.instance.pointerRouter.addGlobalRoute(route);
  }

  void _stopFollowing() {
    if (_following case final route?) {
      GestureBinding.instance.pointerRouter.removeGlobalRoute(route);
      _following = null;
    }
  }

  void _beginMove() {
    final down = _down;
    final width = window.bounds.width;
    if (down == null || width <= 0) return;
    _fraction = down.localPosition.dx / width;
    _captionY = down.localPosition.dy;
    _follow(
      (event) => _dragAt(event.position),
      ({required cancel}) => _finishDrag(cancel: cancel),
    );
  }

  void _beginResize(int horizontal, int vertical) {
    if (!window.canResize(horizontal, vertical)) return;
    _follow(
      (event) =>
          controller.resize(window.id, horizontal, vertical, event.delta),
      ({required cancel}) => _flushSize(),
    );
  }

  late final _actions = _FrameActions(this);

  /// The placement the surface was last told, so it hears of each change.
  (WindowSurface, Placement)? _told;

  void _tellPlacement(WindowSurface? surface) {
    if (surface?.onPlacement == null) return;
    final now = (surface!, window.placement);
    if (_told == now) return;
    _told = now;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && window.surface == surface && _told == now) {
        surface.onPlacement!(now.$2);
      }
    });
  }

  bool _finalResize = false;

  /// What the window adds to its content's size: the title bar and gaps.
  Size _around = Size.zero;

  /// The fixed content size the window was last fitted to, so it's fitted
  /// once per change and not against a keyboard that squeezes it.
  (WindowSurface, Size)? _fitted;

  void _fit(WindowSurface? surface, double caption, double inset) {
    final fixed = surface?.fixedSize.value;
    if (surface == null || fixed == null) return;
    final now = (surface, fixed);
    if (_fitted == now) return;
    _fitted = now;
    final size = Size(fixed.width + inset * 2, fixed.height + caption + inset);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && window.surface == surface) controller.fit(window.id, size);
    });
  }

  /// Opens the window at the size its content would rather have.
  void _openAt(WindowSurface? surface) {
    final size = surface?.openingSize.value;
    if (size == null || !controller.unsized(window.id)) return;
    final around = _around;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || window.surface != surface) return;
      controller.openAt(
        window.id,
        Size(size.width + around.width, size.height + around.height),
      );
    });
  }

  /// The smallest the window can be, as the controller was last told.
  (WindowSurface, Size)? _limited;

  void _limit(WindowSurface? surface, double caption, double inset) {
    if (surface == null) return;
    final least = surface.minimumSize.value;
    final size = least == Size.zero
        ? Size.zero
        : Size(least.width + inset * 2, least.height + caption + inset);
    if (_limited == (surface, size)) return;
    _limited = (surface, size);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && window.surface == surface) {
        controller.limit(window.id, size);
      }
    });
  }

  void _flushSize() {
    shell._gestureEnded(this);
    if (!mounted || window.surface?.onSize == null) return;
    // A pointer-up can arrive before the last move has been painted.
    // Mark that layout for immediate delivery, including when no move is due.
    setState(() => _finalResize = true);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: window,
    builder: (context, _) => switch (window.surface) {
      final surface? => ListenableBuilder(
        listenable: Listenable.merge([
          surface.frameless,
          surface.fixedSize,
          surface.openingSize,
          surface.minimumSize,
        ]),
        builder: (context, _) => _build(context, surface.frameless.value),
      ),
      null => _build(context, false),
    },
  );

  /// The strips above and beside the close button that click it, in the
  /// window's own coordinates, when the window fills the desktop's top-right
  /// corner: maximized or snapped there, never floating, where the corner
  /// resizes.
  List<Rect> _cornerClose(Bounds bounds, double caption, bool touch) {
    final area = controller.workArea;
    if (caption <= 0 ||
        window.placement == Placement.floating ||
        bounds.y > 0 ||
        bounds.right < area.width - .5) {
      return const [];
    }
    final button = touch ? 40.0 : 28.0;
    final gap = (caption - button) / 2;
    if (gap <= 0) return const [];
    return [
      Rect.fromLTWH(bounds.width - button - gap, 0, button + gap, gap),
      Rect.fromLTWH(bounds.width - gap, gap, gap, caption - gap),
    ];
  }

  Widget _build(BuildContext context, bool frameless) {
    final bounds = window.bounds;
    final palette = context.palette;
    final full = window.placement == Placement.maximized;
    final touch = context.fluffyDensity.isTouch;
    final surface = window.surface;
    // Content that draws its own title bar takes the whole window.
    final caption = frameless
        ? 0.0
        : math.min(touch ? 44.0 : DesktopStyle.captionHeight, bounds.height);
    surface?.actions = _actions;
    _tellPlacement(surface);
    final look = DesktopLook.of(context);
    // Content that lays out its own islands takes the whole body; other
    // content sits in one island, the gap in from the window's edges.
    final island = look.islands && !(surface?.islands ?? false) && !frameless;
    final inset = island ? look.spacing : 0.0;
    _around = Size(inset * 2, caption + inset);
    _limit(surface, caption, inset);
    _openAt(surface);
    _fit(surface, caption, inset);
    final ratio = MediaQuery.devicePixelRatioOf(context);
    if (surface?.onSize != null) {
      final flush = _finalResize;
      _finalResize = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Sized since, by the above: the next frame has the new size.
        if (mounted && window.surface == surface && window.bounds == bounds) {
          surface!.resize(
            Size(bounds.width - inset * 2, bounds.height - caption - inset),
            ratio,
            finalSize: flush,
          );
        }
      });
    }
    final corners = BorderRadius.circular(full ? 0 : look.radius);
    // Islands set a window apart by their gaps and its shadow; without
    // them, an outline draws its edge.
    final outline = look.islands
        ? null
        : window.active
        ? palette.primary.withValues(alpha: .42)
        : palette.hairline;
    return Positioned(
      left: bounds.x,
      top: bounds.y,
      width: bounds.width,
      height: bounds.height,
      child: Offstage(
        offstage: !window.shown,
        child: TickerMode(
          enabled: window.shown,
          child: FocusScope(
            node: window.focus,
            autofocus: window.active,
            canRequestFocus: window.shown,
            descendantsAreFocusable: window.shown,
            descendantsAreTraversable: window.active,
            child: Listener(
              onPointerDown: _activate,
              onPointerUp: _lift,
              onPointerCancel: _lift,
              child: RepaintBoundary(
                key: shell._shotKey(window.id),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _WindowBody(
                      corners: corners,
                      outline: outline,
                      active: window.active,
                      glass: look.glass,
                      child: Column(
                        children: [
                          if (!frameless)
                            SizedBox(
                              height: caption,
                              child: TextFieldTapRegion(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  dragStartBehavior: DragStartBehavior.down,
                                  onPanStart: _beginDrag,
                                  onPanUpdate: _drag,
                                  onPanEnd: (_) => _finishDrag(),
                                  onPanCancel: () => _finishDrag(cancel: true),
                                  onSecondaryTapUp: (details) => _windowMenu(
                                    context,
                                    shell,
                                    window,
                                    details.globalPosition,
                                  ),
                                  onLongPressStart: (details) => _windowMenu(
                                    context,
                                    shell,
                                    window,
                                    details.globalPosition,
                                  ),
                                  child: _Caption(
                                    shell: shell,
                                    window: window,
                                    touch: touch,
                                  ),
                                ),
                              ),
                            ),
                          Expanded(
                            child: _Body(
                              look: look,
                              island: island,
                              inset: inset,
                              child: Listener(
                                // Heard before the frame brings the window
                                // to the front.
                                onPointerDown: (_) =>
                                    shell._touchedContent = window.id,
                                child: RepaintBoundary(
                                  child: surface != null
                                      ? WindowSurfaceScope(
                                          surface: surface,
                                          child: surface.content,
                                        )
                                      : _Pending(
                                          window: window,
                                          onRetry: () =>
                                              controller.retry(window.id),
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Square resize targets include the transparent corners
                    // outside the rounded window's visual clip.
                    if (bounds.width >= 48 && bounds.height >= 48)
                      for (final x in [-1, 0, 1])
                        for (final y in [-1, 0, 1])
                          if (window.canResize(x, y))
                            _Handle(
                              x: x,
                              y: y,
                              touch: touch,
                              onResize: (delta) =>
                                  controller.resize(window.id, x, y, delta),
                              onStart: () => shell._gestureStarted(this),
                              onFinish: _flushSize,
                            ),
                    // A window that fills the desktop's top-right corner
                    // takes a click in the corner itself as its close
                    // button's, as Windows does: fling the pointer there.
                    for (final reach in _cornerClose(bounds, caption, touch))
                      Positioned.fromRect(
                        rect: reach,
                        child: GestureDetector(
                          excludeFromSemantics: true,
                          behavior: HitTestBehavior.opaque,
                          onTap: () => controller.requestClose(window.id),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What a frameless window's content does to its window.
class _FrameActions implements WindowActions {
  _FrameActions(this.frame);
  final _FrameState frame;

  @override
  void beginMove() => frame._beginMove();

  @override
  void beginResize(int horizontal, int vertical) =>
      frame._beginResize(horizontal, vertical);

  @override
  void activate() => frame.controller.activate(frame.window.id);

  @override
  void minimize() => frame.controller.minimize(frame.window.id);

  @override
  void maximize({bool maximized = true}) => maximized
      ? frame.controller.maximize(frame.window.id)
      : frame.controller.restore(frame.window.id);

  @override
  bool grow(Size content) =>
      frame.mounted &&
      frame.controller.grow(
        frame.window.id,
        Size(
          content.width + frame._around.width,
          content.height + frame._around.height,
        ),
      );

  @override
  void showMenu() {
    if (!frame.mounted) return;
    final bounds = frame.window.bounds;
    final position =
        frame._lastDown ??
        (frame.context.findRenderObject() as RenderBox?)?.localToGlobal(
          Offset(bounds.width / 2, bounds.height / 2),
        );
    if (position == null) return;
    _windowMenu(frame.context, frame.shell, frame.window, position);
  }
}

/// The window, clipped to its rounded outline over a shadow. Its title bar
/// and the gaps between islands show the window's own fill: glass when
/// [glass], else a solid shade.
class _WindowBody extends StatelessWidget {
  const _WindowBody({
    required this.corners,
    required this.outline,
    required this.active,
    required this.glass,
    required this.child,
  });
  final BorderRadius corners;
  final Color? outline;
  final bool active;
  final bool glass;
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: roundedDecoration(
      corners,
      shadows: [
        BoxShadow(
          color: FluffyColors.black.withValues(alpha: active ? .34 : .18),
          blurRadius: active ? 32 : 12,
          offset: Offset(0, active ? 12 : 4),
        ),
      ],
    ),
    child: DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: roundedDecoration(
        corners,
        side: switch (outline) {
          final color? => BorderSide(color: color),
          null => BorderSide.none,
        },
      ),
      child: ClipRSuperellipse(
        borderRadius: corners,
        // Assistive taps bypass the pointer listener that activates a window.
        // Switch through the dock before exposing another set of controls.
        child: ExcludeSemantics(
          excluding: !active,
          child: _fill(context, child),
        ),
      ),
    ),
  );

  Widget _fill(BuildContext context, Widget child) {
    final palette = context.palette;
    final shade = active ? palette.titleBar : palette.sidebar;
    if (!glass) return ColoredBox(color: shade, child: child);
    return LiquidGlass.withOwnLayer(
      settings: LiquidGlassSettings.ios27Regular(
        brightness: palette.isDark ? Brightness.dark : Brightness.light,
      ),
      shape: LiquidRoundedSuperellipse(borderRadius: corners.topLeft.x),
      // A tint of the shade keeps titles readable over a busy backdrop.
      child: ColoredBox(
        color: shade.withValues(alpha: shade.a * .55),
        child: child,
      ),
    );
  }
}

/// A window's body below its title bar: in an island where the desktop
/// uses them, unless the content lays out its own.
class _Body extends StatelessWidget {
  const _Body({
    required this.look,
    required this.island,
    required this.inset,
    required this.child,
  });
  final DesktopLook look;
  final bool island;
  final double inset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final surface = look.fill(context.palette.surface);
    // The content takes the whole body, or the whole island.
    final content = SizedBox.expand(child: child);
    if (island) {
      return Padding(
        padding: EdgeInsets.fromLTRB(inset, 0, inset, inset),
        child: DesktopIsland(color: surface, child: content),
      );
    }
    if (look.islands) return content;
    return ColoredBox(color: surface, child: content);
  }
}

class _Caption extends StatelessWidget {
  const _Caption({
    required this.window,
    required this.shell,
    required this.touch,
  });
  final DesktopWindow window;
  final _DesktopState shell;
  final bool touch;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final full = window.placement == Placement.maximized;
    final width = window.bounds.width;
    final buttonSize = touch ? 40.0 : 28.0;
    // The buttons sit as far from the window's right edge as from its top,
    // and their corners nest in the window's: its radius less that gap.
    final height = touch ? 44.0 : DesktopStyle.captionHeight;
    final gap = (height - buttonSize) / 2;
    final radius = full
        ? 8.0
        : (DesktopLook.of(context).radius - gap).clamp(6.0, buttonSize / 2);
    final compact = width < (touch ? 242 : 210);
    // Content of one size can't fill the screen, so it offers no maximize;
    // a maximized window can still be restored.
    final grows = full || window.resizable;
    final buttons = compact ? 2 : (grows ? 4 : 3);
    void expand() =>
        _windowAction(shell.controller, window, DesktopCommand.maximize);
    Widget control(
      String label,
      IconData glyph,
      VoidCallback action, {
      bool close = false,
    }) {
      return DesktopIconButton(
        label: label,
        icon: glyph,
        onPressed: action,
        size: buttonSize,
        iconSize: touch ? 18 : 16,
        radius: radius,
        color: palette.secondaryText,
        hoverColor: close ? palette.error.withValues(alpha: .25) : null,
      );
    }

    Widget hosted(CaptionButton button) => DesktopIconButton(
      label: button.label(),
      icon: button.icon,
      onPressed: button.onPressed,
      size: buttonSize,
      iconSize: touch ? 18 : 16,
      radius: radius,
      color: button.selected ? palette.onSurface : palette.secondaryText,
      background: button.selected ? palette.selected : null,
    );

    Widget name(String text) => Text(
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: window.active ? palette.onSurface : palette.secondaryText,
      ),
    );

    Widget buttonsOf(CaptionPlacement placement, {required bool trailing}) =>
        switch (window.surface) {
          final surface? when !compact => ValueListenableBuilder(
            valueListenable: surface.captionButtons,
            builder: (context, all, _) {
              final mine = [
                for (final button in all)
                  if (button.placement == placement) button,
              ];
              if (mine.isEmpty) return const SizedBox.shrink();
              return Padding(
                // The content's buttons stand apart from the window's own.
                padding: trailing
                    ? const EdgeInsets.only(right: 8)
                    : EdgeInsets.only(left: gap),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [for (final button in mine) hosted(button)],
                ),
              );
            },
          ),
          _ => const SizedBox.shrink(),
        };

    // The window fills behind the title bar. With islands, the gap below
    // it is the edge.
    return DecoratedBox(
      decoration: BoxDecoration(
        border: DesktopLook.of(context).islands
            ? null
            : Border(bottom: BorderSide(color: palette.hairline)),
      ),
      child: Row(
        children: [
          buttonsOf(CaptionPlacement.leading, trailing: false),
          if (width >= 174) ...[
            const SizedBox(width: 12),
            shell.icon(window.app.id, 18),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onDoubleTap: grows ? expand : null,
              child: Align(
                alignment: Alignment.centerLeft,
                child: switch (window.surface) {
                  final surface? when surface.titled => ValueListenableBuilder(
                    valueListenable: surface.title,
                    builder: (context, title, _) => name(
                      title.trim().isEmpty
                          ? window.app.title
                          : _windowName(window, title),
                    ),
                  ),
                  _ => name(window.app.title),
                },
              ),
            ),
          ),
          buttonsOf(CaptionPlacement.trailing, trailing: true),
          SizedBox(
            width: math.min(width, buttonSize * buttons + gap),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: EdgeInsets.only(right: gap),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Builder(
                      builder: (anchor) => control(
                        desktopL10n().windowMenu,
                        LucideIcons.ellipsis,
                        () {
                          final box = anchor.findRenderObject();
                          if (box is RenderBox) {
                            _windowMenu(
                              anchor,
                              shell,
                              window,
                              box.localToGlobal(Offset(0, box.size.height)),
                            );
                          }
                        },
                      ),
                    ),
                    if (!compact) ...[
                      control(
                        shellL10n().windowMinimize,
                        LucideIcons.minus,
                        () => shell.controller.minimize(window.id),
                      ),
                      if (grows)
                        control(
                          full
                              ? shellL10n().windowRestore
                              : desktopL10n().windowMaximize,
                          full ? LucideIcons.copy : LucideIcons.square,
                          expand,
                        ),
                    ],
                    control(
                      desktopL10n().windowClose,
                      LucideIcons.x,
                      () => shell.controller.requestClose(window.id),
                      close: true,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Handle extends StatelessWidget {
  const _Handle({
    required this.x,
    required this.y,
    required this.touch,
    required this.onStart,
    required this.onResize,
    required this.onFinish,
  });
  final int x, y;
  final bool touch;
  final VoidCallback onStart;
  final ValueChanged<Offset> onResize;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final corner = touch ? 20.0 : 14.0;
    final edge = touch ? 8.0 : 5.0;
    final cursor = switch ((x, y)) {
      (0, _) => SystemMouseCursors.resizeUpDown,
      (_, 0) => SystemMouseCursors.resizeLeftRight,
      _ when x == y => SystemMouseCursors.resizeUpLeftDownRight,
      _ => SystemMouseCursors.resizeUpRightDownLeft,
    };
    double? start(int axis) => switch (axis) {
      -1 => 0,
      0 => corner,
      _ => null,
    };
    return Positioned(
      left: start(x),
      right: start(-x),
      top: start(y),
      bottom: start(-y),
      width: x == 0
          ? null
          : y == 0
          ? edge
          : corner,
      height: y == 0
          ? null
          : x == 0
          ? edge
          : corner,
      child: MouseRegion(
        cursor: cursor,
        child: TextFieldTapRegion(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            dragStartBehavior: DragStartBehavior.down,
            onPanStart: (_) => onStart(),
            onPanUpdate: (details) => onResize(details.delta),
            onPanEnd: (_) => onFinish(),
            onPanCancel: onFinish,
          ),
        ),
      ),
    );
  }
}

class _Pending extends StatelessWidget {
  const _Pending({required this.window, required this.onRetry});
  final DesktopWindow window;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final error = window.failure;
    if (error == null) {
      return Center(
        child: Semantics(
          label: desktopL10n().windowOpening(window.app.title),
          child: const FluffySpinner(size: 24),
        ),
      );
    }
    final (label, icon) = switch (error) {
      ExplainedFailure(:final title) => (title, LucideIcons.circleAlert),
      ResourceUnavailable(access: Access.denied) => (
        desktopL10n().windowAccessDenied,
        LucideIcons.lock,
      ),
      ResourceUnavailable(access: Access.disconnected) => (
        desktopL10n().windowDisconnected,
        LucideIcons.unlink,
      ),
      _ => (desktopL10n().windowLaunchFailed, LucideIcons.circleAlert),
    };
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: context.palette.secondaryText),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center),
            if (error case ExplainedFailure(:final detail?)) ...[
              const SizedBox(height: 4),
              Text(
                detail,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: context.palette.secondaryText,
                ),
              ),
            ],
            const SizedBox(height: 10),
            Button(
              variant: ButtonVariant.ghost,
              onPressed: onRetry,
              icon: const Icon(LucideIcons.refreshCw, size: 16),
              label: desktopL10n().retry,
            ),
          ],
        ),
      ),
    );
  }
}
