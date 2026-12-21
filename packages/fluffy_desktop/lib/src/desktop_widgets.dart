part of '../fluffy_desktop.dart';

/// The widgets on the wallpaper, under the windows, added from Widgets in
/// the wallpaper's menu. Drag one anywhere; drag its corner to resize it,
/// its content growing or shrinking with it. Right-click one to remove
/// it. The wallpaper's icons keep clear of them.
class _DesktopWidgets extends StatelessWidget {
  const _DesktopWidgets({required this.shell});
  final _DesktopState shell;

  /// The room kept from the wallpaper's edges, and between widgets that
  /// wait at the top right.
  static const margin = 16.0, gap = 12.0;

  /// The width every widget's content is laid out at; a widget scales it
  /// to its own size.
  static const designWidth = 340.0;

  /// The smallest a widget can be made.
  static const minimum = Size(120, 60);

  /// The kinds this desktop can show: media needs a player, the battery a
  /// device with one.
  static List<DesktopWidgetKind> available(_DesktopState shell) => [
    if (shell.widget.media != null) DesktopWidgetKind.media,
    DesktopWidgetKind.clock,
    DesktopWidgetKind.calendar,
    if (shell.widget.system?.battery != null) DesktopWidgetKind.battery,
  ];

  /// Where each widget shown is in a wallpaper of [room], in the order
  /// added: where it was put, kept on screen, or, for one never moved, at
  /// the top right under the others.
  static List<({DesktopWidgetKind kind, Rect frame})> frames(
    _DesktopState shell,
    Size room,
  ) {
    final kinds = available(shell);
    var next = margin;
    return [
      for (final widget in shell.preferences.desktopWidgets)
        if (kinds.contains(widget.kind))
          (
            kind: widget.kind,
            frame: switch (widget.frame) {
              final frame? => _onScreen(frame, room),
              null => () {
                final size = widget.kind.size;
                final frame = Rect.fromLTWH(
                  math.max(margin, room.width - margin - size.width),
                  next,
                  size.width,
                  size.height,
                );
                next = frame.bottom + gap;
                return _onScreen(frame, room);
              }(),
            },
          ),
    ];
  }

  /// [frame], no bigger than [room], moved inside it.
  static Rect _onScreen(Rect frame, Size room) {
    final width = clampDouble(
      frame.width,
      minimum.width,
      math.max(minimum.width, room.width),
    );
    final height = clampDouble(
      frame.height,
      minimum.height,
      math.max(minimum.height, room.height),
    );
    return Rect.fromLTWH(
      clampDouble(frame.left, 0, math.max(0, room.width - width)),
      clampDouble(frame.top, 0, math.max(0, room.height - height)),
      width,
      height,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: shell.preferences,
    builder: (context, _) => LayoutBuilder(
      builder: (context, box) {
        final room = box.biggest;
        return Stack(
          children: [
            for (final widget in frames(shell, room))
              _WidgetCard(
                key: ValueKey(widget.kind),
                shell: shell,
                kind: widget.kind,
                frame: widget.frame,
                room: room,
              ),
          ],
        );
      },
    ),
  );
}

/// One widget on glass: dragged, it moves; dragged by its corner, it
/// resizes. Where it ends up is kept.
class _WidgetCard extends StatefulWidget {
  const _WidgetCard({
    super.key,
    required this.shell,
    required this.kind,
    required this.frame,
    required this.room,
  });
  final _DesktopState shell;
  final DesktopWidgetKind kind;
  final Rect frame;
  final Size room;

  /// The glass around a card that has its own well, such as the media
  /// controls', and around the others' content.
  static const inset = 6.0, padding = 16.0;

  /// The glass's corners: the media card's, plus the glass around it.
  static const radius = MediaControl.radius + inset;

  /// The corner a person drags to resize.
  static const grip = 22.0;

  @override
  State<_WidgetCard> createState() => _WidgetCardState();
}

class _WidgetCardState extends State<_WidgetCard> {
  /// Where it is while a drag moves or resizes it.
  Rect? _live;
  bool _hover = false;

  DesktopWidgetKind get kind => widget.kind;

  void _move(DragUpdateDetails details) => setState(
    () => _live = _DesktopWidgets._onScreen(
      (_live ?? widget.frame).shift(details.delta),
      widget.room,
    ),
  );

  void _resize(DragUpdateDetails details) {
    final from = _live ?? widget.frame;
    setState(
      () => _live = _DesktopWidgets._onScreen(
        Rect.fromLTWH(
          from.left,
          from.top,
          math.min(
            from.width + details.delta.dx,
            widget.room.width - from.left,
          ),
          math.min(
            from.height + details.delta.dy,
            widget.room.height - from.top,
          ),
        ),
        widget.room,
      ),
    );
  }

  void _done() {
    final live = _live;
    if (live == null) return;
    widget.shell.preferences.placeWidget(kind, live);
    setState(() => _live = null);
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

  Widget _content() => switch (kind) {
    DesktopWidgetKind.media => _MediaContent(shell: widget.shell),
    DesktopWidgetKind.clock => const _ClockContent(),
    DesktopWidgetKind.calendar => const _CalendarContent(),
    DesktopWidgetKind.battery => _BatteryContent(
      system: widget.shell.widget.system,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final frame = _live ?? widget.frame;
    final pad = kind == DesktopWidgetKind.media
        ? _WidgetCard.inset
        : _WidgetCard.padding;
    final palette = context.palette;
    return Positioned.fromRect(
      rect: frame,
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
            onPanEnd: (_) => _done(),
            onPanCancel: _done,
            onSecondaryTapUp: (details) => _menu(details.globalPosition),
            onLongPressStart: (details) => _menu(details.globalPosition),
            child: Stack(
              fit: StackFit.expand,
              children: [
                GlassPanel(
                  radius: _WidgetCard.radius,
                  blur: widget.shell.preferences.translucent,
                  child: Padding(
                    padding: EdgeInsets.all(pad),
                    // Laid out as designed, then grown or shrunk to fit.
                    child: FittedBox(
                      child: SizedBox(
                        width: _DesktopWidgets.designWidth - pad * 2,
                        child: _content(),
                      ),
                    ),
                  ),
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
                      onPanEnd: (_) => _done(),
                      onPanCancel: _done,
                      child: AnimatedOpacity(
                        opacity: _hover || _live != null ? 1 : 0,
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

/// What plays, with its controls, or that nothing does.
class _MediaContent extends StatelessWidget {
  const _MediaContent({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    final media = shell.widget.media;
    if (media == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: media,
      builder: (context, _) {
        if (media.nowPlaying == null) return const _NothingPlaying();
        final apps = {
          for (final app in shell.controller.provider.applications) app.id: app,
        };
        return MediaControl(
          media: media,
          appIcon: (app, size) => shell.icon(app, size),
          appTitle: (app) => apps[app]?.title,
        );
      },
    );
  }
}

/// The media widget while nothing plays: it keeps its place, and says so.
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

/// Builds again at the start of each [every]: the next minute, or day.
class _Ticking extends StatefulWidget {
  const _Ticking({required this.every, required this.builder});
  final Duration every;
  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  State<_Ticking> createState() => _TickingState();
}

class _TickingState extends State<_Ticking> {
  Timer? _next;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void dispose() {
    _next?.cancel();
    super.dispose();
  }

  void _schedule() {
    final now = DateTime.now();
    final step = widget.every.inMicroseconds;
    final since = now.microsecondsSinceEpoch % step;
    // Local midnight, for a day: the epoch's days are UTC ones.
    final wait = widget.every >= const Duration(days: 1)
        ? DateTime(now.year, now.month, now.day + 1).difference(now)
        : Duration(microseconds: step - since);
    _next = Timer(wait, () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, DateTime.now());
}

/// The time, large, and the date under it.
class _ClockContent extends StatelessWidget {
  const _ClockContent();

  @override
  Widget build(BuildContext context) => _Ticking(
    every: const Duration(minutes: 1),
    builder: (context, now) {
      final locale = FluffyL10n.current.toLanguageTag();
      final twentyFour = MediaQuery.alwaysUse24HourFormatOf(context);
      final time = twentyFour
          ? DateFormat.Hm(locale).format(now)
          : DateFormat.jm(locale).format(now);
      return Column(
        key: const ValueKey('clock'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: const TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w300,
              height: 1.1,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            DateFormat.MMMMEEEEd(locale).format(now),
            style: TextStyle(
              fontSize: 15,
              color: context.palette.secondaryText,
            ),
          ),
        ],
      );
    },
  );
}

/// This month, starting on the language's first day of the week, with
/// today marked.
class _CalendarContent extends StatelessWidget {
  const _CalendarContent();

  /// Each day's cell.
  static const cell = Size(40, 30);

  @override
  Widget build(BuildContext context) => _Ticking(
    every: const Duration(days: 1),
    builder: (context, now) {
      final palette = context.palette;
      final locale = FluffyL10n.current.toLanguageTag();
      final symbols = DateFormat.yMMMM(locale).dateSymbols;
      // 0 is Monday in these symbols, as DateTime's weekday 1.
      final firstWeekday = symbols.FIRSTDAYOFWEEK + 1;
      final first = DateTime(now.year, now.month);
      final days = DateTime(now.year, now.month + 1, 0).day;
      final lead = (first.weekday - firstWeekday) % 7;
      final cells = [
        for (var i = 0; i < lead; i++) null,
        for (var day = 1; day <= days; day++) day,
      ];
      Widget dayCell(int? day) => SizedBox.fromSize(
        size: cell,
        child: day == null
            ? null
            : Center(
                child: Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: day == now.day
                      ? BoxDecoration(
                          color: palette.primary,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: day == now.day
                          ? FontWeight.w700
                          : FontWeight.w400,
                      color: day == now.day ? FluffyColors.white : null,
                    ),
                  ),
                ),
              ),
      );
      return Column(
        key: const ValueKey('calendar'),
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Text(
            DateFormat.yMMMM(locale).format(now),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                SizedBox(
                  width: cell.width,
                  child: Text(
                    // Sunday first in these symbols.
                    symbols.NARROWWEEKDAYS[(firstWeekday + i) % 7],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: palette.secondaryText,
                    ),
                  ),
                ),
            ],
          ),
          for (var week = 0; week * 7 < cells.length; week++)
            Row(
              children: [
                for (final day in cells.skip(week * 7).take(7)) dayCell(day),
              ],
            ),
        ],
      );
    },
  );
}

/// The device's battery: its level, large, and whether it charges.
class _BatteryContent extends StatelessWidget {
  const _BatteryContent({required this.system});
  final SystemStatus? system;

  @override
  Widget build(BuildContext context) {
    final system = this.system;
    if (system == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: system,
      builder: (context, _) {
        final battery = system.battery;
        if (battery == null) return const SizedBox.shrink();
        final palette = context.palette;
        return Column(
          key: const ValueKey('battery'),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Row(
              spacing: 10,
              children: [
                Icon(batteryIcon(battery), size: 26),
                Expanded(
                  child: Text(
                    battery.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: palette.secondaryText,
                    ),
                  ),
                ),
                Text(
                  shellL10n().batteryLevel(battery.level),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            DesktopProgressBar(value: battery.level / 100, height: 6),
          ],
        );
      },
    );
  }
}

extension on DesktopWidgetKind {
  /// Its size until the person resizes it: its content's own.
  Size get size => switch (this) {
    DesktopWidgetKind.media => const Size(340, 96),
    DesktopWidgetKind.clock => const Size(260, 120),
    DesktopWidgetKind.calendar => const Size(300, 260),
    DesktopWidgetKind.battery => const Size(260, 90),
  };

  IconData get icon => switch (this) {
    DesktopWidgetKind.media => LucideIcons.music,
    DesktopWidgetKind.clock => LucideIcons.clock,
    DesktopWidgetKind.calendar => LucideIcons.calendarDays,
    DesktopWidgetKind.battery => LucideIcons.batteryMedium,
  };
}
