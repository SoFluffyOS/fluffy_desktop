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
/// which ones each widget takes.
///
/// A widget being moved or resized, [first], takes its cells before the
/// others: each of them keeps its own when they're free, or takes the
/// nearest free ones. One never placed takes the first free cells from the
/// top right.
class _HomeGrid {
  _HomeGrid(_DesktopState shell, Size room, {_Placed? first})
    : this._sized(shell, room, shell.preferences.desktopIconSize.cell, first);

  _HomeGrid._sized(_DesktopState shell, Size room, Size natural, _Placed? first)
    : columns = math.max(
        1,
        ((room.width - _DesktopIcons.margin * 2) / natural.width).floor(),
      ),
      rows = _DesktopIcons.rowsIn(
        room.height,
        shell.preferences.desktopIconSize,
      ),
      // As many whole cells as fit, stretched a little to reach both
      // edges: nothing is left over on the right or at the bottom.
      cell = Size(
        math.max(
          natural.width,
          (room.width - _DesktopIcons.margin * 2) /
              math.max(
                1,
                ((room.width - _DesktopIcons.margin * 2) / natural.width)
                    .floor(),
              ),
        ),
        math.max(
          natural.height,
          (room.height - _DesktopIcons.margin * 2) /
              _DesktopIcons.rowsIn(
                room.height,
                shell.preferences.desktopIconSize,
              ),
        ),
      ) {
    final kinds = _DesktopWidgets.available(shell);
    if (first != null && kinds.contains(first.kind)) {
      final span = _clampSpan(first.columns, first.rows);
      _take(
        first.kind,
        first.column.clamp(0, columns - span.columns),
        first.row.clamp(0, rows - span.rows),
        span.columns,
        span.rows,
      );
    }
    for (final widget in shell.preferences.desktopWidgets) {
      if (!kinds.contains(widget.kind) || widget.kind == first?.kind) {
        continue;
      }
      final span = _clampSpan(widget.columns, widget.rows);
      final cell = switch (widget.cell) {
        final cell? => _nearestFree(cell, span.columns, span.rows),
        null => _firstFree(span.columns, span.rows),
      };
      if (cell == null) continue;
      _take(widget.kind, cell.column, cell.row, span.columns, span.rows);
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
  /// grid and free of widgets.
  bool _fits(int column, int row, int columns, int rows) {
    if (column < 0 || row < 0) return false;
    if (column + columns > this.columns || row + rows > this.rows) {
      return false;
    }
    return !widgets.any(
      (widget) =>
          column < widget.column + widget.columns &&
          widget.column < column + columns &&
          row < widget.row + widget.rows &&
          widget.row < row + rows,
    );
  }

  /// The first free cells from the top right, down each column, then
  /// leftwards.
  DesktopCell? _firstFree(int columns, int rows) {
    for (var column = this.columns - columns; column >= 0; column--) {
      for (var row = 0; row + rows <= this.rows; row++) {
        if (_fits(column, row, columns, rows)) {
          return (column: column, row: row);
        }
      }
    }
    return null;
  }

  /// [cell] itself when free, or the free cells nearest it.
  DesktopCell? _nearestFree(DesktopCell cell, int columns, int rows) {
    if (_fits(cell.column, cell.row, columns, rows)) return cell;
    DesktopCell? best;
    var bestDistance = 1 << 30;
    for (var column = 0; column + columns <= this.columns; column++) {
      for (var row = 0; row + rows <= this.rows; row++) {
        final distance =
            (column - cell.column) * (column - cell.column) +
            (row - cell.row) * (row - cell.row);
        if (distance < bestDistance && _fits(column, row, columns, rows)) {
          best = (column: column, row: row);
          bestDistance = distance;
        }
      }
    }
    return best;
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

  /// The column and the row whose start is nearest [x] and [y].
  int columnAt(double x) =>
      ((x - _DesktopIcons.margin) / cell.width).round().clamp(0, columns);
  int rowAt(double y) =>
      ((y - _DesktopIcons.margin) / cell.height).round().clamp(0, rows);

  /// Every widget where this grid put it, to keep.
  List<DesktopWidget> get kept => [
    for (final widget in widgets)
      (
        kind: widget.kind,
        cell: (column: widget.column, row: widget.row),
        columns: widget.columns,
        rows: widget.rows,
      ),
  ];
}

/// The widgets on the wallpaper, under the windows, added from Widgets in
/// the wallpaper's menu. They take whole cells of the icons' grid. Drag one
/// and it snaps to the cells outlined; drag any edge or corner and it grows
/// or shrinks by cells, laying itself out for its size. The other widgets
/// and the icons make room as it goes. Right-click one to remove it.
class _DesktopWidgets extends StatefulWidget {
  const _DesktopWidgets({required this.shell});
  final _DesktopState shell;

  /// The gap between a widget and its cells' edges, half the gap between
  /// two widgets side by side.
  static const inset = 4.0;

  /// How long the others take to make room.
  static const making = Duration(milliseconds: 180);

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
  /// The widget being moved, whose landing is outlined.
  DesktopWidgetKind? _moving;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      widget.shell.preferences,
      widget.shell._widgetDrag,
    ]),
    builder: (context, _) => LayoutBuilder(
      builder: (context, box) {
        final room = box.biggest;
        final drag = widget.shell._widgetDrag.value;
        final grid = _HomeGrid(widget.shell, room, first: drag);
        final still = widget.shell.preferences.reduceMotion;
        return Stack(
          key: const ValueKey('home grid'),
          children: [
            if ((drag, _moving) case (final drag?, final moving?)
                when drag.kind == moving)
              Positioned.fromRect(
                rect: grid
                    .rect(drag.column, drag.row, drag.columns, drag.rows)
                    .deflate(_DesktopWidgets.inset),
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
                room: room,
                still: still,
                onMoving: (moving) =>
                    setState(() => _moving = moving ? placed.kind : null),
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

/// Which edges a resize handle moves.
typedef _Edges = ({bool left, bool top, bool right, bool bottom});

/// One widget on glass. Dragged, it follows the pointer; dragged by an edge
/// or corner, it takes as many cells as reach the pointer, and lays itself
/// out for them. Either way the others make room, and where they all end
/// up is kept when it's let go.
class _WidgetCard extends StatefulWidget {
  const _WidgetCard({
    super.key,
    required this.shell,
    required this.grid,
    required this.placed,
    required this.room,
    required this.still,
    required this.onMoving,
  });
  final _DesktopState shell;
  final _HomeGrid grid;
  final _Placed placed;
  final Size room;
  final bool still;
  final ValueChanged<bool> onMoving;

  /// The glass's corners.
  static const radius = 20.0;

  /// How thick an edge's handle is, and how big a corner's.
  static const edge = 8.0, corner = 18.0;

  @override
  State<_WidgetCard> createState() => _WidgetCardState();
}

class _WidgetCardState extends State<_WidgetCard> {
  /// Where it was when a move or resize started, and how far the pointer
  /// went since.
  Rect? _start;
  Offset _travel = Offset.zero;
  bool _moving = false;
  bool _hover = false;

  _Placed get placed => widget.placed;
  DesktopWidgetKind get kind => placed.kind;
  _HomeGrid get grid => widget.grid;

  ValueNotifier<_Placed?> get _drag => widget.shell._widgetDrag;

  Rect get _here =>
      grid.rect(placed.column, placed.row, placed.columns, placed.rows);

  void _begin({required bool moving}) {
    _start = _here;
    _travel = Offset.zero;
    _moving = moving;
    if (moving) widget.onMoving(true);
  }

  void _move(DragUpdateDetails details) {
    if (_start == null) _begin(moving: true);
    final start = _start;
    if (start == null) return;
    setState(() => _travel += details.delta);
    final at = start.topLeft + _travel;
    _drag.value = (
      kind: kind,
      column: grid.columnAt(at.dx),
      row: grid.rowAt(at.dy),
      columns: placed.columns,
      rows: placed.rows,
    );
  }

  void _resize(_Edges edges, DragUpdateDetails details) {
    if (_start == null) _begin(moving: false);
    final start = _start;
    if (start == null) return;
    _travel += details.delta;
    final dx = _travel.dx, dy = _travel.dy;
    var left = grid.columnAt(start.left + (edges.left ? dx : 0));
    var right = grid.columnAt(start.right + (edges.right ? dx : 0));
    var top = grid.rowAt(start.top + (edges.top ? dy : 0));
    var bottom = grid.rowAt(start.bottom + (edges.bottom ? dy : 0));
    // At least a cell: the edge being pulled stops at the other.
    if (right - left < 1) {
      if (edges.left) left = right - 1;
      if (!edges.left) right = left + 1;
    }
    if (bottom - top < 1) {
      if (edges.top) top = bottom - 1;
      if (!edges.top) bottom = top + 1;
    }
    _drag.value = (
      kind: kind,
      column: left,
      row: top,
      columns: right - left,
      rows: bottom - top,
    );
  }

  /// Keeps where every widget went, this one first.
  void _end() {
    final drag = _drag.value;
    if (drag != null && drag.kind == kind) {
      widget.shell.preferences.placeWidgets(
        _HomeGrid(widget.shell, widget.room, first: drag).kept,
      );
      _drag.value = null;
    }
    if (_moving) widget.onMoving(false);
    setState(() {
      _start = null;
      _travel = Offset.zero;
      _moving = false;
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

  /// A handle on an edge or a corner, pulling [edges].
  Widget _handle(_Edges edges, MouseCursor cursor, String name) {
    final corner = (edges.left || edges.right) && (edges.top || edges.bottom);
    final size = corner ? _WidgetCard.corner : _WidgetCard.edge;
    return Positioned(
      left: edges.right ? null : 0,
      right: edges.left ? null : 0,
      top: edges.bottom ? null : 0,
      bottom: edges.top ? null : 0,
      width: edges.left || edges.right ? size : null,
      height: edges.top || edges.bottom ? size : null,
      child: MouseRegion(
        cursor: cursor,
        child: GestureDetector(
          key: ValueKey('resize ${kind.name} $name'),
          behavior: HitTestBehavior.opaque,
          dragStartBehavior: DragStartBehavior.down,
          onPanUpdate: (details) => _resize(edges, details),
          onPanEnd: (_) => _end(),
          onPanCancel: _end,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final start = _start;
    final frame = _moving && start != null ? start.shift(_travel) : _here;
    final palette = context.palette;
    final content = switch (kind) {
      DesktopWidgetKind.media => _MediaWidget(shell: widget.shell),
      DesktopWidgetKind.clock => const _Padded(child: _ClockWidget()),
      DesktopWidgetKind.calendar => const _Padded(child: _CalendarWidget()),
      DesktopWidgetKind.battery => _Padded(
        child: _BatteryWidget(system: widget.shell.widget.system),
      ),
    };
    const no = false, yes = true;
    return AnimatedPositioned.fromRect(
      rect: frame.deflate(_DesktopWidgets.inset),
      // It follows the pointer; the others glide out of its way.
      duration: _start != null || widget.still
          ? Duration.zero
          : _DesktopWidgets.making,
      curve: Curves.easeOutCubic,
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
            onPanEnd: (_) => _end(),
            onPanCancel: _end,
            onSecondaryTapUp: (details) => _menu(details.globalPosition),
            onLongPressStart: (details) => _menu(details.globalPosition),
            child: AnimatedScale(
              scale: _moving ? 1.03 : 1,
              duration: widget.still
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
                  // The corner's mark, under the pointer or while resized.
                  Positioned(
                    right: 0,
                    bottom: 0,
                    width: _WidgetCard.corner,
                    height: _WidgetCard.corner,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        opacity: _hover || (_start != null && !_moving) ? 1 : 0,
                        duration: widget.still
                            ? Duration.zero
                            : const Duration(milliseconds: 150),
                        child: CustomPaint(
                          painter: _GripPainter(palette.secondaryText),
                        ),
                      ),
                    ),
                  ),
                  _handle(
                    (left: yes, top: no, right: no, bottom: no),
                    SystemMouseCursors.resizeLeftRight,
                    'left',
                  ),
                  _handle(
                    (left: no, top: no, right: yes, bottom: no),
                    SystemMouseCursors.resizeLeftRight,
                    'right',
                  ),
                  _handle(
                    (left: no, top: yes, right: no, bottom: no),
                    SystemMouseCursors.resizeUpDown,
                    'top',
                  ),
                  _handle(
                    (left: no, top: no, right: no, bottom: yes),
                    SystemMouseCursors.resizeUpDown,
                    'bottom',
                  ),
                  _handle(
                    (left: yes, top: yes, right: no, bottom: no),
                    SystemMouseCursors.resizeUpLeftDownRight,
                    'top left',
                  ),
                  _handle(
                    (left: no, top: yes, right: yes, bottom: no),
                    SystemMouseCursors.resizeUpRightDownLeft,
                    'top right',
                  ),
                  _handle(
                    (left: yes, top: no, right: no, bottom: yes),
                    SystemMouseCursors.resizeUpRightDownLeft,
                    'bottom left',
                  ),
                  _handle(
                    (left: no, top: no, right: yes, bottom: yes),
                    SystemMouseCursors.resizeUpLeftDownRight,
                    'bottom right',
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
