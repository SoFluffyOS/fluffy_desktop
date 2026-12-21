part of '../fluffy_desktop.dart';

/// An icon being dragged to another cell.
typedef _DraggedIcon = ({AppId app});

/// The apps put on the wallpaper, in a grid from the top left, under the
/// windows. Double-click one to open it, or click once with single-click
/// opening or a finger; drag it to another cell; right-click it for more.
class _DesktopIcons extends StatelessWidget {
  const _DesktopIcons({required this.shell});
  final _DesktopState shell;

  /// Room kept clear around the grid.
  static const margin = 12.0;

  /// How many rows of icons of [size] fit in [height].
  static int rowsIn(double height, DesktopIconSize size) =>
      math.max(1, ((height - margin * 2) / size.cell.height).floor());

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // A widget being moved or resized pushes the icons along, live.
    listenable: Listenable.merge([shell.preferences, shell._widgetDrag]),
    builder: (context, _) {
      final prefs = shell.preferences;
      final apps = {
        for (final app in shell.controller.provider.applications) app.id: app,
      };
      final icons = [
        for (final icon in prefs.desktopIcons)
          if (apps[icon.app] case final app?) (icon: icon, app: app),
      ];
      if (!prefs.showDesktopIcons || icons.isEmpty) {
        return const SizedBox.shrink();
      }
      final size = prefs.desktopIconSize;
      return LayoutBuilder(
        builder: (context, box) {
          // The grid shared with the widgets, its cells stretched to reach
          // both edges. Cells a widget takes are kept clear: an icon whose
          // cell is there, or off this screen, takes the next free one.
          final grid = _HomeGrid(
            shell,
            box.biggest,
            first: shell._widgetDrag.value,
          );
          final cell = grid.cell;
          final rows = grid.rows;
          final columns = grid.columns;
          final taken = <(int, int)>{
            for (var column = 0; column < columns; column++)
              for (var row = 0; row < rows; row++)
                if (grid.taken(column, row)) (column, row),
          };
          final placed = <({DesktopIcon icon, Application app, int at})>[];
          final late = <({DesktopIcon icon, Application app})>[];
          for (final entry in icons) {
            final icon = entry.icon;
            final fits = icon.column < columns && icon.row < rows;
            if (fits && taken.add((icon.column, icon.row))) {
              placed.add((
                icon: icon,
                app: entry.app,
                at: icon.column * rows + icon.row,
              ));
              continue;
            }
            late.add(entry);
          }
          var free = 0;
          for (final entry in late) {
            while (taken.contains((free ~/ rows, free % rows))) {
              free++;
            }
            taken.add((free ~/ rows, free % rows));
            placed.add((icon: entry.icon, app: entry.app, at: free));
          }
          return DragTarget<_DraggedIcon>(
            onAcceptWithDetails: (details) {
              final box = context.findRenderObject();
              if (box is! RenderBox) return;
              final local = box.globalToLocal(
                details.offset + Offset(cell.width / 2, cell.height / 2),
              );
              prefs.moveDesktopIcon(
                details.data.app,
                column: ((local.dx - margin) / cell.width).floor().clamp(
                  0,
                  columns - 1,
                ),
                row: ((local.dy - margin) / cell.height).floor().clamp(
                  0,
                  rows - 1,
                ),
              );
            },
            builder: (context, _, _) => Stack(
              children: [
                for (final entry in placed)
                  AnimatedPositioned(
                    key: ValueKey(entry.app.id),
                    duration: prefs.reduceMotion
                        ? Duration.zero
                        : _DesktopWidgets.making,
                    curve: Curves.easeOutCubic,
                    // Its own size, in the middle of its stretched cell.
                    left:
                        margin +
                        (entry.at ~/ rows) * cell.width +
                        (cell.width - size.cell.width) / 2,
                    top:
                        margin +
                        (entry.at % rows) * cell.height +
                        (cell.height - size.cell.height) / 2,
                    width: size.cell.width,
                    height: size.cell.height,
                    child: _DesktopIcon(
                      shell: shell,
                      app: entry.app,
                      size: size,
                      // After a refresh the icons come back one after
                      // another, down the columns.
                      order: entry.at,
                    ),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _DesktopIcon extends StatefulWidget {
  const _DesktopIcon({
    required this.shell,
    required this.app,
    required this.size,
    required this.order,
  });
  final _DesktopState shell;
  final Application app;
  final DesktopIconSize size;
  final int order;

  @override
  State<_DesktopIcon> createState() => _DesktopIconState();
}

class _DesktopIconState extends State<_DesktopIcon> {
  final _focus = FocusNode();
  bool _hover = false;

  /// How far a refresh dims and shrinks an icon, for a moment: a soft
  /// pulse, never a blink.
  static const refreshOpacity = .45, refreshScale = .92;

  /// Whether a refresh has taken the icon away for a moment.
  bool _away = false;
  Timer? _back;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
    widget.shell._refreshes.addListener(_refreshed);
  }

  @override
  void dispose() {
    widget.shell._refreshes.removeListener(_refreshed);
    _back?.cancel();
    _focus.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  void _refreshed() {
    _back?.cancel();
    setState(() => _away = true);
    _back = Timer(
      Duration(milliseconds: 90 + math.min(widget.order, 12) * 30),
      () {
        if (mounted) setState(() => _away = false);
      },
    );
  }

  void _changed() => setState(() {});

  void _open() => widget.shell.launch(widget.app.id);

  void _menu(Offset point) {
    _focus.requestFocus();
    _desktopIconMenu(context, widget.shell, widget.app, point);
  }

  /// Whether one click opens it: with single-click opening, or a finger.
  bool get _opensOnTap =>
      widget.shell.preferences.singleClick || context.fluffyDensity.isTouch;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final app = widget.app;
    final selected = _focus.hasFocus;
    final icon = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.shell.icon(app.id, widget.size.icon),
        const SizedBox(height: 6),
        Text(
          app.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: FluffyColors.white,
            // Readable on any wallpaper.
            shadows: [
              Shadow(color: Color(0xcc000000), blurRadius: 4),
              Shadow(color: Color(0x66000000), blurRadius: 1),
            ],
          ),
        ),
      ],
    );
    final tile = Container(
      padding: const EdgeInsets.all(6),
      decoration: roundedDecoration(
        BorderRadius.circular(12),
        color: switch ((selected, _hover)) {
          (true, _) => palette.primary.withValues(alpha: .28),
          (false, true) => FluffyColors.white.withValues(alpha: .14),
          (false, false) => null,
        },
      ),
      foregroundDecoration: selected
          ? roundedDecoration(
              BorderRadius.circular(12),
              side: BorderSide(color: palette.primary.withValues(alpha: .8)),
            )
          : null,
      child: Center(child: icon),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: app.title,
      onTap: _open,
      child: ExcludeSemantics(
        child: CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.enter): _open,
            const SingleActivator(LogicalKeyboardKey.space): _open,
            const SingleActivator(LogicalKeyboardKey.delete): () =>
                widget.shell.preferences.removeDesktopIcon(app.id),
          },
          child: Focus(
            focusNode: _focus,
            child: MouseRegion(
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  _focus.requestFocus();
                  if (_opensOnTap) _open();
                },
                onDoubleTap: _opensOnTap ? null : _open,
                onSecondaryTapUp: (details) => _menu(details.globalPosition),
                onLongPressStart: (details) => _menu(details.globalPosition),
                child: Draggable<_DraggedIcon>(
                  data: (app: app.id),
                  feedback: Opacity(
                    opacity: .85,
                    child: SizedBox.fromSize(
                      size: widget.size.cell,
                      child: Center(child: icon),
                    ),
                  ),
                  childWhenDragging: Opacity(opacity: .35, child: tile),
                  child: AnimatedScale(
                    // Back from a refresh, it pops up from a little smaller.
                    scale: _away ? refreshScale : 1,
                    curve: Curves.easeOutBack,
                    duration: _away || widget.shell.preferences.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 260),
                    child: AnimatedOpacity(
                      opacity: _away ? refreshOpacity : 1,
                      duration: _away || widget.shell.preferences.reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 180),
                      child: tile,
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

/// A faint ring of light that spreads across the wallpaper from where a
/// refresh started, [from] a point on the screen, or the middle. With
/// [still] on, as with Reduce motion, it shows nothing.
class _RefreshRipple extends StatefulWidget {
  const _RefreshRipple({
    required this.refreshes,
    required this.from,
    required this.still,
  });
  final ValueNotifier<int> refreshes;
  final Offset? Function() from;
  final bool still;

  @override
  State<_RefreshRipple> createState() => _RefreshRippleState();
}

class _RefreshRippleState extends State<_RefreshRipple>
    with SingleTickerProviderStateMixin {
  late final _spread = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    value: 1,
  );
  Offset? _centre;

  @override
  void initState() {
    super.initState();
    widget.refreshes.addListener(_ripple);
  }

  @override
  void didUpdateWidget(_RefreshRipple old) {
    super.didUpdateWidget(old);
    if (old.refreshes != widget.refreshes) {
      old.refreshes.removeListener(_ripple);
      widget.refreshes.addListener(_ripple);
    }
  }

  @override
  void dispose() {
    widget.refreshes.removeListener(_ripple);
    _spread.dispose();
    super.dispose();
  }

  void _ripple() {
    if (widget.still) return;
    final box = context.findRenderObject();
    _centre = switch ((box, widget.from())) {
      (final RenderBox box, final Offset at?) => box.globalToLocal(at),
      _ => null,
    };
    unawaited(_spread.forward(from: 0));
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: _spread,
      builder: (context, _) {
        if (_spread.isCompleted) return const SizedBox.expand();
        return CustomPaint(
          size: Size.infinite,
          painter: _RipplePainter(
            progress: Curves.easeOutCubic.transform(_spread.value),
            centre: _centre,
          ),
        );
      },
    ),
  );
}

class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.progress, required this.centre});
  final double progress;
  final Offset? centre;

  /// How wide the ring of light is, and how bright at its start.
  static const band = 90.0, strength = .1;

  @override
  void paint(Canvas canvas, Size size) {
    final from = centre ?? size.center(Offset.zero);
    final reach = [
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((corner) => (corner - from).distance).reduce(math.max);
    final radius = reach * progress + band;
    final edge = (1 - band / radius).clamp(0.0, 1.0);
    final light = FluffyColors.white.withValues(
      alpha: strength * (1 - progress),
    );
    canvas.drawCircle(
      from,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            light.withValues(alpha: 0),
            light,
            light.withValues(alpha: 0),
          ],
          stops: [edge, (edge + 1) / 2, 1],
        ).createShader(Rect.fromCircle(center: from, radius: radius)),
    );
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.progress != progress || old.centre != centre;
}
