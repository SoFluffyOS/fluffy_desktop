part of 'file_browser.dart';

class _NavigationBar extends StatelessWidget {
  const _NavigationBar({
    required this.state,
    required this.tab,
    required this.compact,
  });

  final _DesktopFileBrowserState state;
  final _FileTab tab;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    Widget button(String label, IconData icon, VoidCallback? action) =>
        DesktopIconButton(
          label: label,
          icon: icon,
          onPressed: action,
          color: palette.secondaryText,
          size: compact ? 36 : 32,
        );
    if (state._filtering) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
        child: Row(
          children: [
            Expanded(
              child: DesktopSearch(
                controller: state._filter,
                focusNode: state._filterFocus,
                hint: 'Filter ${tab.title}',
              ),
            ),
            button('Close filter', LucideIcons.x, state._toggleFilter),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
      child: Row(
        children: [
          if (!compact)
            button(
              state._sidebar ? 'Hide sidebar' : 'Show sidebar',
              LucideIcons.panelLeft,
              () => state.update(() => state._sidebar = !state._sidebar),
            ),
          button(
            'Back (Alt+Left)',
            LucideIcons.arrowLeft,
            tab.canBack ? tab.back : null,
          ),
          if (!compact || tab.canForward)
            button(
              'Forward (Alt+Right)',
              LucideIcons.arrowRight,
              tab.canForward ? tab.forward : null,
            ),
          button(
            'Up one level (Alt+Up)',
            LucideIcons.arrowUp,
            tab.canUp ? tab.up : null,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: state._editingPath
                ? _PathField(state: state, tab: tab)
                : _Breadcrumbs(state: state, tab: tab),
          ),
          const SizedBox(width: 4),
          if (!tab.place.trash)
            button(
              'Filter this folder (Ctrl+F)',
              LucideIcons.search,
              state._toggleFilter,
            ),
        ],
      ),
    );
  }
}

class _Breadcrumbs extends StatefulWidget {
  const _Breadcrumbs({required this.state, required this.tab});

  final _DesktopFileBrowserState state;
  final _FileTab tab;

  @override
  State<_Breadcrumbs> createState() => _BreadcrumbsState();
}

class _BreadcrumbsState extends State<_Breadcrumbs> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final tab = widget.tab;
    final state = widget.state;
    final editable = !tab.place.trash && tab.source.can(FileCapability.paths);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
    });
    final segments = tab.place.trash
        ? [
            _Segment(
              label: 'Trash',
              subtitle: tab.source.label,
              icon: LucideIcons.trash2,
              onTap: null,
              last: true,
            ),
          ]
        : [
            for (var i = 0; i < tab.trail.length; i++)
              _Segment(
                label: tab.trail[i].name,
                icon: i == 0 ? _sourceIcon(tab.source) : null,
                last: i == tab.trail.length - 1,
                onTap: i == tab.trail.length - 1
                    ? (editable ? state._editPath : null)
                    : () => state._goFolder(tab.source, tab.trail[i].id),
                drop: (items, copy) => state._drop(
                  items,
                  tab.source,
                  tab.trail[i].id,
                  tab.trail[i].name,
                  copy: copy,
                ),
              ),
          ];
    return GestureDetector(
      onTap: editable ? state._editPath : null,
      child: Container(
        height: _grown(context, 34),
        decoration: BoxDecoration(
          color: palette.well,
          borderRadius: BorderRadius.circular(9),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Semantics(
          label: 'Location',
          container: true,
          child: ListView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            children: [
              for (var i = 0; i < segments.length; i++) ...[
                if (i > 0)
                  Icon(
                    LucideIcons.chevronRight,
                    size: 14,
                    color: palette.secondaryText,
                  ),
                segments[i],
              ],
              if (editable) const SizedBox(width: 40),
            ],
          ),
        ),
      ),
    );
  }
}

IconData _sourceIcon(FileSource source) => switch (source.kind) {
  SourceKind.device => LucideIcons.hardDrive,
  SourceKind.removable => LucideIcons.usb,
  SourceKind.remote => LucideIcons.smartphone,
  SourceKind.app => LucideIcons.folder,
};

class _Segment extends StatefulWidget {
  const _Segment({
    required this.label,
    required this.onTap,
    required this.last,
    this.icon,
    this.subtitle,
    this.drop,
  });

  final String label;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool last;
  final void Function(List<FileRef> items, bool copy)? drop;

  @override
  State<_Segment> createState() => _SegmentState();
}

class _SegmentState extends State<_Segment> {
  bool _target = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final label = widget.label.length > 28
        ? '${widget.label.substring(0, 26)}…'
        : widget.label;
    Widget child = DesktopButton(
      onPressed: widget.onTap,
      tooltip: widget.label.length > 28 ? widget.label : null,
      semanticLabel: widget.label,
      background: _target ? palette.selected : null,
      radius: 7,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          if (widget.icon != null)
            Icon(widget.icon, size: 14, color: palette.secondaryText),
          Text(
            label,
            semanticsLabel: '',
            style: TextStyle(
              fontSize: 13,
              fontWeight: widget.last ? FontWeight.w600 : FontWeight.w500,
              color: widget.last ? palette.onSurface : palette.secondaryText,
            ),
          ),
          if (widget.subtitle != null)
            Text(
              widget.subtitle!,
              style: TextStyle(fontSize: 12, color: palette.secondaryText),
            ),
        ],
      ),
    );
    final drop = widget.drop;
    if (drop == null) return Center(child: child);
    return Center(
      child: DragTarget<_DraggedFiles>(
        onWillAcceptWithDetails: (_) {
          setState(() => _target = true);
          return true;
        },
        onLeave: (_) => setState(() => _target = false),
        onAcceptWithDetails: (details) {
          setState(() => _target = false);
          drop(details.data.items, details.data.copy);
        },
        builder: (_, _, _) => child,
      ),
    );
  }
}

class _PathField extends StatefulWidget {
  const _PathField({required this.state, required this.tab});

  final _DesktopFileBrowserState state;
  final _FileTab tab;

  @override
  State<_PathField> createState() => _PathFieldState();
}

class _PathFieldState extends State<_PathField> {
  late final _controller = TextEditingController(
    text: widget.tab.current == null
        ? ''
        : widget.tab.source.pathOf(widget.tab.current!.id),
  );
  final _node = FocusNode(debugLabel: 'Path');

  @override
  void initState() {
    super.initState();
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    _node.addListener(() {
      if (!_node.hasFocus && mounted) _cancel();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _node.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _node.dispose();
    super.dispose();
  }

  void _cancel() {
    if (!widget.state._editingPath) return;
    widget.state.update(() => widget.state._editingPath = false);
    widget.state._focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) => Focus(
    onKeyEvent: (node, event) {
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.escape) {
        _cancel();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child: SizedBox(
      height: _grown(context, 34),
      child: InputText(
        controller: _controller,
        focusNode: _node,
        hintText: 'Type a location',
        textInputAction: TextInputAction.go,
        onSubmitted: (text) => unawaited(widget.state._submitPath(text)),
      ),
    ),
  );
}
