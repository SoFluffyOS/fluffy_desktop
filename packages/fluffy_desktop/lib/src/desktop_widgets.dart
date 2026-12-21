part of '../fluffy_desktop.dart';

/// The widgets on the wallpaper, under the windows, added from Widgets in
/// the wallpaper's menu. Each corner stacks its own: down from a top
/// corner, up from a bottom one. Drag one to another corner; right-click
/// it to remove it.
class _DesktopWidgets extends StatelessWidget {
  const _DesktopWidgets({required this.shell});
  final _DesktopState shell;

  /// Every widget's width, the room kept from the wallpaper's edges, and
  /// the gap between widgets in one corner.
  static const width = 340.0, margin = 16.0, gap = 12.0;

  /// The kinds this desktop can show: media needs a player, the battery a
  /// device with one.
  static List<DesktopWidgetKind> available(_DesktopState shell) => [
    if (shell.widget.media != null) DesktopWidgetKind.media,
    DesktopWidgetKind.clock,
    DesktopWidgetKind.calendar,
    if (shell.widget.system?.battery != null) DesktopWidgetKind.battery,
  ];

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: shell.preferences,
    builder: (context, _) {
      final kinds = available(shell);
      final widgets = [
        for (final widget in shell.preferences.desktopWidgets)
          if (kinds.contains(widget.kind)) widget,
      ];
      return DragTarget<DesktopWidgetKind>(
        onAcceptWithDetails: (details) {
          final box = context.findRenderObject();
          if (box is! RenderBox || !box.hasSize) return;
          final size = box.size;
          final at = box.globalToLocal(
            details.offset + const Offset(width / 2, 40),
          );
          shell.preferences.moveWidget(
            details.data,
            DesktopCorner.nearest(
              Alignment(
                at.dx / size.width * 2 - 1,
                at.dy / size.height * 2 - 1,
              ),
            ),
          );
        },
        builder: (context, _, _) => Stack(
          children: [
            for (final corner in DesktopCorner.values)
              if (widgets.any((widget) => widget.corner == corner))
                Positioned.fill(
                  child: Align(
                    alignment: corner.alignment,
                    child: Padding(
                      padding: const EdgeInsets.all(margin),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: gap,
                        verticalDirection: corner.alignment.y > 0
                            ? VerticalDirection.up
                            : VerticalDirection.down,
                        children: [
                          for (final widget in widgets)
                            if (widget.corner == corner)
                              _WidgetCard(
                                key: ValueKey(widget.kind),
                                shell: shell,
                                kind: widget.kind,
                              ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      );
    },
  );
}

/// One widget on glass, which can be dragged to another corner and
/// removed from its menu.
class _WidgetCard extends StatelessWidget {
  const _WidgetCard({super.key, required this.shell, required this.kind});
  final _DesktopState shell;
  final DesktopWidgetKind kind;

  /// The glass around a card that has its own well, such as the media
  /// controls', and around the others' content.
  static const inset = 6.0, padding = 16.0;

  /// The glass's corners: the media card's, plus the glass around it.
  static const radius = MediaControl.radius + inset;

  void _menu(BuildContext context, Offset point) => unawaited(
    _showChoices(context, shell, point, kind.label, [
      _choice(
        desktopL10n().widgetRemove,
        LucideIcons.x,
        () => shell.preferences.removeWidget(kind),
      ),
    ]),
  );

  Widget _content() => switch (kind) {
    DesktopWidgetKind.media => _MediaContent(shell: shell),
    DesktopWidgetKind.clock => const _ClockContent(),
    DesktopWidgetKind.calendar => const _CalendarContent(),
    DesktopWidgetKind.battery => _BatteryContent(system: shell.widget.system),
  };

  @override
  Widget build(BuildContext context) {
    final card = SizedBox(
      width: _DesktopWidgets.width,
      child: GlassPanel(
        radius: radius,
        blur: shell.preferences.translucent,
        child: Padding(
          padding: EdgeInsets.all(
            kind == DesktopWidgetKind.media ? inset : padding,
          ),
          child: _content(),
        ),
      ),
    );
    return Semantics(
      container: true,
      label: kind.label,
      child: GestureDetector(
        key: ValueKey('widget ${kind.name}'),
        onSecondaryTapUp: (details) => _menu(context, details.globalPosition),
        onLongPressStart: (details) => _menu(context, details.globalPosition),
        child: Draggable<DesktopWidgetKind>(
          data: kind,
          feedback: Opacity(opacity: .85, child: card),
          childWhenDragging: Opacity(opacity: .35, child: card),
          child: card,
        ),
      ),
    );
  }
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
  IconData get icon => switch (this) {
    DesktopWidgetKind.media => LucideIcons.music,
    DesktopWidgetKind.clock => LucideIcons.clock,
    DesktopWidgetKind.calendar => LucideIcons.calendarDays,
    DesktopWidgetKind.battery => LucideIcons.batteryMedium,
  };
}
