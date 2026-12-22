import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../browser/browser_tab.dart';
import '../browser/file_browser.dart';
import '../browser/shortcuts.dart';
import '../common/formatting.dart';
import '../l10n.dart';
import 'tab_chip.dart';
import '../browser/file_keys.dart';
import 'tab_titles.dart';

class TabStrip extends StatefulWidget {
  const TabStrip({super.key, required this.state});

  final FileBrowserState state;

  @override
  State<TabStrip> createState() => _TabStripState();
}

class _TabStripState extends State<TabStrip> with TickerProviderStateMixin {
  final _scroll = ScrollController();
  final _keys = <BrowserTab, GlobalKey>{};
  final _ghostKey = GlobalKey(debugLabel: 'Dragged tab');
  BrowserTab? _shown;

  // While tabs move, the surface behind them follows every frame.
  late final _ticker = createTicker((_) => widget.state.surface.moved());
  Timer? _stopTicker;

  // A tab dragged along the strip: where each tab was when the drag began,
  // in the strip's scrolled coordinates.
  int? _from;
  int _to = 0;
  double _dx = 0;
  List<double> _lefts = const [];
  List<double> _widths = const [];
  late final _settle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 160),
  );

  /// Restarts the slides, so tabs land in their new places without moving.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(widget.state.surface.moved);
  }

  @override
  void dispose() {
    _stopTicker?.cancel();
    _ticker.dispose();
    _settle.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _reveal(BrowserTab tab) {
    if (_shown == tab) {
      return;
    }
    _shown = tab;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _keys[tab]?.currentContext;
      if (context == null || !mounted) {
        return;
      }
      unawaited(
        Scrollable.ensureVisible(
          context,
          alignment: .5,
          duration: const Duration(milliseconds: 200),
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        ),
      );
    });
  }

  void _animate() {
    _stopTicker?.cancel();
    if (!_ticker.isActive) {
      unawaited(_ticker.start());
    }
  }

  void _stopSoon() {
    _stopTicker?.cancel();
    // Outlasts the other tabs' slides.
    _stopTicker = Timer(const Duration(milliseconds: 300), () {
      if (_ticker.isActive) {
        _ticker.stop();
      }
      widget.state.surface.moved();
    });
  }

  void _startDrag(int index) {
    final viewport = widget.state.surface.viewportKey.currentContext
        ?.findRenderObject();
    if (viewport is! RenderBox || _settle.isAnimating) {
      return;
    }
    final lefts = <double>[];
    final widths = <double>[];
    for (final tab in widget.state.tabs) {
      final box = _keys[tab]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) {
        return;
      }
      lefts.add(
        box.localToGlobal(Offset.zero, ancestor: viewport).dx + _scroll.offset,
      );
      widths.add(box.size.width);
    }
    _animate();
    setState(() {
      _from = index;
      _to = index;
      _dx = 0;
      _lefts = lefts;
      _widths = widths;
    });
  }

  void _dragTo(double dx) {
    final from = _from;
    if (from == null || _settle.isAnimating) {
      return;
    }
    final last = _lefts.length - 1;
    final clamped = dx.clamp(
      -_lefts[from],
      _lefts[last] + _widths[last] - _lefts[from] - _widths[from],
    );
    final center = _lefts[from] + _widths[from] / 2 + clamped;
    var to = from;
    for (var j = from + 1; j <= last; j++) {
      if (center > _lefts[j] + _widths[j] / 2) {
        to = j;
      }
    }
    for (var j = from - 1; j >= 0; j--) {
      if (center < _lefts[j] + _widths[j] / 2) {
        to = j;
      }
    }
    setState(() {
      _dx = clamped;
      _to = to;
    });
  }

  /// Slides the dragged tab into its place, then moves it there.
  void _endDrag() {
    final from = _from;
    if (from == null || _settle.isAnimating) {
      return;
    }
    final to = _to;
    final target = switch (to.compareTo(from)) {
      > 0 => _lefts[to] + _widths[to] - _widths[from] - _lefts[from],
      < 0 => _lefts[to] - _lefts[from],
      _ => 0.0,
    };
    final start = _dx;
    void step() => setState(
      () => _dx =
          start +
          (target - start) * Curves.easeOutCubic.transform(_settle.value),
    );
    _settle
      ..reset()
      ..addListener(step);
    unawaited(
      _settle.forward().whenComplete(() {
        _settle.removeListener(step);
        if (!mounted) {
          return;
        }
        setState(() {
          _from = null;
          _generation++;
        });
        widget.state.moveTab(from, to);
        _stopSoon();
      }),
    );
  }

  /// How far tab [index] slides aside for the dragged one.
  double _shift(int index) {
    final from = _from;
    if (from == null) {
      return 0;
    }
    if (index > from && index <= _to) {
      return -_widths[from];
    }
    if (index < from && index >= _to) {
      return _widths[from];
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final tabs = state.tabs;
    final palette = context.palette;
    final titles = tabTitles(tabs);
    _keys.removeWhere((tab, _) => !tabs.contains(tab));
    _reveal(tabs[state.activeIndex]);
    final from = _from;
    final active = tabs[state.activeIndex];
    state.surface.activeKey = from != null && tabs[from] == active
        ? _ghostKey
        : _keys.putIfAbsent(active, GlobalKey.new);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      state.surface.moved();
    });
    return Container(
      height: grownForText(context, 40),
      padding: const EdgeInsets.fromLTRB(0, 5, 6, 0),
      child: LayoutBuilder(
        builder: (context, box) {
          final narrow = box.maxWidth < 400;
          Widget chip(int index, {bool ghost = false}) => TabChip(
            key: ghost
                ? _ghostKey
                : _keys.putIfAbsent(tabs[index], GlobalKey.new),
            state: state,
            tab: tabs[index],
            index: index,
            title: titles[index],
            active: index == state.activeIndex,
            closable: !narrow || index == state.activeIndex,
            ghost: ghost,
            hidden: !ghost && index == from,
            dragging: from != null,
            onDragStart: () => _startDrag(index),
            onDrag: _dragTo,
            onDragEnd: _endDrag,
          );
          final list = ListView.builder(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            itemBuilder: (context, index) => TweenAnimationBuilder<double>(
              key: ValueKey(_generation),
              tween: Tween(end: _shift(index)),
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              builder: (context, shift, child) =>
                  Transform.translate(offset: Offset(shift, 0), child: child),
              child: chip(index),
            ),
          );
          return Row(
            children: [
              Expanded(
                child: Listener(
                  onPointerSignal: (event) {
                    // A vertical wheel scrolls the strip sideways.
                    if (event is PointerScrollEvent && _scroll.hasClients) {
                      final position = _scroll.position;
                      _scroll.jumpTo(
                        (position.pixels +
                                event.scrollDelta.dy +
                                event.scrollDelta.dx)
                            .clamp(0, position.maxScrollExtent),
                      );
                    }
                  },
                  child: Stack(
                    key: state.surface.viewportKey,
                    clipBehavior: Clip.hardEdge,
                    children: [
                      // Cut clean at the edges: no fade over a tab.
                      Positioned.fill(child: list),
                      if (from != null)
                        Positioned(
                          left: _lefts[from] - _scroll.offset + _dx,
                          top: 0,
                          bottom: 0,
                          width: _widths[from],
                          child: IgnorePointer(child: chip(from, ghost: true)),
                        ),
                    ],
                  ),
                ),
              ),
              DesktopIconButton(
                label: state.withShortcut(
                  context.filesL10n.filesNewTab,
                  FileShortcuts.newTab,
                ),
                icon: LucideIcons.plus,
                color: palette.secondaryText,
                size: 30,
                onPressed: () => state.openTab(state.tab!.place),
              ),
            ],
          );
        },
      ),
    );
  }
}
