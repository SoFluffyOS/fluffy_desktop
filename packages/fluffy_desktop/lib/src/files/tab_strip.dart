part of 'file_browser.dart';

/// Titles for tabs, with the parent folder added where names repeat.
List<String> _tabTitles(List<_FileTab> tabs) {
  final titles = [for (final tab in tabs) tab.title];
  final counts = <String, int>{};
  for (final title in titles) {
    counts[title] = (counts[title] ?? 0) + 1;
  }
  return [
    for (var i = 0; i < tabs.length; i++)
      if ((counts[titles[i]] ?? 0) > 1 && tabs[i].trail.length > 1)
        '${titles[i]} — ${tabs[i].trail[tabs[i].trail.length - 2].name}'
      else if ((counts[titles[i]] ?? 0) > 1 && tabs[i].place.trash)
        '${titles[i]} — ${tabs[i].source.label}'
      else
        titles[i],
  ];
}

class _TabStrip extends StatefulWidget {
  const _TabStrip({required this.state});

  final _DesktopFileBrowserState state;

  @override
  State<_TabStrip> createState() => _TabStripState();
}

class _TabStripState extends State<_TabStrip> {
  final _scroll = ScrollController();
  final _keys = <_FileTab, GlobalKey>{};
  _FileTab? _shown;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _reveal(_FileTab tab) {
    if (_shown == tab) return;
    _shown = tab;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _keys[tab]?.currentContext;
      if (context == null || !mounted) return;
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

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final tabs = state._tabs;
    final palette = context.palette;
    final titles = _tabTitles(tabs);
    _keys.removeWhere((tab, _) => !tabs.contains(tab));
    _reveal(tabs[state._active]);
    return Container(
      height: _grown(context, 40),
      color: palette.titleBar.withValues(alpha: .5),
      padding: const EdgeInsets.fromLTRB(6, 5, 6, 0),
      child: LayoutBuilder(
        builder: (context, box) {
          final narrow = box.maxWidth < 400;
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
                  child: ShaderMask(
                    shaderCallback: (rect) => const LinearGradient(
                      colors: [
                        Color(0x00FFFFFF),
                        Color(0xFFFFFFFF),
                        Color(0xFFFFFFFF),
                        Color(0x00FFFFFF),
                      ],
                      stops: [0, .03, .97, 1],
                    ).createShader(rect),
                    blendMode: BlendMode.dstIn,
                    child: ListView.builder(
                      controller: _scroll,
                      scrollDirection: Axis.horizontal,
                      itemCount: tabs.length,
                      itemBuilder: (context, index) {
                        final tab = tabs[index];
                        return _TabChip(
                          key: _keys.putIfAbsent(tab, GlobalKey.new),
                          state: state,
                          tab: tab,
                          index: index,
                          title: titles[index],
                          active: index == state._active,
                          closable: !narrow || index == state._active,
                        );
                      },
                    ),
                  ),
                ),
              ),
              DesktopIconButton(
                label: 'New tab (Ctrl+T)',
                icon: LucideIcons.plus,
                color: palette.secondaryText,
                size: 30,
                onPressed: () => state._open(state.tab!.place),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TabChip extends StatefulWidget {
  const _TabChip({
    super.key,
    required this.state,
    required this.tab,
    required this.index,
    required this.title,
    required this.active,
    required this.closable,
  });

  final _DesktopFileBrowserState state;
  final _FileTab tab;
  final int index;
  final String title;
  final bool active;
  final bool closable;

  @override
  State<_TabChip> createState() => _TabChipState();
}

class _TabChipState extends State<_TabChip> {
  bool _hover = false;
  bool _insertHere = false;
  Timer? _switch;

  @override
  void dispose() {
    _switch?.cancel();
    super.dispose();
  }

  void _menu(Offset position) {
    final state = widget.state;
    final tab = widget.tab;
    final tabs = state._tabs;
    final current = tab.current;
    final path = current == null ? null : tab.source.pathOf(current.id);
    unawaited(
      state.showMenu(position, [
        _Action(
          'Close',
          LucideIcons.x,
          () => state._close(tab),
          shortcut: 'Ctrl+W',
        ),
        _Action(
          'Close others',
          LucideIcons.x,
          tabs.length > 1 ? () => state._closeOthers(tab) : null,
        ),
        _Action(
          'Close tabs to the right',
          LucideIcons.x,
          widget.index < tabs.length - 1 ? () => state._closeRight(tab) : null,
        ),
        _Action('Close all', LucideIcons.x, state._closeAll),
        _Action(
          'Reopen closed tab',
          LucideIcons.undo2,
          state._closed.isEmpty ? null : state._reopen,
          shortcut: 'Ctrl+Shift+T',
          group: true,
        ),
        if (current != null && tab.trail.length > 1)
          _Action(
            state.workspace.isPinned(tab.source.id, current.id)
                ? 'Unpin from sidebar'
                : 'Pin to sidebar',
            LucideIcons.pin,
            () => state._togglePin(current),
            group: true,
          ),
        if (path != null)
          _Action(
            'Copy path',
            LucideIcons.link,
            () => state._copyPath(current!),
          ),
      ], 'Tab'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final state = widget.state;
    final tab = widget.tab;
    final active = widget.active;
    final path = tab.current == null
        ? null
        : tab.source.pathOf(tab.current!.id);
    final pointer = context.fluffyDensity == FluffyDensity.pointer;

    Widget chip = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Listener(
        onPointerDown: (event) {
          if (event.buttons == kMiddleMouseButton) state._close(tab);
        },
        child: GestureDetector(
          onSecondaryTapUp: (details) => _menu(details.globalPosition),
          onLongPressStart: pointer
              ? null
              : (details) => _menu(details.globalPosition),
          child: Semantics(
            selected: active,
            button: true,
            label:
                '${widget.title}, tab ${widget.index + 1} of ${state._tabs.length}',
            excludeSemantics: true,
            onTap: () => state._select(widget.index),
            child: FluffyTooltip(
              message: path ?? widget.title,
              child: GestureDetector(
                onTap: () => state._select(widget.index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  constraints: const BoxConstraints(
                    maxWidth: 200,
                    minWidth: 64,
                  ),
                  margin: const EdgeInsets.only(right: 4),
                  padding: EdgeInsets.only(
                    left: 10,
                    right: widget.closable ? 2 : 10,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? palette.surface
                        : _hover
                        ? palette.well
                        : null,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(9),
                    ),
                    border: active
                        ? Border(
                            top: BorderSide(
                              color: palette.primary.withValues(alpha: .7),
                              width: 2,
                            ),
                          )
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_insertHere)
                        Container(
                          width: 2,
                          height: 18,
                          color: palette.primary,
                          margin: const EdgeInsets.only(right: 6),
                        ),
                      Icon(
                        tab.place.trash
                            ? LucideIcons.trash2
                            : LucideIcons.folder,
                        size: 14,
                        color: active ? palette.primary : palette.secondaryText,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          widget.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: active
                                ? palette.onSurface
                                : palette.secondaryText,
                          ),
                        ),
                      ),
                      if (widget.closable)
                        DesktopIconButton(
                          label: 'Close tab',
                          icon: LucideIcons.x,
                          size: 24,
                          color: _hover || active
                              ? palette.onSurface
                              : palette.secondaryText.withValues(alpha: .6),
                          onPressed: () => state._close(tab),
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

    final face = chip;
    chip = DragTarget<Object>(
      onWillAcceptWithDetails: (details) {
        final data = details.data;
        if (data is _FileTab) {
          if (data == tab) return false;
          setState(() => _insertHere = true);
          return true;
        }
        if (data is _DraggedFiles && !tab.place.trash) {
          // Hovering files over a tab switches to it.
          _switch?.cancel();
          _switch = Timer(const Duration(milliseconds: 600), () {
            if (mounted) state._select(state._tabs.indexOf(tab));
          });
          return true;
        }
        return false;
      },
      onLeave: (_) {
        _switch?.cancel();
        setState(() => _insertHere = false);
      },
      onAcceptWithDetails: (details) {
        _switch?.cancel();
        setState(() => _insertHere = false);
        final data = details.data;
        if (data is _FileTab) {
          state._moveTab(state._tabs.indexOf(data), state._tabs.indexOf(tab));
        } else if (data is _DraggedFiles) {
          state._drop(
            data.items,
            tab.source,
            tab.place.folder,
            tab.title,
            copy: data.copy,
          );
        }
      },
      builder: (context, _, _) => face,
    );

    if (!pointer) return chip;
    return _SlopDraggable<Object>(
      data: tab,
      axis: Axis.horizontal,
      feedback: _DragFeedback(label: widget.title, icon: LucideIcons.folder),
      childWhenDragging: Opacity(opacity: .4, child: chip),
      child: chip,
    );
  }
}

/// On a phone: the sidebar button, the folder title and a tab button that
/// shows the count and lists the tabs.
class _CompactBar extends StatelessWidget {
  const _CompactBar({required this.state, required this.tab});

  final _DesktopFileBrowserState state;
  final _FileTab tab;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tabs = state._tabs;
    final titles = _tabTitles(tabs);
    return Container(
      height: _grown(context, 48),
      color: palette.titleBar.withValues(alpha: .5),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          DesktopIconButton(
            label: 'Places',
            icon: LucideIcons.panelLeft,
            color: palette.onSurface,
            onPressed: () => state.update(() => state._drawer = true),
          ),
          Expanded(
            child: Text(
              titles[state._active],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          DesktopButton(
            tooltip: 'Tabs',
            semanticLabel: '${tabs.length} tabs',
            padding: const EdgeInsets.all(8),
            onPressed: () {
              final box = context.findRenderObject()! as RenderBox;
              unawaited(
                showDesktopMenu(
                  context,
                  position: box.localToGlobal(
                    Offset(box.size.width - 200, box.size.height),
                  ),
                  label: 'Tabs',
                  entries: [
                    for (var i = 0; i < tabs.length; i++)
                      MenuEntry(
                        label: titles[i],
                        icon: i == state._active
                            ? LucideIcons.check
                            : LucideIcons.folder,
                        onSelected: () => state._select(i),
                      ),
                    MenuEntry(
                      label: 'New tab',
                      icon: LucideIcons.plus,
                      startsGroup: true,
                      onSelected: () => state._open(tab.place),
                    ),
                    MenuEntry(
                      label: 'Close this tab',
                      icon: LucideIcons.x,
                      onSelected: () => state._close(tab),
                    ),
                    if (state._closed.isNotEmpty)
                      MenuEntry(
                        label: 'Reopen closed tab',
                        icon: LucideIcons.undo2,
                        onSelected: state._reopen,
                      ),
                  ],
                ),
              );
            },
            child: Container(
              constraints: const BoxConstraints(minWidth: 26),
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: palette.onSurface, width: 1.6),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                '${tabs.length}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
