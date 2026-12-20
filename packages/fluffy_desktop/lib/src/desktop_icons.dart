part of '../fluffy_desktop.dart';

/// An icon being dragged to another cell.
typedef _DraggedIcon = ({AppId app});

/// The apps put on the wallpaper, in a grid from the top left, under the
/// windows. Double-click one to open it, or click once with single-click
/// opening or a finger; drag it to another cell; right-click it for more.
class _DesktopIcons extends StatelessWidget {
  const _DesktopIcons({required this.shell});
  final _DesktopState shell;

  /// The room each icon takes, its label too.
  static const cell = Size(92, 100);

  /// Room kept clear around the grid.
  static const margin = 12.0;

  /// How many rows fit in [height].
  static int rowsIn(double height) =>
      math.max(1, ((height - margin * 2) / cell.height).floor());

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: shell.preferences,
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
      return LayoutBuilder(
        builder: (context, box) {
          final rows = rowsIn(box.maxHeight);
          final columns = math.max(
            1,
            ((box.maxWidth - margin * 2) / cell.width).floor(),
          );
          // An icon whose cell is off this screen takes the next free one.
          final taken = <(int, int)>{};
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
                  Positioned(
                    key: ValueKey(entry.app.id),
                    left: margin + (entry.at ~/ rows) * cell.width,
                    top: margin + (entry.at % rows) * cell.height,
                    width: cell.width,
                    height: cell.height,
                    child: _DesktopIcon(shell: shell, app: entry.app),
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
  const _DesktopIcon({required this.shell, required this.app});
  final _DesktopState shell;
  final Application app;

  @override
  State<_DesktopIcon> createState() => _DesktopIconState();
}

class _DesktopIconState extends State<_DesktopIcon> {
  final _focus = FocusNode();
  bool _hover = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
  }

  @override
  void dispose() {
    _focus.removeListener(_changed);
    _focus.dispose();
    super.dispose();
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
        widget.shell.icon(app.id, 48),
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
                      size: _DesktopIcons.cell,
                      child: Center(child: icon),
                    ),
                  ),
                  childWhenDragging: Opacity(opacity: .35, child: tile),
                  child: tile,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
