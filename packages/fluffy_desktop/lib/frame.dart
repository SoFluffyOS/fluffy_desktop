part of 'fluffy_desktop.dart';

class _Frame extends StatelessWidget {
  const _Frame({
    super.key,

    required this.window,
    required this.controller,
    required this.icon,
    required this.allowSnap,
  });
  final DesktopWindow window;
  final DesktopController controller;
  final Widget icon;
  final bool allowSnap;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: window,
    builder: (context, _) {
      final w = window, c = controller, id = w.id, b = w.bounds;
      final colors = Theme.of(context).colorScheme;
      final floating = w.placement == Placement.floating;
      final full = w.placement == Placement.maximized;
      final caption = math.min(40.0, b.height);
      final surface = w.surface;
      final ratio = MediaQuery.devicePixelRatioOf(context);
      if (surface != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted && w.surface == surface) {
            surface.resize(Size(b.width, b.height - caption), ratio);
          }
        });
      }
      void menu(Offset point) => _menu(context, point, w, c, allowSnap);
      void expand() => full ? c.restore(id) : c.maximize(id);
      Widget button(String label, IconData glyph, VoidCallback action) =>
          IconButton(
            tooltip: label,
            onPressed: action,
            icon: Icon(glyph, size: 17),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 36, height: 34),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          );
      return Positioned(
        left: b.x,
        top: b.y,
        width: b.width,
        height: b.height,
        child: Offstage(
          offstage: w.minimized,
          child: TickerMode(
            enabled: !w.minimized,
            child: FocusScope(
              node: w.focus,
              autofocus: w.active,
              canRequestFocus: !w.minimized,
              descendantsAreFocusable: !w.minimized,
              child: Listener(
                onPointerDown: (_) {
                  if (!w.active) c.activate(id);
                },
                child: Material(
                  elevation: w.active ? 14 : 4,
                  shadowColor: Colors.black87,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      full ? 0 : DesktopStyle.radius,
                    ),
                    side: BorderSide(
                      color: w.active
                          ? colors.primary.withValues(alpha: .65)
                          : colors.outlineVariant,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,

                            onSecondaryTapUp: (d) => menu(d.globalPosition),
                            onLongPressStart: (d) => menu(d.globalPosition),
                            onPanUpdate: (d) => c.move(id, d.delta),
                            child: Container(
                              height: caption,
                              color: w.active
                                  ? colors.surfaceContainerHigh
                                  : colors.surfaceContainer,
                              child: Row(
                                children: [
                                  if (b.width >= 180) ...[
                                    const SizedBox(width: 12),
                                    icon,
                                    const SizedBox(width: 8),
                                  ],
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onDoubleTap: expand,
                                      child: Text(
                                        w.app.title,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                  _FlexibleControls(
                                    width: math.min(
                                      allowSnap ? 144.0 : 108.0,
                                      b.width,
                                    ),
                                    children: [
                                      if (allowSnap)
                                        Builder(
                                          builder: (context) => button(
                                            'Window menu',
                                            Icons.more_horiz,
                                            () {
                                              final box =
                                                  context.findRenderObject()!
                                                      as RenderBox;
                                              menu(
                                                box.localToGlobal(
                                                  Offset(0, box.size.height),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      button(
                                        'Minimize',
                                        Icons.remove,
                                        () => c.minimize(id),
                                      ),
                                      button(
                                        full ? 'Restore' : 'Maximize',
                                        full
                                            ? Icons.filter_none
                                            : Icons.crop_square,
                                        expand,
                                      ),
                                      button(
                                        'Close',
                                        Icons.close,
                                        () => c.close(id),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: RepaintBoundary(
                              child:
                                  surface?.content ??
                                  Center(
                                    child: w.failure == null
                                        ? const CircularProgressIndicator()
                                        : SingleChildScrollView(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Text(
                                                  'Could not launch app',
                                                ),
                                                TextButton.icon(
                                                  onPressed: () => c.retry(id),
                                                  icon: const Icon(
                                                    Icons.refresh,
                                                  ),
                                                  label: const Text('Retry'),
                                                ),
                                              ],
                                            ),
                                          ),
                                  ),
                            ),
                          ),
                        ],
                      ),
                      if (floating)
                        for (final x in [-1, 0, 1])
                          for (final y in [-1, 0, 1])
                            if (x != 0 || y != 0)
                              Positioned(
                                left: x > 0 ? null : 0,
                                right: x < 0 ? null : 0,
                                top: y > 0 ? null : 0,
                                bottom: y < 0 ? null : 0,
                                width: x == 0
                                    ? null
                                    : y == 0
                                    ? 6
                                    : 16,
                                height: y == 0
                                    ? null
                                    : x == 0
                                    ? 6
                                    : 16,
                                child: MouseRegion(
                                  cursor: x == 0
                                      ? SystemMouseCursors.resizeUpDown
                                      : y == 0
                                      ? SystemMouseCursors.resizeLeftRight
                                      : x == y
                                      ? SystemMouseCursors.resizeUpLeftDownRight
                                      : SystemMouseCursors
                                            .resizeUpRightDownLeft,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onPanUpdate: (d) =>
                                        c.resize(id, x, y, d.delta),
                                  ),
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
    },
  );
}

class _FlexibleControls extends StatelessWidget {
  const _FlexibleControls({required this.width, required this.children});
  final double width;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    ),
  );
}
