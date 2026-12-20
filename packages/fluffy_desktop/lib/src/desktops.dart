part of '../fluffy_desktop.dart';

/// A switch to virtual desktop [number] of [count], from 1. [from] is the
/// side its windows come in from: 1 for the right, -1 for the left.
/// [serial] tells one switch from the next.
typedef _DesktopSwitch = ({int number, int count, int from, int serial});

/// Slides the window layer in from the side of the desktop it shows, in
/// 200 ms; with Reduce motion, the windows appear at once.
class _DesktopSlide extends StatefulWidget {
  const _DesktopSlide({required this.switches, required this.child});
  final ValueNotifier<_DesktopSwitch?> switches;
  final Widget child;

  @override
  State<_DesktopSlide> createState() => _DesktopSlideState();
}

class _DesktopSlideState extends State<_DesktopSlide>
    with SingleTickerProviderStateMixin {
  late final _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
    value: 1,
  );
  late final _curve = CurvedAnimation(
    parent: _motion,
    curve: Curves.easeOutCubic,
  );
  int _from = 1;

  @override
  void initState() {
    super.initState();
    widget.switches.addListener(_switched);
  }

  @override
  void didUpdateWidget(_DesktopSlide old) {
    super.didUpdateWidget(old);
    if (old.switches != widget.switches) {
      old.switches.removeListener(_switched);
      widget.switches.addListener(_switched);
    }
  }

  void _switched() {
    final next = widget.switches.value;
    if (next == null || MediaQuery.disableAnimationsOf(context)) {
      _motion.value = 1;
      return;
    }
    _from = next.from;
    _motion.forward(from: 0);
  }

  @override
  void dispose() {
    widget.switches.removeListener(_switched);
    _curve.dispose();
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _curve,
    child: widget.child,
    builder: (context, child) {
      final t = _curve.value;
      if (t >= 1) return child!;
      return LayoutBuilder(
        builder: (context, box) => Transform.translate(
          offset: Offset(_from * (1 - t) * box.maxWidth * .08, 0),
          child: Opacity(opacity: .4 + .6 * t, child: child),
        ),
      );
    },
  );
}

/// Names the desktop after a switch for a moment, with a dot for each
/// desktop, at the top of the screen. Screen readers hear its name, even
/// when it [shows] nothing.
class _DesktopBadge extends StatefulWidget {
  const _DesktopBadge({required this.switches, required this.shows});
  final ValueNotifier<_DesktopSwitch?> switches;
  final bool shows;

  /// How long the badge stays.
  static const showing = Duration(milliseconds: 1100);

  @override
  State<_DesktopBadge> createState() => _DesktopBadgeState();
}

class _DesktopBadgeState extends State<_DesktopBadge> {
  Timer? _hide;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    widget.switches.addListener(_switched);
  }

  @override
  void didUpdateWidget(_DesktopBadge old) {
    super.didUpdateWidget(old);
    if (old.switches != widget.switches) {
      old.switches.removeListener(_switched);
      widget.switches.addListener(_switched);
    }
  }

  void _switched() {
    _hide?.cancel();
    if (widget.switches.value == null) {
      setState(() => _visible = false);
      return;
    }
    setState(() => _visible = true);
    _hide = Timer(_DesktopBadge.showing, () {
      if (mounted) setState(() => _visible = false);
    });
  }

  @override
  void dispose() {
    widget.switches.removeListener(_switched);
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = widget.switches.value;
    if (shown == null) return const SizedBox.shrink();
    final palette = context.palette;
    final l10n = desktopL10n();
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: _visible && widget.shows ? 1 : 0,
        // Screen readers hear the name with the badge off, too.
        alwaysIncludeSemantics: true,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 150),
        child: Semantics(
          liveRegion: _visible,
          label: _visible
              ? l10n.desktopPosition(shown.number, shown.count)
              : null,
          child: ExcludeSemantics(
            child: GlassPanel(
              radius: 22,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 16, 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 12,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 6,
                      children: [
                        for (var number = 1; number <= shown.count; number++)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: number == shown.number
                                  ? palette.primary
                                  : palette.onSurface.withValues(alpha: .28),
                            ),
                          ),
                      ],
                    ),
                    Text(
                      l10n.desktopNumber(shown.number),
                      style: const TextStyle(fontWeight: FontWeight.w600),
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

/// The dock's button for virtual desktops, with two or more: the current
/// desktop's number. It opens the desktops' menu, and its scroll wheel goes
/// to the previous or next one.
class _DesktopsButton extends StatelessWidget {
  const _DesktopsButton({
    required this.shell,
    required this.size,
    required this.iconSize,
    required this.radius,
  });
  final _DesktopState shell;
  final double size, iconSize, radius;

  void _scroll(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (event) {
      final dy = (event as PointerScrollEvent).scrollDelta.dy;
      if (dy == 0) return;
      shell.showDesktop(shell.controller.desktop + (dy > 0 ? 1 : -1));
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = shell.controller;
    final number = controller.desktop + 1;
    final tile = iconSize + 8;
    return Listener(
      onPointerSignal: _scroll,
      child: DesktopButton(
        tooltip: desktopL10n().desktopPosition(number, controller.desktops),
        width: size,
        height: size,
        radius: radius,
        onPressed: () {
          final box = context.findRenderObject();
          if (box is! RenderBox || !box.hasSize) return;
          _desktopsMenu(
            context,
            shell,
            box.localToGlobal(box.size.center(Offset.zero)),
          );
        },
        child: Container(
          width: tile,
          height: tile,
          alignment: Alignment.center,
          decoration: roundedDecoration(
            BorderRadius.circular(tile * .27),
            color: context.palette.well,
          ),
          child: Text(
            '$number',
            style: TextStyle(
              fontSize: iconSize * .8,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}

/// Two fingers swiped sideways across the wallpaper on a trackpad go to the
/// next or previous virtual desktop: left for the next, as on a Mac; swiped
/// up, they open task view. A short swipe, or a slanted one, does nothing.
class _DesktopSwipe extends StatefulWidget {
  const _DesktopSwipe({required this.shell, required this.child});
  final _DesktopState shell;
  final Widget child;

  /// How far the fingers travel across before a swipe counts.
  static const distance = 120.0;

  @override
  State<_DesktopSwipe> createState() => _DesktopSwipeState();
}

class _DesktopSwipeState extends State<_DesktopSwipe> {
  Offset _travel = Offset.zero;

  void _update(PointerPanZoomUpdateEvent event) => _travel = event.pan;

  void _end(PointerPanZoomEndEvent _) {
    final travel = _travel;
    _travel = Offset.zero;
    // Up opens task view, as Mission Control does on a Mac.
    if (travel.dy <= -_DesktopSwipe.distance &&
        travel.dy.abs() >= travel.dx.abs() * 2) {
      if (!widget.shell._overview) widget.shell.toggleOverview();
      return;
    }
    if (travel.dx.abs() < _DesktopSwipe.distance ||
        travel.dx.abs() < travel.dy.abs() * 2) {
      return;
    }
    final shell = widget.shell;
    final step = travel.dx < 0 ? 1 : -1;
    shell.showDesktop(shell.controller.desktop + step);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerPanZoomStart: (_) => _travel = Offset.zero,
    onPointerPanZoomUpdate: _update,
    onPointerPanZoomEnd: _end,
    child: widget.child,
  );
}
