part of '../fluffy_desktop.dart';

/// A widget where it sits on the icons' grid.
typedef _Placed = ({
  DesktopWidgetKind kind,
  int column,
  int row,
  int columns,
  int rows,
});

/// The wallpaper's grid, shared by its icons and widgets: the cells, and
/// which ones each widget takes. A widget never moved takes the first free
/// cells from the top right; one that no longer fits, such as on a smaller
/// screen, takes the first free ones too.
class _HomeGrid {
  _HomeGrid(_DesktopState shell, Size room)
    : cell = shell.preferences.desktopIconSize.cell,
      columns = math.max(
        1,
        ((room.width - _DesktopIcons.margin * 2) /
                shell.preferences.desktopIconSize.cell.width)
            .floor(),
      ),
      rows = _DesktopIcons.rowsIn(
        room.height,
        shell.preferences.desktopIconSize,
      ) {
    final kinds = _DesktopWidgets.available(shell);
    final waiting = <DesktopWidget>[];
    for (final widget in shell.preferences.desktopWidgets) {
      if (!kinds.contains(widget.kind)) continue;
      final span = _clampSpan(widget.columns, widget.rows);
      final cell = widget.cell;
      if (cell != null &&
          _fits(cell.column, cell.row, span.columns, span.rows, except: null)) {
        _take(widget.kind, cell.column, cell.row, span.columns, span.rows);
        continue;
      }
      waiting.add(widget);
    }
    for (final widget in waiting) {
      final span = _clampSpan(widget.columns, widget.rows);
      final free = _firstFree(span.columns, span.rows);
      if (free == null) continue;
      _take(widget.kind, free.column, free.row, span.columns, span.rows);
    }
  }

  final Size cell;
  final int columns, rows;
  final List<_Placed> widgets = [];

  ({int columns, int rows}) _clampSpan(int columns, int rows) =>
      (columns: columns.clamp(1, this.columns), rows: rows.clamp(1, this.rows));

  void _take(DesktopWidgetKind kind, int column, int row, int c, int r) =>
      widgets.add((kind: kind, column: column, row: row, columns: c, rows: r));

  /// Whether [columns] by [rows] cells from [column] and [row] are on the
  /// grid and free of widgets but [except].
  bool _fits(
    int column,
    int row,
    int columns,
    int rows, {
    required DesktopWidgetKind? except,
  }) {
    if (column < 0 || row < 0) return false;
    if (column + columns > this.columns || row + rows > this.rows) {
      return false;
    }
    return !widgets.any(
      (widget) =>
          widget.kind != except &&
          column < widget.column + widget.columns &&
          widget.column < column + columns &&
          row < widget.row + widget.rows &&
          widget.row < row + rows,
    );
  }

  /// Whether [kind] may go there, wherever it is now.
  bool fits(DesktopWidgetKind kind, int column, int row, int c, int r) =>
      _fits(column, row, c, r, except: kind);

  /// The first free cells for a widget, from the top right, down each
  /// column, then leftwards.
  DesktopCell? _firstFree(int columns, int rows) {
    for (var column = this.columns - columns; column >= 0; column--) {
      for (var row = 0; row + rows <= this.rows; row++) {
        if (_fits(column, row, columns, rows, except: null)) {
          return (column: column, row: row);
        }
      }
    }
    return null;
  }

  /// Whether a widget takes the cell at [column] and [row].
  bool taken(int column, int row) => widgets.any(
    (widget) =>
        column >= widget.column &&
        column < widget.column + widget.columns &&
        row >= widget.row &&
        row < widget.row + widget.rows,
  );

  /// The cells' rectangle in the wallpaper.
  Rect rect(int column, int row, int columns, int rows) => Rect.fromLTWH(
    _DesktopIcons.margin + column * cell.width,
    _DesktopIcons.margin + row * cell.height,
    columns * cell.width,
    rows * cell.height,
  );

  /// The cell whose top left is nearest [point].
  DesktopCell nearest(Offset point) => (
    column: ((point.dx - _DesktopIcons.margin) / cell.width).round(),
    row: ((point.dy - _DesktopIcons.margin) / cell.height).round(),
  );
}

/// The widgets on the wallpaper, under the windows, added from Widgets in
/// the wallpaper's menu. They take whole cells of the icons' grid: drag one
/// and it snaps to the cells outlined; drag its corner and it grows or
/// shrinks by cells, laying itself out for its size. Right-click one to
/// remove it. The icons keep clear of them.
class _DesktopWidgets extends StatefulWidget {
  const _DesktopWidgets({required this.shell});
  final _DesktopState shell;

  /// The gap between a widget and its cells' edges, half the gap between
  /// two widgets side by side.
  static const inset = 4.0;

  /// The kinds this desktop can show: media needs a player, the battery a
  /// device with one.
  static List<DesktopWidgetKind> available(_DesktopState shell) => [
    if (shell.widget.media != null) DesktopWidgetKind.media,
    DesktopWidgetKind.clock,
    DesktopWidgetKind.calendar,
    if (shell.widget.system?.battery != null) DesktopWidgetKind.battery,
  ];

  @override
  State<_DesktopWidgets> createState() => _DesktopWidgetsState();
}

class _DesktopWidgetsState extends State<_DesktopWidgets> {
  /// Where a widget being moved would land, outlined.
  Rect? _landing;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.shell.preferences,
    builder: (context, _) => LayoutBuilder(
      builder: (context, box) {
        final grid = _HomeGrid(widget.shell, box.biggest);
        return Stack(
          children: [
            if (_landing case final landing?)
              Positioned.fromRect(
                rect: landing.deflate(_DesktopWidgets.inset),
                child: IgnorePointer(
                  child: CustomPaint(
                    key: const ValueKey('widget landing'),
                    painter: _LandingPainter(),
                  ),
                ),
              ),
            for (final placed in grid.widgets)
              _WidgetCard(
                key: ValueKey(placed.kind),
                shell: widget.shell,
                grid: grid,
                placed: placed,
                onLanding: (landing) => setState(() => _landing = landing),
              ),
          ],
        );
      },
    ),
  );
}

/// A dashed outline where a widget being moved would land.
class _LandingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shape = RSuperellipse.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(_WidgetCard.radius),
    );
    canvas.drawRSuperellipse(
      shape,
      Paint()..color = FluffyColors.white.withValues(alpha: .1),
    );
    final path = Path()..addRSuperellipse(shape);
    final dash = Paint()
      ..color = FluffyColors.white.withValues(alpha: .75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final metric in path.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += 12) {
        canvas.drawPath(metric.extractPath(at, at + 6), dash);
      }
    }
  }

  @override
  bool shouldRepaint(_LandingPainter old) => false;
}

/// One widget on glass. Dragged, it follows the pointer and lands on the
/// cells outlined, when they're free. Dragged by its corner, it takes as
/// many cells as reach the pointer, and lays itself out for them.
class _WidgetCard extends StatefulWidget {
  const _WidgetCard({
    super.key,
    required this.shell,
    required this.grid,
    required this.placed,
    required this.onLanding,
  });
  final _DesktopState shell;
  final _HomeGrid grid;
  final _Placed placed;
  final ValueChanged<Rect?> onLanding;

  /// The glass's corners.
  static const radius = 20.0;

  /// The corner a person drags to resize.
  static const grip = 22.0;

  @override
  State<_WidgetCard> createState() => _WidgetCardState();
}

class _WidgetCardState extends State<_WidgetCard> {
  /// How far the pointer moved the widget, while it's dragged.
  Offset? _moved;

  /// Where it would land.
  DesktopCell? _landing;

  /// How far the pointer pulled its corner, and the cells that reach,
  /// while it's resized.
  Offset? _pulled;
  ({int columns, int rows})? _span;

  bool _hover = false;

  _Placed get placed => widget.placed;
  DesktopWidgetKind get kind => placed.kind;
  _HomeGrid get grid => widget.grid;

  Rect get _home =>
      grid.rect(placed.column, placed.row, placed.columns, placed.rows);

  void _move(DragUpdateDetails details) {
    final moved = (_moved ?? Offset.zero) + details.delta;
    final cell = grid.nearest(_home.topLeft + moved);
    final fits = grid.fits(
      kind,
      cell.column,
      cell.row,
      placed.columns,
      placed.rows,
    );
    setState(() {
      _moved = moved;
      _landing = fits ? cell : null;
    });
    widget.onLanding(
      fits
          ? grid.rect(cell.column, cell.row, placed.columns, placed.rows)
          : null,
    );
  }

  void _moveEnded() {
    if (_landing case final cell?) {
      widget.shell.preferences.placeWidget(
        kind,
        column: cell.column,
        row: cell.row,
        columns: placed.columns,
        rows: placed.rows,
      );
    }
    widget.onLanding(null);
    setState(() {
      _moved = null;
      _landing = null;
    });
  }

  void _resize(DragUpdateDetails details) {
    final pulled = (_pulled ?? Offset.zero) + details.delta;
    final size = _home.size;
    final columns = math.max(
      1,
      ((size.width + pulled.dx) / grid.cell.width).round(),
    );
    final rows = math.max(
      1,
      ((size.height + pulled.dy) / grid.cell.height).round(),
    );
    final fits = grid.fits(kind, placed.column, placed.row, columns, rows);
    setState(() {
      _pulled = pulled;
      if (fits) _span = (columns: columns, rows: rows);
    });
  }

  void _resizeEnded() {
    if (_span case final span?) {
      widget.shell.preferences.placeWidget(
        kind,
        column: placed.column,
        row: placed.row,
        columns: span.columns,
        rows: span.rows,
      );
    }
    setState(() {
      _pulled = null;
      _span = null;
    });
  }

  void _menu(Offset point) => unawaited(
    _showChoices(context, widget.shell, point, kind.label, [
      _choice(
        desktopL10n().widgetRemove,
        LucideIcons.x,
        () => widget.shell.preferences.removeWidget(kind),
      ),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final span = _span;
    var frame = span == null
        ? _home
        : grid.rect(placed.column, placed.row, span.columns, span.rows);
    if (_moved case final moved?) frame = frame.shift(moved);
    final lifted = _moved != null;
    final palette = context.palette;
    final content = switch (kind) {
      DesktopWidgetKind.media => _MediaWidget(shell: widget.shell),
      DesktopWidgetKind.clock => const _Padded(child: _ClockWidget()),
      DesktopWidgetKind.calendar => const _Padded(child: _CalendarWidget()),
      DesktopWidgetKind.battery => _Padded(
        child: _BatteryWidget(system: widget.shell.widget.system),
      ),
    };
    return Positioned.fromRect(
      rect: frame.deflate(_DesktopWidgets.inset),
      child: Semantics(
        container: true,
        label: kind.label,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hover = true),
          onExit: (_) => setState(() => _hover = false),
          child: GestureDetector(
            key: ValueKey('widget ${kind.name}'),
            // From where it was pressed, so it stays under the pointer.
            dragStartBehavior: DragStartBehavior.down,
            onPanUpdate: _move,
            onPanEnd: (_) => _moveEnded(),
            onPanCancel: _moveEnded,
            onSecondaryTapUp: (details) => _menu(details.globalPosition),
            onLongPressStart: (details) => _menu(details.globalPosition),
            child: AnimatedScale(
              scale: lifted ? 1.03 : 1,
              duration: widget.shell.preferences.reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 150),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GlassPanel(
                    radius: _WidgetCard.radius,
                    blur: widget.shell.preferences.translucent,
                    child: content,
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    width: _WidgetCard.grip,
                    height: _WidgetCard.grip,
                    child: MouseRegion(
                      cursor: SystemMouseCursors.resizeDownRight,
                      child: GestureDetector(
                        key: ValueKey('resize ${kind.name}'),
                        behavior: HitTestBehavior.opaque,
                        dragStartBehavior: DragStartBehavior.down,
                        onPanUpdate: _resize,
                        onPanEnd: (_) => _resizeEnded(),
                        onPanCancel: _resizeEnded,
                        child: AnimatedOpacity(
                          opacity: _hover || _span != null ? 1 : 0,
                          duration: widget.shell.preferences.reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 150),
                          child: CustomPaint(
                            painter: _GripPainter(palette.secondaryText),
                          ),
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

/// Two short diagonal strokes in a widget's corner, where it resizes.
class _GripPainter extends CustomPainter {
  _GripPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    final end = size.bottomRight(const Offset(-6, -6));
    for (final length in [6.0, 11.0]) {
      canvas.drawLine(
        end.translate(-length, 0),
        end.translate(0, -length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GripPainter old) => old.color != color;
}

/// A widget's content, kept the same distance from its glass's edges.
class _Padded extends StatelessWidget {
  const _Padded({required this.child});
  final Widget child;

  static const padding = 12.0;

  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.all(padding), child: child);
}

extension on DesktopWidgetKind {
  IconData get icon => switch (this) {
    DesktopWidgetKind.media => LucideIcons.music,
    DesktopWidgetKind.clock => LucideIcons.clock,
    DesktopWidgetKind.calendar => LucideIcons.calendarDays,
    DesktopWidgetKind.battery => LucideIcons.batteryMedium,
  };
}
