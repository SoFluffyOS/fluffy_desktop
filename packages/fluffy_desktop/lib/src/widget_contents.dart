part of '../fluffy_desktop.dart';

/// Builds again at the start of each [every]: the next minute, or the next
/// day at local midnight.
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
    final wait = widget.every >= const Duration(days: 1)
        ? DateTime(now.year, now.month, now.day + 1).difference(now)
        : Duration(
            microseconds:
                widget.every.inMicroseconds -
                now.microsecondsSinceEpoch % widget.every.inMicroseconds,
          );
    _next = Timer(wait, () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, DateTime.now());
}

/// The time, as large as its cells allow, with the date under it when
/// there's room: on two lines when the widget is tall.
class _ClockWidget extends StatelessWidget {
  const _ClockWidget();

  @override
  Widget build(BuildContext context) => _Ticking(
    every: const Duration(minutes: 1),
    builder: (context, now) => LayoutBuilder(
      builder: (context, box) {
        final locale = FluffyL10n.current.toLanguageTag();
        final twentyFour = MediaQuery.alwaysUse24HourFormatOf(context);
        final time = twentyFour
            ? DateFormat.Hm(locale).format(now)
            : DateFormat.jm(locale).format(now);
        final muted = TextStyle(
          color: context.palette.secondaryText,
          fontSize: box.maxHeight > 140 ? 15 : 12,
        );
        final tall = box.maxHeight > 140;
        final dated = box.maxHeight > 56;
        return Column(
          key: const ValueKey('clock'),
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  time,
                  style: TextStyle(
                    // The time fills the widget, up to what reads well.
                    fontSize: math.min(box.maxHeight * (dated ? .48 : .8), 96),
                    fontWeight: FontWeight.w300,
                    height: 1.05,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
            if (tall) ...[
              Text(DateFormat.EEEE(locale).format(now), style: muted),
              Text(DateFormat.MMMMd(locale).format(now), style: muted),
            ] else if (dated)
              Text(
                DateFormat.MMMEd(locale).format(now),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: muted,
              ),
          ],
        );
      },
    ),
  );
}

/// Today, or this month, as its cells allow: today alone when small, today
/// beside the month when wide, and the month with its name when large.
class _CalendarWidget extends StatelessWidget {
  const _CalendarWidget();

  @override
  Widget build(BuildContext context) => _Ticking(
    every: const Duration(days: 1),
    builder: (context, now) => LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth, height = box.maxHeight;
        if (width < 200 || height < 140) {
          return _Today(now: now, size: Size(width, height));
        }
        if (width > height * 1.6) {
          return Row(
            key: const ValueKey('calendar'),
            spacing: 12,
            children: [
              SizedBox(
                width: math.min(110, width * .3),
                child: _Today(now: now, size: Size(110, height)),
              ),
              Expanded(child: _Month(now: now, titled: false)),
            ],
          );
        }
        return _Month(key: const ValueKey('calendar'), now: now, titled: true);
      },
    ),
  );
}

/// Today: its weekday, its day large, and the month.
class _Today extends StatelessWidget {
  const _Today({required this.now, required this.size});
  final DateTime now;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final locale = FluffyL10n.current.toLanguageTag();
    final palette = context.palette;
    return Column(
      key: const ValueKey('today'),
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat.EEEE(locale).format(now).toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: .6,
            color: palette.error,
          ),
        ),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              '${now.day}',
              style: TextStyle(
                fontSize: math.min(size.height * .5, 64),
                fontWeight: FontWeight.w300,
                height: 1.05,
              ),
            ),
          ),
        ),
        Text(
          DateFormat.MMMM(locale).format(now),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: palette.secondaryText),
        ),
      ],
    );
  }
}

/// This month's days in weeks from the language's first day, today
/// marked, filling the room it has.
class _Month extends StatelessWidget {
  const _Month({super.key, required this.now, required this.titled});
  final DateTime now;
  final bool titled;

  @override
  Widget build(BuildContext context) {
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
    final weeks = (cells.length / 7).ceil();
    return LayoutBuilder(
      builder: (context, box) {
        final title = titled ? 22.0 : 0.0;
        final rowHeight = (box.maxHeight - title) / (weeks + 1);
        final font = math.min(14.0, rowHeight * .5);
        final mark = math.min(rowHeight, box.maxWidth / 7) * .9;
        Widget day(int? day) => Expanded(
          child: day == null
              ? const SizedBox.shrink()
              : Center(
                  child: Container(
                    width: mark,
                    height: mark,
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
                        fontSize: font,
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titled)
              SizedBox(
                height: title,
                child: Text(
                  DateFormat.yMMMM(locale).format(now),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            SizedBox(
              height: rowHeight,
              child: Row(
                children: [
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: Center(
                        child: Text(
                          // Sunday first in these symbols.
                          symbols.NARROWWEEKDAYS[(firstWeekday + i) % 7],
                          style: TextStyle(
                            fontSize: font * .85,
                            fontWeight: FontWeight.w600,
                            color: palette.secondaryText,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            for (var week = 0; week < weeks; week++)
              SizedBox(
                height: rowHeight,
                child: Row(
                  children: [
                    for (final cell in cells.skip(week * 7).take(7)) day(cell),
                    for (
                      var i = cells.skip(week * 7).take(7).length;
                      i < 7;
                      i++
                    )
                      const Spacer(),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// The device's battery: a ring round its level when small, its level with
/// a bar when wider, and the level large when tall.
class _BatteryWidget extends StatelessWidget {
  const _BatteryWidget({required this.system});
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
        final low = battery.level < 20 && !battery.charging;
        final color = low ? palette.error : palette.primary;
        return LayoutBuilder(
          builder: (context, box) {
            // Small or squarish: the ring; wide: the level beside a bar.
            if (box.maxWidth < 120 || box.maxWidth < box.maxHeight * 1.3) {
              return Center(
                key: const ValueKey('battery'),
                child: _BatteryRing(battery: battery, color: color),
              );
            }
            return Column(
              key: const ValueKey('battery'),
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Icon(batteryIcon(battery), size: 22),
                    Expanded(
                      child: Text(
                        battery.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.secondaryText,
                        ),
                      ),
                    ),
                    Text(
                      shellL10n().batteryLevel(battery.level),
                      style: TextStyle(
                        fontSize: box.maxHeight > 140 && box.maxWidth > 240
                            ? 34
                            : 20,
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
      },
    );
  }
}

/// A ring round the battery's level, with the level and a bolt while it
/// charges inside.
class _BatteryRing extends StatelessWidget {
  const _BatteryRing({required this.battery, required this.color});
  final BatteryStatus battery;
  final Color color;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1,
    child: CustomPaint(
      painter: _RingPainter(
        value: battery.level / 100,
        color: color,
        track: context.palette.onSurface.withValues(alpha: .14),
      ),
      // Its text grows with the ring.
      child: LayoutBuilder(
        builder: (context, box) {
          final across = math.min(box.maxWidth, box.maxHeight);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (battery.charging) Icon(LucideIcons.zap, size: across * .16),
                Text(
                  '${battery.level}',
                  style: TextStyle(
                    fontSize: across * .26,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.value, required this.color, required this.track});
  final double value;
  final Color color, track;

  static const stroke = 6.0;

  @override
  void paint(Canvas canvas, Size size) {
    final circle = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(circle, 0, math.pi * 2, false, paint..color = track);
    canvas.drawArc(
      circle,
      -math.pi / 2,
      math.pi * 2 * value.clamp(0, 1),
      false,
      paint..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}

/// What plays, over its cover blurred across the whole widget: one row of
/// cover, title and buttons when short; the cover over the title and
/// buttons when narrow; and the cover beside everything, with a position
/// bar to drag, when large.
class _MediaWidget extends StatelessWidget {
  const _MediaWidget({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) {
    final provider = shell.widget.media;
    if (provider == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        final media = provider.nowPlaying;
        if (media == null) return const _NothingPlaying();
        final artwork = media.artwork;
        final hasArt = artwork != null && artwork.isNotEmpty;
        return Stack(
          fit: StackFit.expand,
          children: [
            if (hasArt) ...[
              // The cover, blurred into glass behind everything.
              ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 28, sigmaY: 28),
                child: Image.memory(
                  artwork,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  excludeFromSemantics: true,
                  opacity: const AlwaysStoppedAnimation(.85),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      FluffyColors.black.withValues(alpha: .18),
                      FluffyColors.black.withValues(alpha: .42),
                    ],
                  ),
                ),
              ),
            ],
            _Padded(
              child: DefaultTextStyle.merge(
                style: TextStyle(color: hasArt ? FluffyColors.white : null),
                child: IconTheme.merge(
                  data: IconThemeData(
                    color: hasArt ? FluffyColors.white : null,
                  ),
                  child: LayoutBuilder(
                    builder: (context, box) =>
                        _mediaLayout(context, provider, media, box.biggest),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _mediaLayout(
    BuildContext context,
    MediaProvider provider,
    DesktopMedia media,
    Size size,
  ) {
    final apps = {
      for (final app in shell.controller.provider.applications) app.id: app,
    };
    final title = media.title.isEmpty
        ? shellL10n().mediaUnknownTitle
        : media.title;
    final from = [
      ?media.artist,
      ?(apps[media.app]?.title ?? media.appName),
    ].where((part) => part.isNotEmpty).join(' · ');
    final titles = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: size.height > 140 ? 16 : 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (from.isNotEmpty)
          Opacity(
            opacity: .75,
            child: Text(
              from,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
      ],
    );
    final hasPosition = (media.duration ?? Duration.zero) > Duration.zero;
    // One cell: the cover, with play or pause over it.
    if (size.width < 120) {
      return Stack(
        key: const ValueKey('media tiny'),
        alignment: Alignment.center,
        children: [
          _Cover(media: media, size: math.min(size.width, size.height)),
          DecoratedBox(
            decoration: BoxDecoration(
              color: FluffyColors.black.withValues(alpha: .35),
              shape: BoxShape.circle,
            ),
            child: IconTheme.merge(
              data: const IconThemeData(color: FluffyColors.white),
              child: _MediaButtons(
                media: media,
                provider: provider,
                previous: false,
                next: false,
              ),
            ),
          ),
        ],
      );
    }
    // Short: one row.
    if (size.height < 110) {
      return Row(
        key: const ValueKey('media short'),
        spacing: 10,
        children: [
          _Cover(media: media, size: size.height),
          Expanded(child: titles),
          _MediaButtons(
            media: media,
            provider: provider,
            previous: size.width > 300,
            next: size.width > 200,
          ),
        ],
      );
    }
    // Narrow: the cover over the title and the buttons. Side by side needs
    // room beside the cover for the titles and three buttons.
    if (size.width - size.height < 150) {
      return Column(
        key: const ValueKey('media narrow'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // As large as the titles, bar and buttons under it leave room.
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) => Center(
                child: _Cover(
                  media: media,
                  size: math.max(0, math.min(box.maxWidth, box.maxHeight - 8)),
                ),
              ),
            ),
          ),
          titles,
          if (hasPosition && size.height > 170)
            _SeekBar(media: media, provider: provider),
          Align(
            alignment: Alignment.center,
            child: _MediaButtons(media: media, provider: provider),
          ),
        ],
      );
    }
    // Large: the cover beside everything.
    return Row(
      key: const ValueKey('media large'),
      spacing: 14,
      children: [
        _Cover(media: media, size: size.height),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              titles,
              Column(
                children: [
                  if (hasPosition) _SeekBar(media: media, provider: provider),
                  _MediaButtons(media: media, provider: provider),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The cover, sharp, its corners nested in the widget's.
class _Cover extends StatelessWidget {
  const _Cover({required this.media, required this.size});
  final DesktopMedia media;
  final double size;

  @override
  Widget build(BuildContext context) {
    final artwork = media.artwork;
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(_WidgetCard.radius - _Padded.padding),
      child: SizedBox.square(
        dimension: size,
        child: artwork == null || artwork.isEmpty
            ? ColoredBox(
                color: context.palette.well,
                child: Icon(
                  LucideIcons.music,
                  size: size * .4,
                  color: context.palette.secondaryText,
                ),
              )
            : Image.memory(
                artwork,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                excludeFromSemantics: true,
              ),
      ),
    );
  }
}

/// Previous, when there's room, play or pause, and next.
class _MediaButtons extends StatelessWidget {
  const _MediaButtons({
    required this.media,
    required this.provider,
    this.previous = true,
    this.next = true,
  });
  final DesktopMedia media;
  final MediaProvider provider;
  final bool previous, next;

  @override
  Widget build(BuildContext context) {
    final color = IconTheme.of(context).color;
    Widget button(String label, IconData icon, VoidCallback? onPressed) =>
        DesktopIconButton(
          label: label,
          icon: icon,
          size: 34,
          iconSize: 18,
          color: color,
          onPressed: onPressed,
        );
    final playing = media.playing;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: [
        if (previous)
          button(
            shellL10n().mediaPrevious,
            LucideIcons.skipBack,
            media.can(MediaCommand.previous) ? provider.previous : null,
          ),
        button(
          playing ? shellL10n().mediaPause : shellL10n().mediaPlay,
          playing ? LucideIcons.pause : LucideIcons.play,
          media.can(playing ? MediaCommand.pause : MediaCommand.play)
              ? (playing ? provider.pause : provider.play)
              : null,
        ),
        if (next)
          button(
            shellL10n().mediaNext,
            LucideIcons.skipForward,
            media.can(MediaCommand.next) ? provider.next : null,
          ),
      ],
    );
  }
}

/// Where the player is. Pressed or dragged, it seeks: a drag that starts
/// on it seeks, rather than moving the widget.
class _SeekBar extends StatefulWidget {
  const _SeekBar({required this.media, required this.provider});
  final DesktopMedia media;
  final MediaProvider provider;

  @override
  State<_SeekBar> createState() => _SeekBarState();
}

class _SeekBarState extends State<_SeekBar> {
  Timer? _tick;

  /// Where a drag holds it, from 0 to 1.
  double? _held;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.media.playing && _held == null) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  Duration get _duration => widget.media.duration ?? Duration.zero;

  double _fractionAt(double x, double width) =>
      (x / math.max(1, width)).clamp(0.0, 1.0);

  void _seek(double fraction) {
    if (!widget.media.can(MediaCommand.seek)) return;
    widget.provider.seek(_duration * fraction);
  }

  @override
  Widget build(BuildContext context) {
    final position = widget.media.positionNow(DateTime.now()) ?? Duration.zero;
    final shown =
        _held ??
        position.inMilliseconds / math.max(1, _duration.inMilliseconds);
    return LayoutBuilder(
      builder: (context, box) => GestureDetector(
        key: const ValueKey('media seek'),
        behavior: HitTestBehavior.opaque,
        onTapUp: (details) =>
            _seek(_fractionAt(details.localPosition.dx, box.maxWidth)),
        onHorizontalDragStart: (details) => setState(
          () => _held = _fractionAt(details.localPosition.dx, box.maxWidth),
        ),
        onHorizontalDragUpdate: (details) => setState(
          () => _held = _fractionAt(details.localPosition.dx, box.maxWidth),
        ),
        onHorizontalDragEnd: (_) {
          if (_held case final held?) _seek(held);
          setState(() => _held = null);
        },
        onHorizontalDragCancel: () => setState(() => _held = null),
        child: Semantics(
          slider: true,
          label: shellL10n().mediaPositionLabel,
          child: SizedBox(
            height: 18,
            child: Center(
              child: DesktopProgressBar(
                value: shown.clamp(0.0, 1.0),
                height: _held == null ? 4 : 6,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The media widget while nothing plays: it keeps its place, and says so.
class _NothingPlaying extends StatelessWidget {
  const _NothingPlaying();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return _Padded(
      child: LayoutBuilder(
        builder: (context, box) => Row(
          key: const ValueKey('nothing playing'),
          spacing: 10,
          children: [
            Icon(LucideIcons.music, size: 22, color: palette.secondaryText),
            if (box.maxWidth > 100)
              Expanded(
                child: Text(
                  desktopL10n().widgetNothingPlaying,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: palette.secondaryText),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
