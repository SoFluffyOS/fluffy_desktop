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
        padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
        child: Row(
          children: [
            Expanded(
              // The path bar's height, so opening the filter moves nothing.
              child: SizedBox(
                height: _grown(context, 34),
                child: DesktopSearch(
                  controller: state._filter,
                  focusNode: state._filterFocus,
                  hint: context.desktopL10n.filesFilterNamed(tab.title),
                  radius: 9,
                ),
              ),
            ),
            const SizedBox(width: 4),
            button(
              context.desktopL10n.filesCloseFilter,
              LucideIcons.x,
              state._toggleFilter,
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
      child: Row(
        children: [
          if (!compact)
            ListenableBuilder(
              listenable: state._panes,
              builder: (context, _) => button(
                state._panes.isVisible('sidebar')
                    ? context.desktopL10n.filesHideSidebar
                    : context.desktopL10n.filesShowSidebar,
                LucideIcons.panelLeft,
                () => state._panes.toggle('sidebar'),
              ),
            ),
          button(
            state._withShortcut(
              context.desktopL10n.filesBack,
              FileShortcuts.back,
            ),
            LucideIcons.arrowLeft,
            tab.canBack ? tab.back : null,
          ),
          if (!compact || tab.canForward)
            button(
              state._withShortcut(
                context.desktopL10n.filesForward,
                FileShortcuts.forward,
              ),
              LucideIcons.arrowRight,
              tab.canForward ? tab.forward : null,
            ),
          button(
            state._withShortcut(
              context.desktopL10n.filesUpOneLevel,
              FileShortcuts.up,
            ),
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
              state._withShortcut(
                context.desktopL10n.filesFilterFolder,
                FileShortcuts.filter,
              ),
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

/// The folders down to this one as plain text, the last brightest. A
/// folder goes there, the chevron after it lists its folders, and a click
/// beside the last one, or on it, edits the path. A long path keeps its
/// end in view.
class _BreadcrumbsState extends State<_Breadcrumbs> {
  final _scroll = ScrollController();
  bool _hover = false;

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
    final trail = tab.trail;
    final parts = <Widget>[
      if (tab.place.trash)
        _Segment(
          label: context.desktopL10n.filesTrash,
          subtitle: tab.source.label,
          icon: LucideIcons.trash2,
          onTap: null,
          last: true,
        )
      else
        for (var i = 0; i < trail.length; i++) ...[
          if (i > 0)
            _Separator(
              state: state,
              tab: tab,
              folder: trail[i - 1],
              next: trail[i].id,
            ),
          _Segment(
            label: trail[i].name,
            icon: i == 0 ? _sourceIcon(tab.source) : null,
            last: i == trail.length - 1,
            onTap: i == trail.length - 1
                ? (editable ? state._editPath : null)
                : () => state._goFolder(tab.source, trail[i].id),
            drop: (items, copy) => state._drop(
              items,
              tab.source,
              trail[i].id,
              trail[i].name,
              copy: copy,
            ),
          ),
        ],
    ];
    return MouseRegion(
      cursor: editable ? SystemMouseCursors.text : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: editable ? state._editPath : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          height: _grown(context, 34),
          // Plain text at rest; the field shows through on hover, where a
          // click edits the path.
          decoration: roundedDecoration(
            BorderRadius.circular(9),
            color: editable && _hover
                ? palette.well
                : palette.well.withValues(alpha: 0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Semantics(
            label: context.desktopL10n.filesLocation,
            container: true,
            child: ListView(
              controller: _scroll,
              scrollDirection: Axis.horizontal,
              children: [
                ...parts,
                if (editable)
                  Semantics(
                    button: true,
                    label: context.desktopL10n.filesEditLocation,
                    onTap: state._editPath,
                    child: const SizedBox(width: 40),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The chevron between two folders: lists the folders inside the one
/// before it, to go sideways without going up first.
class _Separator extends StatefulWidget {
  const _Separator({
    required this.state,
    required this.tab,
    required this.folder,
    required this.next,
  });

  final _DesktopFileBrowserState state;
  final _FileTab tab;
  final FileEntry folder;

  /// The folder after the chevron, marked in the list.
  final ResourceId next;

  @override
  State<_Separator> createState() => _SeparatorState();
}

class _SeparatorState extends State<_Separator> {
  final _portal = OverlayPortalController();
  final _link = LayerLink();

  void _close() {
    if (!_portal.isShowing) return;
    _portal.hide();
    setState(() {});
    widget.state._focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final open = _portal.isShowing;
    return Center(
      child: CompositedTransformTarget(
        link: _link,
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (context) => Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _close,
                ),
              ),
              CompositedTransformFollower(
                link: _link,
                targetAnchor: Alignment.bottomLeft,
                offset: const Offset(-8, 6),
                child: _FolderPicker(
                  tab: widget.tab,
                  folder: widget.folder,
                  current: widget.next,
                  onGo: (id) {
                    _close();
                    widget.state._goFolder(widget.tab.source, id);
                  },
                  onClose: _close,
                ),
              ),
            ],
          ),
          child: DesktopButton(
            onPressed: () => setState(_portal.toggle),
            semanticLabel: context.desktopL10n.filesFoldersIn(
              widget.folder.name,
            ),
            background: open ? palette.selected : null,
            radius: _crumbRadius,
            width: _crumbHeight,
            height: _crumbHeight,
            child: Icon(
              open ? LucideIcons.chevronDown : LucideIcons.chevronRight,
              size: 12,
              color: palette.secondaryText.withValues(alpha: .7),
            ),
          ),
        ),
      ),
    );
  }
}

/// The folders inside [folder], narrowed as you type. Up and Down move,
/// Enter goes, Escape closes.
class _FolderPicker extends StatefulWidget {
  const _FolderPicker({
    required this.tab,
    required this.folder,
    required this.current,
    required this.onGo,
    required this.onClose,
  });

  final _FileTab tab;
  final FileEntry folder;
  final ResourceId current;
  final ValueChanged<ResourceId> onGo;
  final VoidCallback onClose;

  @override
  State<_FolderPicker> createState() => _FolderPickerState();
}

class _FolderPickerState extends State<_FolderPicker> {
  /// Rows, the filter and the gap around them, nested in the popup's
  /// corners: outer radius = inner radius + gap.
  static const _rowHeight = 30.0;
  static const _gap = 6.0;
  static const _innerRadius = 8.0;
  static const _outerRadius = _innerRadius + _gap;

  final _filter = TextEditingController();
  final _focus = FocusNode(debugLabel: 'Folder picker filter');
  final _scroll = ScrollController();
  List<FileEntry>? _folders;
  Object? _error;
  int _highlight = 0;

  @override
  void initState() {
    super.initState();
    // Focus and caret moves notify too: only a new query starts over.
    var query = '';
    _filter.addListener(() {
      if (_filter.text == query) {
        return;
      }
      query = _filter.text;
      setState(() => _highlight = 0);
    });
    unawaited(_load());
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  Future<void> _load() async {
    try {
      final entries = await widget.tab.source.list(widget.folder.id);
      if (!mounted) return;
      final folders = widget.tab.settings
          .arrange(entries)
          .where((e) => e.folder)
          .toList();
      setState(() {
        _folders = folders;
        _highlight = math.max(
          0,
          folders.indexWhere((e) => e.id == widget.current),
        );
      });
    } on Object catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  void dispose() {
    _filter.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  List<FileEntry> get _shown {
    final query = _filter.text.toLowerCase();
    final folders = _folders ?? const <FileEntry>[];
    if (query.isEmpty) return folders;
    return folders.where((e) => e.name.toLowerCase().contains(query)).toList();
  }

  void _move(int by, int count) {
    if (count == 0) return;
    final next = (_highlight + by).clamp(0, count - 1);
    setState(() => _highlight = next);
    if (!_scroll.hasClients) return;
    final top = next * _rowHeight;
    final position = _scroll.position;
    if (top < position.pixels) {
      _scroll.jumpTo(top);
    } else if (top + _rowHeight >
        position.pixels + position.viewportDimension) {
      _scroll.jumpTo(top + _rowHeight - position.viewportDimension);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final shown = _shown;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.escape:
        widget.onClose();
      case LogicalKeyboardKey.arrowDown:
        _move(1, shown.length);
      case LogicalKeyboardKey.arrowUp:
        _move(-1, shown.length);
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter:
        if (_highlight < shown.length) widget.onGo(shown[_highlight].id);
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final shown = _shown;
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    final Widget body;
    if (_error != null) {
      body = Padding(
        padding: const EdgeInsets.all(12),
        child: Text(context.desktopL10n.filesCantList, style: secondary),
      );
    } else if (_folders == null) {
      body = const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: FluffySpinner(size: 14)),
      );
    } else if (shown.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          _folders!.isEmpty
              ? context.desktopL10n.filesNoFoldersInside
              : context.desktopL10n.filesNoMatchingFolders,
          style: secondary,
        ),
      );
    } else {
      body = Flexible(
        child: ListView.builder(
          controller: _scroll,
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(_gap, 0, _gap, _gap),
          itemExtent: _rowHeight,
          itemCount: shown.length,
          itemBuilder: (context, index) {
            final entry = shown[index];
            final current = entry.id == widget.current;
            return Semantics(
              selected: current,
              child: DesktopButton(
                onPressed: () => widget.onGo(entry.id),
                semanticLabel: entry.name,
                background: index == _highlight ? palette.selected : null,
                radius: _innerRadius,
                height: _rowHeight,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(
                      LucideIcons.folder,
                      size: 14,
                      color: palette.secondaryText,
                    ),
                    Expanded(
                      child: Text(
                        entry.name,
                        semanticsLabel: '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: current
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: palette.onSurface,
                        ),
                      ),
                    ),
                    if (current)
                      Icon(LucideIcons.check, size: 14, color: palette.primary),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }
    return Semantics(
      container: true,
      label: context.desktopL10n.filesFoldersIn(widget.folder.name),
      child: Focus(
        onKeyEvent: _onKey,
        child: Container(
          width: 260,
          constraints: const BoxConstraints(maxHeight: 340),
          decoration: ShapeDecoration(
            color: palette.raised,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(_outerRadius),
              side: BorderSide(color: palette.hairline),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(_gap),
                child: DesktopSearch(
                  controller: _filter,
                  focusNode: _focus,
                  hint: context.desktopL10n.filesFilterFolders,
                  radius: _innerRadius,
                ),
              ),
              body,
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

/// Breadcrumb parts and chevrons: square chevrons, and corners nested in
/// the 34 point bar (radius 9) with an even 5 point gap.
const _crumbHeight = 24.0;
const _crumbRadius = 4.0;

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
      radius: _crumbRadius,
      height: _crumbHeight,
      padding: const EdgeInsets.symmetric(horizontal: 6),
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
        hintText: context.desktopL10n.filesTypeLocation,
        textInputAction: TextInputAction.go,
        onSubmitted: (text) => unawaited(widget.state._submitPath(text)),
      ),
    ),
  );
}
