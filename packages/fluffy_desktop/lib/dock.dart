part of 'fluffy_desktop.dart';

class _Dock extends StatelessWidget {
  const _Dock({required this.shell});
  final _DesktopState shell;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _build);

  Widget _build(BuildContext context, BoxConstraints box) {
    final compact = box.maxWidth < 530;
    final colors = Theme.of(context).colorScheme;
    final canHide = shell.hideDock && !shell._launcher;
    final showClock = shell.widget.showClock && shell.preferences.showClock;
    final applications = shell.available
        ? shell.controller.provider.applications.toList()
        : <Application>[];
    final windows = <AppId, List<DesktopWindow>>{};
    for (final window in shell.controller.windows) {
      (windows[window.app.id] ??= []).add(window);
    }
    for (final group in windows.values) {
      group.sort((a, b) => a.id.value.compareTo(b.id.value));
    }
    final pinned = applications
        .where((a) => shell.preferences.isPinned(a.id))
        .toList();
    final running = applications
        .where(
          (a) => !shell.preferences.isPinned(a.id) && windows.containsKey(a.id),
        )
        .toList();
    List<Widget> icons(Iterable<Application> apps) => [
      for (final app in apps)
        if (!windows.containsKey(app.id))
          _DockIcon(shell: shell, app: app, compact: compact)
        else
          for (final window in windows[app.id]!)
            _DockIcon(
              key: ObjectKey(window),
              shell: shell,
              app: app,
              window: window,
              compact: compact,
              multiple: windows[app.id]!.length > 1,
            ),
    ];
    const divider = VerticalDivider(width: 14, indent: 16, endIndent: 16);

    final width = math.max(1.0, box.maxWidth - 16);
    final showTime = showClock && width >= (canHide ? 420 : 332);
    final tray = shell.widget.systemTrayBuilder?.call(context);
    final maxTrayWidth = compact
        ? (width - 232).clamp(96.0, 144.0)
        : width * .37;
    final traySlot = tray == null
        ? null
        : ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxTrayWidth),
            child: FittedBox(fit: BoxFit.scaleDown, child: tray),
          );
    final time = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 100),
      child: _Clock(compact: compact),
    );
    // The icon lane scrolls on its own. The launcher and tray never scroll
    // offscreen, even with many independent instances of the same app.
    final minimum = compact ? 290.0 : 420.0;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: math.max(width, minimum)),
          child: TapRegion(
            onTapOutside: canHide ? (_) => shell._hideDock() : null,
            child: GlassPanel(
              dock: true,
              blur: shell.preferences.translucent,
              child: SizedBox(
                height: DesktopStyle.dockHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (shell.available)
                        IconButton(
                          tooltip: 'Launcher',
                          onPressed: shell.toggleLauncher,
                          style: IconButton.styleFrom(
                            fixedSize: const Size.square(44),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            backgroundColor: shell._launcher
                                ? colors.selected
                                : colors.well,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: Icon(
                            shell._launcher
                                ? Icons.close_rounded
                                : Icons.search_rounded,
                            size: 24,
                          ),
                        ),
                      if (pinned.isNotEmpty || running.isNotEmpty) ...[
                        divider,
                        Flexible(
                          child: _HorizontalLane(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ...icons(pinned),
                                if (pinned.isNotEmpty && running.isNotEmpty)
                                  divider,
                                ...icons(running),
                              ],
                            ),
                          ),
                        ),
                      ],
                      if (shell.available && (traySlot != null || showTime))
                        divider,
                      if (traySlot != null && compact && showTime)
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(child: traySlot),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxHeight: 16),
                              child: time,
                            ),
                          ],
                        )
                      else ...[
                        ?traySlot,
                        if (showTime) time,
                      ],
                      if (canHide)
                        IconButton(
                          tooltip: 'Hide dock',
                          onPressed: shell._hideDock,
                          icon: const Icon(Icons.expand_more),
                        ),
                    ],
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

/// Also accept a conventional mouse wheel when the row is wider than its
/// viewport. Leave horizontal trackpad gestures to the scrollable itself.
class _HorizontalLane extends StatelessWidget {
  const _HorizontalLane({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Builder(
      builder: (context) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerSignal: (event) {
          if (event is! PointerScrollEvent ||
              event.scrollDelta.dx != 0 ||
              event.scrollDelta.dy == 0) {
            return;
          }
          final position = Scrollable.of(context).position;
          final delta = event.scrollDelta.dy;
          if (delta > 0
              ? position.extentAfter > 0
              : position.extentBefore > 0) {
            GestureBinding.instance.pointerSignalResolver.register(
              event,
              (_) => position.pointerScroll(delta),
            );
          }
        },
        child: child,
      ),
    ),
  );
}

class _DockIcon extends StatefulWidget {
  const _DockIcon({
    super.key,
    required this.shell,
    required this.app,
    required this.compact,
    this.window,
    this.multiple = false,
  });
  final _DesktopState shell;
  final Application app;
  final DesktopWindow? window;
  final bool compact, multiple;
  @override
  State<_DockIcon> createState() => _DockIconState();
}

class _DockIconState extends State<_DockIcon> {
  bool _selected = false;
  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    final window = widget.window;
    final app = widget.app;
    final selected = window?.active ?? false;
    final colors = Theme.of(context).colorScheme;
    final chip = widget.compact ? 44.0 : 48.0;
    final iconSize = widget.compact ? 34.0 : 40.0;
    if (selected && !_selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Scrollable.ensureVisible(context, alignment: .5);
      });
    }
    _selected = selected;

    void menu(Offset point) {
      if (window == null) {
        _appMenu(context, shell, app, point);
      } else {
        _windowMenu(context, shell, window, point, dock: true);
      }
    }

    void press() {
      if (window == null) {
        shell.launch(app.id);
      } else if (window.active && !shell._launcher) {
        shell.controller.minimize(window.id);
      } else {
        shell.selectWindow(window.id);
      }
    }

    final label = window == null
        ? 'Open ${app.title}'
        : '${app.title} · ${window.id.value}';
    // The button creates its own semantics node. Keep its name, status and
    // long-press menu on the same control for assistive technology.
    return MergeSemantics(
      child: GestureDetector(
        onSecondaryTapUp: (details) => menu(details.globalPosition),
        onLongPressStart: (details) => menu(details.globalPosition),
        child: Semantics(
          label: label,
          selected: selected,
          hint: window == null
              ? 'Launch'
              : window.minimized
              ? 'Restore'
              : window.active && !shell._launcher
              ? 'Minimize'
              : 'Activate',
          child: SizedBox(
            width: chip + 4,
            height: DesktopStyle.dockHeight,
            child: Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    fixedSize: Size.square(chip),
                    backgroundColor: selected ? colors.well : null,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  onPressed: press,
                  // Android can expose a tooltip separately from the button
                  // name. Keep this copy purely visual on every platform.
                  icon: ExcludeSemantics(
                    child: Tooltip(
                      triggerMode: TooltipTriggerMode.manual,
                      message: label,
                      child: SizedBox.square(
                        dimension: chip,
                        child: Center(child: shell.icon(app.id, iconSize)),
                      ),
                    ),
                  ),
                ),
                if (widget.multiple && window != null)
                  Positioned(
                    top: 3,
                    right: 0,
                    child: IgnorePointer(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: colors.hairline),
                        ),
                        child: Text(
                          '${window.id.value}',
                          semanticsLabel: '',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (window != null)
                  Positioned(
                    bottom: 2,
                    child: IgnorePointer(
                      child: AnimatedContainer(
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : DesktopStyle.motion,
                        width: selected ? 14 : 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: window.minimized
                              ? Colors.transparent
                              : selected
                              ? colors.primary
                              : colors.onSurface,
                          border: window.minimized
                              ? Border.all(color: colors.secondaryText)
                              : null,
                          borderRadius: BorderRadius.circular(4),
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

class _Clock extends StatefulWidget {
  const _Clock({required this.compact});
  final bool compact;

  @override
  State<_Clock> createState() => _ClockState();
}

class _ClockState extends State<_Clock> {
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (TickerMode.valuesOf(context).enabled) _schedule();
  }

  void _schedule() {
    final now = DateTime.now();
    final next = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );
    _timer = Timer(next.difference(now), () {
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final time = TimeOfDay.fromDateTime(now).format(context);
    final formats = MaterialLocalizations.of(context);
    return Tooltip(
      message: formats.formatFullDate(now),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              if (!widget.compact)
                Text(
                  formats.formatShortDate(now),
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.secondaryText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
