part of 'file_browser.dart';

/// Titles for tabs, with the parent folder added where names repeat.
List<String> _tabTitles(List<_FileTab> tabs) {
  final titles = [for (final tab in tabs) tab.title];
  final counts = <String, int>{};
  for (final title in titles) {
    counts[title] = (counts[title] ?? 0) + 1;
  }
  return [
    for (var i = 0; i < tabs.length; i++)
      if ((counts[titles[i]] ?? 0) > 1 && tabs[i].trail.length > 1)
        desktopL10n().filesTabIn(
          titles[i],
          tabs[i].trail[tabs[i].trail.length - 2].name,
        )
      else if ((counts[titles[i]] ?? 0) > 1 && tabs[i].place.trash)
        desktopL10n().filesTabIn(titles[i], tabs[i].source.label)
      else
        titles[i],
  ];
}

/// The gap after each tab.
const _tabGap = 2.0;

/// Where the active tab is, for [_TabSurfacePainter] to draw it and the
/// folder below as one surface. The strip says when tabs move.
class _TabSurface extends ChangeNotifier {
  final viewportKey = GlobalKey(debugLabel: 'Tab strip');

  /// The active tab's chip, or the dragged copy while it is dragged.
  GlobalKey? activeKey;

  void moved() => notifyListeners();
}

/// How far the active tab's outer corners and the folder's top corners are
/// rounded, 0 to 1 on each side: fully at least [_TabSurfacePainter.reach]
/// from the folder's edge, and not at all against it, so a first tab sits
/// flush.
(double, double) _tabMorph(Rect? tab, double width) {
  if (tab == null) {
    return (1, 1);
  }
  const reach = _TabSurfacePainter.reach;
  return (
    (tab.left / reach).clamp(0.0, 1.0),
    ((width - tab.right) / reach).clamp(0.0, 1.0),
  );
}

/// Paints the strip's background, then the folder and the active tab as one
/// surface: the tab's top corners round like the rest of the window, and
/// concave fillets join its sides to the folder's top edge. Near the
/// folder's edge, the fillet and the folder's corner shrink together.
class _TabSurfacePainter extends CustomPainter {
  _TabSurfacePainter({
    required this.surface,
    required this.host,
    required this.background,
    required this.fill,
  }) : super(repaint: surface);

  static const canvasRadius = 10.0;
  static const tabRadius = 10.0;
  static const fillet = 8.0;
  static const reach = 20.0;

  final _TabSurface surface;
  final GlobalKey host;
  final Color background;
  final Color fill;

  static Rect? _rectOf(GlobalKey? key, RenderBox host) {
    final box = key?.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) {
      return null;
    }
    return MatrixUtils.transformRect(
      box.getTransformTo(host),
      Offset.zero & box.size,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final hostBox = host.currentContext?.findRenderObject();
    if (hostBox is! RenderBox || !hostBox.attached) {
      return;
    }
    final viewport = _rectOf(surface.viewportKey, hostBox);
    if (viewport == null) {
      return;
    }
    final bottom = viewport.bottom;
    Rect? tab;
    final chip = _rectOf(surface.activeKey, hostBox);
    if (chip != null) {
      final shown = Rect.fromLTRB(
        math.max(chip.left, viewport.left),
        chip.top,
        math.min(chip.right - _tabGap, viewport.right),
        bottom,
      );
      if (shown.width > 1) {
        tab = shown;
      }
    }
    final (left, right) = _tabMorph(tab, size.width);
    canvas.drawRect(
      Rect.fromLTRB(0, 0, size.width, bottom + canvasRadius),
      Paint()..color = background,
    );
    final paint = Paint()..color = fill;
    canvas.drawRSuperellipse(
      RSuperellipse.fromLTRBAndCorners(
        0,
        bottom,
        size.width,
        size.height,
        topLeft: Radius.circular(canvasRadius * left),
        topRight: Radius.circular(canvasRadius * right),
      ),
      paint,
    );
    if (tab == null) {
      return;
    }
    canvas
      ..save()
      ..clipRect(Rect.fromLTRB(viewport.left, 0, viewport.right, bottom + 1))
      // Reaches a point into the folder, so no seam shows where they meet.
      ..drawRSuperellipse(
        RSuperellipse.fromLTRBAndCorners(
          tab.left,
          tab.top,
          tab.right,
          bottom + 1,
          topLeft: const Radius.circular(tabRadius),
          topRight: const Radius.circular(tabRadius),
        ),
        paint,
      );
    final l = fillet * left;
    if (l > .5) {
      canvas.drawPath(
        Path()
          ..moveTo(tab.left - l, bottom)
          ..arcToPoint(
            Offset(tab.left, bottom - l),
            radius: Radius.circular(l),
            clockwise: false,
          )
          ..lineTo(tab.left + 1, bottom - l)
          ..lineTo(tab.left + 1, bottom + 1)
          ..lineTo(tab.left - l, bottom + 1)
          ..close(),
        paint,
      );
    }
    final r = fillet * right;
    if (r > .5) {
      canvas.drawPath(
        Path()
          ..moveTo(tab.right + r, bottom)
          ..arcToPoint(
            Offset(tab.right, bottom - r),
            radius: Radius.circular(r),
          )
          ..lineTo(tab.right - 1, bottom - r)
          ..lineTo(tab.right - 1, bottom + 1)
          ..lineTo(tab.right + r, bottom + 1)
          ..close(),
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_TabSurfacePainter old) =>
      old.background != background || old.fill != fill;
}

class _TabStrip extends StatefulWidget {
  const _TabStrip({required this.state});

  final _DesktopFileBrowserState state;

  @override
  State<_TabStrip> createState() => _TabStripState();
}

class _TabStripState extends State<_TabStrip> with TickerProviderStateMixin {
  final _scroll = ScrollController();
  final _keys = <_FileTab, GlobalKey>{};
  final _ghostKey = GlobalKey(debugLabel: 'Dragged tab');
  _FileTab? _shown;

  // While tabs move, the surface behind them follows every frame.
  late final _ticker = createTicker((_) => widget.state._surface.moved());
  Timer? _stopTicker;

  // A tab dragged along the strip: where each tab was when the drag began,
  // in the strip's scrolled coordinates.
  int? _from;
  int _to = 0;
  double _dx = 0;
  List<double> _lefts = const [];
  List<double> _widths = const [];
  late final _settle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 160),
  );

  /// Restarts the slides, so tabs land in their new places without moving.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(widget.state._surface.moved);
  }

  @override
  void dispose() {
    _stopTicker?.cancel();
    _ticker.dispose();
    _settle.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _reveal(_FileTab tab) {
    if (_shown == tab) {
      return;
    }
    _shown = tab;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _keys[tab]?.currentContext;
      if (context == null || !mounted) {
        return;
      }
      unawaited(
        Scrollable.ensureVisible(
          context,
          alignment: .5,
          duration: const Duration(milliseconds: 200),
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        ),
      );
    });
  }

  void _animate() {
    _stopTicker?.cancel();
    if (!_ticker.isActive) {
      unawaited(_ticker.start());
    }
  }

  void _stopSoon() {
    _stopTicker?.cancel();
    // Outlasts the other tabs' slides.
    _stopTicker = Timer(const Duration(milliseconds: 300), () {
      if (_ticker.isActive) {
        _ticker.stop();
      }
      widget.state._surface.moved();
    });
  }

  void _startDrag(int index) {
    final viewport = widget.state._surface.viewportKey.currentContext
        ?.findRenderObject();
    if (viewport is! RenderBox || _settle.isAnimating) {
      return;
    }
    final lefts = <double>[];
    final widths = <double>[];
    for (final tab in widget.state._tabs) {
      final box = _keys[tab]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) {
        return;
      }
      lefts.add(
        box.localToGlobal(Offset.zero, ancestor: viewport).dx + _scroll.offset,
      );
      widths.add(box.size.width);
    }
    _animate();
    setState(() {
      _from = index;
      _to = index;
      _dx = 0;
      _lefts = lefts;
      _widths = widths;
    });
  }

  void _dragTo(double dx) {
    final from = _from;
    if (from == null || _settle.isAnimating) {
      return;
    }
    final last = _lefts.length - 1;
    final clamped = dx.clamp(
      -_lefts[from],
      _lefts[last] + _widths[last] - _lefts[from] - _widths[from],
    );
    final center = _lefts[from] + _widths[from] / 2 + clamped;
    var to = from;
    for (var j = from + 1; j <= last; j++) {
      if (center > _lefts[j] + _widths[j] / 2) {
        to = j;
      }
    }
    for (var j = from - 1; j >= 0; j--) {
      if (center < _lefts[j] + _widths[j] / 2) {
        to = j;
      }
    }
    setState(() {
      _dx = clamped;
      _to = to;
    });
  }

  /// Slides the dragged tab into its place, then moves it there.
  void _endDrag() {
    final from = _from;
    if (from == null || _settle.isAnimating) {
      return;
    }
    final to = _to;
    final target = switch (to.compareTo(from)) {
      > 0 => _lefts[to] + _widths[to] - _widths[from] - _lefts[from],
      < 0 => _lefts[to] - _lefts[from],
      _ => 0.0,
    };
    final start = _dx;
    void step() => setState(
      () => _dx =
          start +
          (target - start) * Curves.easeOutCubic.transform(_settle.value),
    );
    _settle
      ..reset()
      ..addListener(step);
    unawaited(
      _settle.forward().whenComplete(() {
        _settle.removeListener(step);
        if (!mounted) {
          return;
        }
        setState(() {
          _from = null;
          _generation++;
        });
        widget.state._moveTab(from, to);
        _stopSoon();
      }),
    );
  }

  /// How far tab [index] slides aside for the dragged one.
  double _shift(int index) {
    final from = _from;
    if (from == null) {
      return 0;
    }
    if (index > from && index <= _to) {
      return -_widths[from];
    }
    if (index < from && index >= _to) {
      return _widths[from];
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final tabs = state._tabs;
    final palette = context.palette;
    final titles = _tabTitles(tabs);
    _keys.removeWhere((tab, _) => !tabs.contains(tab));
    _reveal(tabs[state._active]);
    final from = _from;
    final active = tabs[state._active];
    state._surface.activeKey = from != null && tabs[from] == active
        ? _ghostKey
        : _keys.putIfAbsent(active, GlobalKey.new);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      state._surface.moved();
    });
    return Container(
      height: _grown(context, 40),
      padding: const EdgeInsets.fromLTRB(0, 5, 6, 0),
      child: LayoutBuilder(
        builder: (context, box) {
          final narrow = box.maxWidth < 400;
          Widget chip(int index, {bool ghost = false}) => _TabChip(
            key: ghost
                ? _ghostKey
                : _keys.putIfAbsent(tabs[index], GlobalKey.new),
            state: state,
            tab: tabs[index],
            index: index,
            title: titles[index],
            active: index == state._active,
            closable: !narrow || index == state._active,
            ghost: ghost,
            hidden: !ghost && index == from,
            dragging: from != null,
            onDragStart: () => _startDrag(index),
            onDrag: _dragTo,
            onDragEnd: _endDrag,
          );
          final list = ListView.builder(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            itemBuilder: (context, index) => TweenAnimationBuilder<double>(
              key: ValueKey(_generation),
              tween: Tween(end: _shift(index)),
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              builder: (context, shift, child) =>
                  Transform.translate(offset: Offset(shift, 0), child: child),
              child: chip(index),
            ),
          );
          return Row(
            children: [
              Expanded(
                child: Listener(
                  onPointerSignal: (event) {
                    // A vertical wheel scrolls the strip sideways.
                    if (event is PointerScrollEvent && _scroll.hasClients) {
                      final position = _scroll.position;
                      _scroll.jumpTo(
                        (position.pixels +
                                event.scrollDelta.dy +
                                event.scrollDelta.dx)
                            .clamp(0, position.maxScrollExtent),
                      );
                    }
                  },
                  child: Stack(
                    key: state._surface.viewportKey,
                    clipBehavior: Clip.hardEdge,
                    children: [
                      // Cut clean at the edges: no fade over a tab.
                      Positioned.fill(child: list),
                      if (from != null)
                        Positioned(
                          left: _lefts[from] - _scroll.offset + _dx,
                          top: 0,
                          bottom: 0,
                          width: _widths[from],
                          child: IgnorePointer(child: chip(from, ghost: true)),
                        ),
                    ],
                  ),
                ),
              ),
              DesktopIconButton(
                label: state._withShortcut(
                  context.desktopL10n.filesNewTab,
                  FileShortcuts.newTab,
                ),
                icon: LucideIcons.plus,
                color: palette.secondaryText,
                size: 30,
                onPressed: () => state._open(state.tab!.place),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TabChip extends StatefulWidget {
  const _TabChip({
    super.key,
    required this.state,
    required this.tab,
    required this.index,
    required this.title,
    required this.active,
    required this.closable,
    required this.onDragStart,
    required this.onDrag,
    required this.onDragEnd,
    this.ghost = false,
    this.hidden = false,
    this.dragging = false,
  });

  final _DesktopFileBrowserState state;
  final _FileTab tab;
  final int index;
  final String title;
  final bool active;
  final bool closable;

  /// The copy that follows the pointer while this tab is dragged.
  final bool ghost;

  /// The tab's own place while its copy is dragged.
  final bool hidden;

  /// A tab is being dragged: others show no hover.
  final bool dragging;

  final VoidCallback onDragStart;

  /// How far the pointer has moved since the drag began.
  final ValueChanged<double> onDrag;
  final VoidCallback onDragEnd;

  @override
  State<_TabChip> createState() => _TabChipState();
}

class _TabChipState extends State<_TabChip> {
  /// How far a mouse moves before a press becomes a drag.
  static const _slop = 6.0;

  bool _hover = false;
  bool _target = false;
  Timer? _switch;
  double? _downX;
  bool _dragging = false;

  @override
  void dispose() {
    _switch?.cancel();
    super.dispose();
  }

  void _menu(Offset position) {
    final state = widget.state;
    final tab = widget.tab;
    final tabs = state._tabs;
    final current = tab.current;
    final path = current == null ? null : tab.source.pathOf(current.id);
    final l10n = desktopL10n();
    unawaited(
      state.showMenu(position, [
        _Action(
          _Do.tab,
          l10n.filesCloseTab,
          LucideIcons.x,
          () => state._close(tab),
          shortcut: state._shortcut(FileShortcuts.closeTab),
        ),
        _Action(
          _Do.tab,
          l10n.filesCloseOtherTabs,
          LucideIcons.x,
          tabs.length > 1 ? () => state._closeOthers(tab) : null,
        ),
        _Action(
          _Do.tab,
          l10n.filesCloseTabsRight,
          LucideIcons.x,
          widget.index < tabs.length - 1 ? () => state._closeRight(tab) : null,
        ),
        _Action(
          _Do.tab,
          l10n.filesCloseAllTabs,
          LucideIcons.x,
          state._closeAll,
        ),
        _Action(
          _Do.tab,
          l10n.filesReopenTab,
          LucideIcons.undo2,
          state._closed.isEmpty ? null : state._reopen,
          shortcut: state._shortcut(FileShortcuts.reopenTab),
          group: true,
        ),
        if (current != null && tab.trail.length > 1)
          _Action(
            _Do.pin,
            state.workspace.isPinned(tab.source.id, current.id)
                ? l10n.filesUnpinFromSidebar
                : l10n.filesPinToSidebar,
            LucideIcons.pin,
            () => state._togglePin(current),
            group: true,
          ),
        if (path != null)
          _Action(
            _Do.copyPath,
            l10n.filesCopyPath,
            LucideIcons.link,
            () => state._copyPath(current!),
          ),
      ], l10n.filesTab),
    );
  }

  void _onDown(PointerDownEvent event) {
    _dragging = false;
    _downX = null;
    if (event.buttons == kMiddleMouseButton) {
      widget.state._close(widget.tab);
      return;
    }
    if (event.kind == PointerDeviceKind.mouse &&
        event.buttons == kPrimaryMouseButton &&
        widget.state._tabs.length > 1) {
      _downX = event.position.dx;
    }
  }

  void _onMove(PointerMoveEvent event) {
    final downX = _downX;
    if (downX == null) {
      return;
    }
    final dx = event.position.dx - downX;
    if (!_dragging && dx.abs() > _slop) {
      _dragging = true;
      widget.onDragStart();
    }
    if (_dragging) {
      widget.onDrag(dx);
    }
  }

  void _onUp() {
    _downX = null;
    if (_dragging) {
      widget.onDragEnd();
    }
  }

  void _select() {
    // A press that became a drag does not also select.
    if (_dragging) {
      return;
    }
    widget.state._select(widget.index);
  }

  Widget _face(DesktopPalette palette) {
    final active = widget.active;
    final pill =
        !active && (widget.ghost || _target || (_hover && !widget.dragging));
    return Padding(
      padding: const EdgeInsets.only(right: _tabGap),
      child: DecoratedBox(
        // The dragged active tab covers the tabs it passes over; its fillets
        // and the folder still come from the surface behind.
        decoration: ShapeDecoration(
          color: widget.ghost && active
              ? palette.surface
              : palette.surface.withValues(alpha: 0),
          shape: const RoundedSuperellipseBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(_TabSurfacePainter.tabRadius),
            ),
          ),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          constraints: const BoxConstraints(maxWidth: 200, minWidth: 64),
          // An inactive tab's hover pill sits inside the strip, clear of the
          // folder below; the active tab is the surface behind.
          margin: const EdgeInsets.fromLTRB(0, 2, 0, 5),
          padding: EdgeInsets.only(left: 10, right: widget.closable ? 2 : 10),
          decoration: ShapeDecoration(
            color: pill ? palette.well : palette.well.withValues(alpha: 0),
            shape: const RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.tab.place.trash
                    ? LucideIcons.trash2
                    : LucideIcons.folder,
                size: 14,
                color: active ? palette.onSurface : palette.secondaryText,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: active ? palette.onSurface : palette.secondaryText,
                  ),
                ),
              ),
              if (widget.closable)
                _TabClose(onClose: () => widget.state._close(widget.tab)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final state = widget.state;
    final tab = widget.tab;
    if (widget.ghost) {
      return ExcludeSemantics(child: _face(palette));
    }
    final path = tab.current == null
        ? null
        : tab.source.pathOf(tab.current!.id);
    final pointer = context.fluffyDensity == FluffyDensity.pointer;

    final chip = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Listener(
        onPointerDown: _onDown,
        onPointerMove: _onMove,
        onPointerUp: (_) => _onUp(),
        onPointerCancel: (_) => _onUp(),
        child: GestureDetector(
          onSecondaryTapUp: (details) => _menu(details.globalPosition),
          onLongPressStart: pointer
              ? null
              : (details) => _menu(details.globalPosition),
          child: Semantics(
            selected: widget.active,
            button: true,
            label: context.desktopL10n.filesTabPosition(
              widget.title,
              widget.index + 1,
              state._tabs.length,
            ),
            excludeSemantics: true,
            onTap: () => state._select(widget.index),
            child: FluffyTooltip(
              message: path ?? widget.title,
              child: GestureDetector(onTap: _select, child: _face(palette)),
            ),
          ),
        ),
      ),
    );

    // Files held over a tab switch to it, then drop into its folder.
    final target = DragTarget<_DraggedFiles>(
      onWillAcceptWithDetails: (details) {
        if (tab.place.trash) {
          return false;
        }
        _switch?.cancel();
        _switch = Timer(const Duration(milliseconds: 600), () {
          if (mounted) {
            state._select(state._tabs.indexOf(tab));
          }
        });
        setState(() => _target = true);
        return true;
      },
      onLeave: (_) {
        _switch?.cancel();
        setState(() => _target = false);
      },
      onAcceptWithDetails: (details) {
        _switch?.cancel();
        setState(() => _target = false);
        state._drop(
          details.data.items,
          tab.source,
          tab.place.folder,
          tab.title,
          copy: details.data.copy,
        );
      },
      builder: (context, _, _) => chip,
    );
    return widget.hidden ? Opacity(opacity: 0, child: target) : target;
  }
}

/// A tab's close button: a small cross in a 24 point target, half strength
/// until the pointer is on it. Its hover fill nests 2 points inside the
/// tab's 8 point hover pill.
class _TabClose extends StatelessWidget {
  const _TabClose({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Tappable(
      onTap: onClose,
      semanticLabel: context.desktopL10n.filesCloseTab,
      semanticButton: true,
      enableHover: true,
      enableAnimation: false,
      enableFocusBorder: false,
      builder: (context, state) {
        final hover =
            state == TappableState.hover || state == TappableState.pressed;
        return Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: hover ? palette.well : palette.well.withValues(alpha: 0),
            shape: const RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
          ),
          child: Icon(
            LucideIcons.x,
            size: 12,
            color: hover
                ? palette.onSurface
                : palette.onSurface.withValues(alpha: .5),
          ),
        );
      },
    );
  }
}

/// On a phone: the sidebar button, the folder title and a tab button that
/// shows the count and lists the tabs.
class _CompactBar extends StatelessWidget {
  const _CompactBar({required this.state, required this.tab});

  final _DesktopFileBrowserState state;
  final _FileTab tab;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tabs = state._tabs;
    final titles = _tabTitles(tabs);
    return Container(
      height: _grown(context, 48),
      color: palette.titleBar.withValues(alpha: .5),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          DesktopIconButton(
            label: context.desktopL10n.filesPlaces,
            icon: LucideIcons.panelLeft,
            color: palette.onSurface,
            onPressed: () => state.update(() => state._drawer = true),
          ),
          Expanded(
            child: Text(
              titles[state._active],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          DesktopButton(
            tooltip: context.desktopL10n.filesTabs,
            semanticLabel: context.desktopL10n.filesTabCount(tabs.length),
            padding: const EdgeInsets.all(8),
            onPressed: () {
              final box = context.findRenderObject()! as RenderBox;
              unawaited(
                showDesktopMenu(
                  context,
                  position: box.localToGlobal(
                    Offset(box.size.width - 200, box.size.height),
                  ),
                  label: context.desktopL10n.filesTabs,
                  entries: [
                    for (var i = 0; i < tabs.length; i++)
                      MenuEntry(
                        label: titles[i],
                        icon: i == state._active
                            ? LucideIcons.check
                            : LucideIcons.folder,
                        onSelected: () => state._select(i),
                      ),
                    MenuEntry(
                      label: context.desktopL10n.filesNewTab,
                      icon: LucideIcons.plus,
                      startsGroup: true,
                      onSelected: () => state._open(tab.place),
                    ),
                    MenuEntry(
                      label: context.desktopL10n.filesCloseThisTab,
                      icon: LucideIcons.x,
                      onSelected: () => state._close(tab),
                    ),
                    if (state._closed.isNotEmpty)
                      MenuEntry(
                        label: context.desktopL10n.filesReopenTab,
                        icon: LucideIcons.undo2,
                        onSelected: state._reopen,
                      ),
                  ],
                ),
              );
            },
            child: Container(
              constraints: const BoxConstraints(minWidth: 26),
              height: 26,
              alignment: Alignment.center,
              decoration: roundedDecoration(
                BorderRadius.circular(7),
                side: BorderSide(color: palette.onSurface, width: 1.6),
              ),
              child: Text(
                '${tabs.length}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
