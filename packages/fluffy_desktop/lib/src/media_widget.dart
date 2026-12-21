part of '../fluffy_desktop.dart';

/// The media controls widget: what plays, with its controls, on glass in
/// a corner of the wallpaper, under the windows. Added from Widgets in the
/// wallpaper's menu, it stays, saying when nothing plays. Drag it and it
/// settles in the nearest corner; right-click it to remove it.
class _MediaWidget extends StatefulWidget {
  const _MediaWidget({required this.shell, required this.media});
  final _DesktopState shell;
  final MediaProvider media;

  /// Its width, and the room kept between it and the wallpaper's edges.
  static const width = 340.0, margin = 16.0;

  /// The glass around the card, even on every side.
  static const inset = 6.0;

  /// The glass's corners: the card's, plus the glass around it.
  static const radius = MediaControl.radius + inset;

  @override
  State<_MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<_MediaWidget> {
  final _card = GlobalKey();

  /// Where it is while a drag moves it, as an alignment in the wallpaper.
  Alignment? _drag;

  @override
  void initState() {
    super.initState();
    widget.media.addListener(_changed);
  }

  @override
  void didUpdateWidget(_MediaWidget old) {
    super.didUpdateWidget(old);
    if (old.media == widget.media) return;
    old.media.removeListener(_changed);
    widget.media.addListener(_changed);
  }

  @override
  void dispose() {
    widget.media.removeListener(_changed);
    super.dispose();
  }

  void _changed() => setState(() {});

  void _moved(DragUpdateDetails details, Size room) {
    final card = _card.currentContext?.size;
    if (card == null) return;
    final free = Size(room.width - card.width, room.height - card.height);
    final from = _drag ?? widget.shell.preferences.mediaWidgetCorner.alignment;
    double along(double at, double by, double space) {
      if (space <= 0) return at;
      return (at + by * 2 / space).clamp(-1.0, 1.0);
    }

    setState(
      () => _drag = Alignment(
        along(from.x, details.delta.dx, free.width),
        along(from.y, details.delta.dy, free.height),
      ),
    );
  }

  void _dropped() {
    final at = _drag;
    if (at == null) return;
    widget.shell.preferences.mediaWidgetCorner = DesktopCorner.nearest(at);
    setState(() => _drag = null);
  }

  void _menu(Offset point) => unawaited(
    _showChoices(context, widget.shell, point, desktopL10n().desktop, [
      _choice(
        desktopL10n().widgetRemove,
        LucideIcons.x,
        () => widget.shell.preferences.showMediaWidget = false,
      ),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    final prefs = shell.preferences;
    final still = prefs.reduceMotion;
    final apps = {
      for (final app in shell.controller.provider.applications) app.id: app,
    };
    final card = GestureDetector(
      key: const ValueKey('media widget'),
      onSecondaryTapUp: (details) => _menu(details.globalPosition),
      onLongPressStart: (details) => _menu(details.globalPosition),
      child: SizedBox(
        key: _card,
        width: _MediaWidget.width,
        child: GlassPanel(
          radius: _MediaWidget.radius,
          blur: prefs.translucent,
          child: Padding(
            padding: const EdgeInsets.all(_MediaWidget.inset),
            child: widget.media.nowPlaying == null
                ? const _NothingPlaying()
                : MediaControl(
                    media: widget.media,
                    appIcon: (app, size) => shell.icon(app, size),
                    appTitle: (app) => apps[app]?.title,
                  ),
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(_MediaWidget.margin),
      child: LayoutBuilder(
        builder: (context, box) => AnimatedAlign(
          alignment: _drag ?? prefs.mediaWidgetCorner.alignment,
          duration: _drag != null || still
              ? Duration.zero
              : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          // It comes in with a fade and a little growth.
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: still ? 1 : 0, end: 1),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            builder: (context, shown, child) => Opacity(
              opacity: shown,
              child: Transform.scale(scale: .94 + .06 * shown, child: child),
            ),
            child: MouseRegion(
              cursor: _drag == null
                  ? MouseCursor.defer
                  : SystemMouseCursors.grabbing,
              child: GestureDetector(
                onPanUpdate: (details) => _moved(details, box.biggest),
                onPanEnd: (_) => _dropped(),
                onPanCancel: _dropped,
                child: card,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The widget while nothing plays: it keeps its place, and says so.
class _NothingPlaying extends StatelessWidget {
  const _NothingPlaying();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      key: const ValueKey('nothing playing'),
      padding: const EdgeInsets.all(MediaControl.padding),
      decoration: roundedDecoration(
        BorderRadius.circular(MediaControl.radius),
        color: palette.well,
      ),
      child: Row(
        spacing: 10,
        children: [
          SizedBox.square(
            dimension: MediaControl.artworkSize,
            child: DecoratedBox(
              decoration: roundedDecoration(
                BorderRadius.circular(MediaControl.artworkRadius),
                color: palette.well,
              ),
              child: Icon(
                LucideIcons.music,
                size: 24,
                color: palette.secondaryText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              desktopL10n().widgetNothingPlaying,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: palette.secondaryText),
            ),
          ),
        ],
      ),
    );
  }
}
