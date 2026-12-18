part of 'file_browser.dart';

typedef _DropHandler = void Function(
  List<FileRef> items,
  FileSource source,
  ResourceId folder,
  String label,
  bool copy,
);

IconData _placeIcon(PlaceIcon icon) => switch (icon) {
  PlaceIcon.home => LucideIcons.house,
  PlaceIcon.desktop => LucideIcons.monitor,
  PlaceIcon.documents => LucideIcons.fileText,
  PlaceIcon.downloads => LucideIcons.download,
  PlaceIcon.pictures => LucideIcons.images,
  PlaceIcon.music => LucideIcons.music,
  PlaceIcon.videos => LucideIcons.film,
  PlaceIcon.folder => LucideIcons.folder,
  PlaceIcon.drive => LucideIcons.hardDrive,
  PlaceIcon.phone => LucideIcons.smartphone,
  PlaceIcon.sdCard => LucideIcons.hardDrive,
  PlaceIcon.usb => LucideIcons.usb,
  PlaceIcon.app => LucideIcons.folder,
};

/// The sidebar's name for [place]. A known folder that keeps its usual
/// English name on disk shows in the language on screen; one the system
/// named itself, such as a translated XDG folder or DCIM, keeps its name.
String _placeLabel(FilePlace place) {
  final l10n = desktopL10n();
  final (names, label) = switch (place.icon) {
    PlaceIcon.home => (const {'Home'}, l10n.filesPlaceHome),
    PlaceIcon.desktop => (const {'Desktop'}, l10n.filesPlaceDesktop),
    PlaceIcon.documents => (const {'Documents'}, l10n.filesPlaceDocuments),
    PlaceIcon.downloads => (
      const {'Downloads', 'Download'},
      l10n.filesPlaceDownloads,
    ),
    PlaceIcon.pictures => (const {'Pictures'}, l10n.filesPlacePictures),
    PlaceIcon.music => (const {'Music'}, l10n.filesPlaceMusic),
    PlaceIcon.videos => (const {'Videos', 'Movies'}, l10n.filesPlaceVideos),
    _ => (const <String>{}, place.label),
  };
  return names.contains(place.label) ? label : place.label;
}

/// Pinned folders, then each source with its places and trash.
class _Sidebar extends StatefulWidget {
  const _Sidebar({
    required this.workspace,
    required this.trees,
    required this.current,
    required this.background,
    required this.onGo,
    required this.onOpenInTab,
    required this.onDrop,
    this.onClose,
  });

  final FileWorkspace workspace;
  final _SidebarTrees trees;
  final _Place current;
  final Color background;
  final ValueChanged<_Place> onGo;
  final ValueChanged<_Place> onOpenInTab;
  final _DropHandler onDrop;
  final VoidCallback? onClose;

  @override
  State<_Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<_Sidebar> {
  final _collapsed = <String>{};

  void _menu(Offset position, _Place place, {FilePin? pin}) {
    final workspace = widget.workspace;
    final path = place.source.pathOf(place.folder);
    final l10n = context.desktopL10n;
    unawaited(
      showDesktopMenu(
        context,
        position: position,
        label: l10n.filesPlace,
        entries: [
          MenuEntry(
            label: l10n.filesOpen,
            icon: LucideIcons.folderOpen,
            onSelected: () => widget.onGo(place),
          ),
          MenuEntry(
            label: l10n.filesOpenInNewTab(1),
            icon: LucideIcons.squarePlus,
            onSelected: () => widget.onOpenInTab(place),
          ),
          if (pin != null) ...[
            MenuEntry(
              label: l10n.filesUnpinFromSidebar,
              icon: LucideIcons.pinOff,
              startsGroup: true,
              onSelected: () => workspace.unpin(pin.source, pin.id),
            ),
            if (workspace.pins.indexOf(pin) > 0)
              MenuEntry(
                label: l10n.filesMoveUp,
                icon: LucideIcons.arrowUp,
                onSelected: () {
                  final index = workspace.pins.indexOf(pin);
                  workspace.movePin(index, index - 1);
                },
              ),
          ],
          if (path != null && !place.trash)
            MenuEntry(
              label: l10n.filesCopyPath,
              icon: LucideIcons.link,
              startsGroup: pin == null,
              onSelected: () =>
                  unawaited(Clipboard.setData(ClipboardData(text: path))),
            ),
        ],
      ),
    );
  }

  Widget _header(String key, String title, {Widget? trailing, IconData? icon}) {
    final palette = context.palette;
    final collapsed = _collapsed.contains(key);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 2),
      child: Row(
        children: [
          Expanded(
            child: DesktopButton(
              onPressed: () => setState(
                () => collapsed ? _collapsed.remove(key) : _collapsed.add(key),
              ),
              semanticLabel: collapsed
                  ? context.desktopL10n.filesSectionCollapsed(title)
                  : context.desktopL10n.filesSectionExpanded(title),
              radius: 6,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Row(
                spacing: 6,
                children: [
                  if (icon != null)
                    Icon(icon, size: 14, color: palette.secondaryText),
                  Expanded(
                    child: Text(
                      title,
                      semanticsLabel: '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: palette.secondaryText,
                      ),
                    ),
                  ),
                  Icon(
                    collapsed
                        ? LucideIcons.chevronRight
                        : LucideIcons.chevronDown,
                    size: 14,
                    color: palette.secondaryText,
                  ),
                ],
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: widget.background,
    child: SafeArea(
      right: false,
      child: ListenableBuilder(
        listenable: widget.trees,
        builder: (context, _) {
          final rows = _rows();
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 12),
            itemCount: rows.length,
            itemBuilder: (context, index) => rows[index](),
          );
        },
      ),
    ),
  );

  /// Every row, built only when it scrolls into view: an open folder tree
  /// can hold thousands.
  List<Widget Function()> _rows() {
    final workspace = widget.workspace;
    final palette = context.palette;
    final pins = [
      for (final pin in workspace.pins)
        if (workspace.source(pin.source) case final source?) (pin, source),
    ];
    final rows = <Widget Function()>[
      if (widget.onClose != null)
        () => Row(
          children: [
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                context.desktopL10n.filesPlaces,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            DesktopIconButton(
              label: context.desktopL10n.filesClosePlaces,
              icon: LucideIcons.x,
              color: palette.secondaryText,
              onPressed: widget.onClose,
            ),
          ],
        ),
    ];
    if (pins.isNotEmpty) {
      rows.add(
        () => _header(
          'pinned',
          context.desktopL10n.filesPinned,
          icon: LucideIcons.pin,
        ),
      );
      if (!_collapsed.contains('pinned')) {
        for (final (pin, source) in pins) {
          _addPlace(
            rows,
            'pinned',
            label: pin.label,
            icon: LucideIcons.folder,
            place: _Place(source, pin.id),
            pin: pin,
          );
        }
      }
    }
    for (final source in workspace.sources) {
      rows.add(
        () => _header(source.id.value, source.label, icon: _sourceIcon(source)),
      );
      if (!_collapsed.contains(source.id.value)) _addSource(rows, source);
    }
    return rows;
  }

  void _addSource(List<Widget Function()> rows, FileSource source) {
    final status = widget.workspace.status(source.id);
    final palette = context.palette;
    if (!status.ready) {
      rows.add(
        () => Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                status.state == SourceState.needsAccess
                    ? context.desktopL10n.filesNeedsPermissionLong(source.label)
                    : context.desktopL10n.filesProblemDisconnected(
                        source.label,
                      ),
                style: TextStyle(fontSize: 12, color: palette.secondaryText),
              ),
              if (status.fix != null)
                Button(
                  variant: ButtonVariant.secondary,
                  label: status.fixLabel ?? context.desktopL10n.filesFix,
                  mainAxisSize: MainAxisSize.min,
                  onPressed: status.fix,
                ),
            ],
          ),
        ),
      );
      return;
    }
    final section = source.id.value;
    _addPlace(
      rows,
      section,
      label: desktopL10n().filesAllFiles,
      icon: _sourceIcon(source),
      place: _Place(source, source.root),
    );
    for (final place in source.places) {
      _addPlace(
        rows,
        section,
        label: _placeLabel(place),
        icon: _placeIcon(place.icon),
        place: _Place(source, place.id),
      );
    }
    if (source.can(FileCapability.restore)) {
      final trash = _Place(source, source.root, trash: true);
      rows.add(
        () => _PlaceRow(
          key: ValueKey('$section\u0000trash'),
          label: context.desktopL10n.filesTrash,
          icon: LucideIcons.trash2,
          place: trash,
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) => _menu(position, trash),
          onDrop: (items, target, _, _, _) {
            if (items.every((i) => i.source.id == target.id)) {
              unawaited(widget.workspace.trash(items).finished);
            }
          },
        ),
      );
    }
  }

  /// A place's row, and its folder tree when it is open.
  void _addPlace(
    List<Widget Function()> rows,
    String section, {
    required String label,
    required IconData icon,
    required _Place place,
    FilePin? pin,
  }) {
    final trees = widget.trees;
    final key = _SidebarTrees.keyOf(section, place);
    final tree = trees.treeOf(key);
    final root = tree?.nodeOf(place.folder.value);
    rows.add(
      () => _PlaceRow(
        key: ValueKey(key),
        label: label,
        icon: icon,
        place: place,
        current: widget.current,
        onGo: widget.onGo,
        onMenu: (position) => _menu(position, place, pin: pin),
        onDrop: widget.onDrop,
        expander: _Expander(
          open: tree != null,
          loading: root?.isLoading ?? false,
          empty: root != null && root.isLoaded && root.children.isEmpty,
          onToggle: () => trees.toggle(key, place),
          onRest: () => trees.open(key, place),
        ),
      ),
    );
    if (tree == null) return;
    if (root?.error != null) {
      rows.add(
        () => _TreeProblem(
          key: ValueKey('$key\u0000problem'),
          depth: 1,
          onRetry: () => unawaited(tree.refresh()),
        ),
      );
    }
    for (final node in tree.rows) {
      final folder = _Place(place.source, ResourceId(node.id));
      rows.add(
        () => _PlaceRow(
          key: ValueKey('$key\u0000${node.id}'),
          depth: node.depth + 1,
          label: node.name,
          icon: node.isExpanded && node.children.isNotEmpty
              ? LucideIcons.folderOpen
              : LucideIcons.folder,
          place: folder,
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) => _menu(position, folder),
          onDrop: widget.onDrop,
          problem: node.error != null,
          expander: _Expander(
            open: node.isExpanded,
            loading: node.isLoading,
            empty: node.isLoaded && node.children.isEmpty,
            onToggle: () => unawaited(
              node.error != null ? tree.refresh(node.id) : tree.toggle(node),
            ),
            onRest: () => unawaited(tree.expand(node)),
          ),
        ),
      );
    }
  }
}

/// How a sidebar row opens and closes its folders.
class _Expander {
  const _Expander({
    required this.open,
    required this.onToggle,
    required this.onRest,
    this.loading = false,
    this.empty = false,
  });

  final bool open;
  final bool loading;

  /// Listed, with no folders inside: nothing to open.
  final bool empty;
  final VoidCallback onToggle;

  /// A drag rested on the row: open it so the drop can go deeper.
  final VoidCallback onRest;
}

/// A folder of the sidebar's tree that could not be listed.
class _TreeProblem extends StatelessWidget {
  const _TreeProblem({super.key, required this.depth, required this.onRetry});

  final int depth;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: DesktopButton(
        onPressed: onRetry,
        semanticLabel: context.desktopL10n.filesCantOpenRetry,
        radius: 8,
        padding: EdgeInsets.fromLTRB(_PlaceRow.indent(depth) + 24, 7, 10, 7),
        child: Text(
          context.desktopL10n.filesCantOpenFolder,
          semanticsLabel: '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: palette.secondaryText),
        ),
      ),
    );
  }
}

class _PlaceRow extends StatefulWidget {
  const _PlaceRow({
    super.key,
    required this.label,
    required this.icon,
    required this.place,
    required this.current,
    required this.onGo,
    required this.onMenu,
    required this.onDrop,
    this.depth = 0,
    this.expander,
    this.problem = false,
  });

  /// The start padding of a row [depth] levels into a folder tree.
  static double indent(int depth) => 2 + depth * 14;

  final String label;
  final IconData icon;
  final _Place place;
  final _Place current;
  final ValueChanged<_Place> onGo;
  final ValueChanged<Offset> onMenu;
  final _DropHandler onDrop;

  /// 0 for a place; folders inside it go one deeper each.
  final int depth;

  /// Null for a row that never opens, such as Trash.
  final _Expander? expander;

  /// The folder could not be listed.
  final bool problem;

  @override
  State<_PlaceRow> createState() => _PlaceRowState();
}

class _PlaceRowState extends State<_PlaceRow> {
  static const _restBeforeOpening = Duration(milliseconds: 700);

  bool _target = false;
  Timer? _rest;

  @override
  void dispose() {
    _rest?.cancel();
    super.dispose();
  }

  bool get _canOpen {
    final expander = widget.expander;
    return expander != null && !expander.open && !expander.empty;
  }

  /// Right opens the focused row and Left closes it, as in tree views.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final expander = widget.expander;
    if (expander == null || event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final opens =
        key ==
        (rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight);
    final closes =
        key ==
        (rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft);
    if ((opens && _canOpen) || (closes && expander.open)) {
      expander.onToggle();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _setTarget(bool target) {
    _rest?.cancel();
    if (target && _canOpen) {
      _rest = Timer(_restBeforeOpening, () => widget.expander?.onRest());
    }
    setState(() => _target = target);
  }

  /// Goes to the row's folder. When folders open as they are gone to, the
  /// folder opens in the tree too, and a second click on the folder
  /// already shown closes it again.
  void _go() {
    final expander = widget.expander;
    if (expander != null && FileOpenScope.expandOnGoOf(context)) {
      if (widget.place == widget.current) {
        expander.onToggle();
        return;
      }
      if (!expander.open) expander.onRest();
    }
    widget.onGo(widget.place);
  }

  /// The chevron, in a slot every row keeps, so names line up whether or
  /// not they open. A folder keeps its chevron while it lists and when it
  /// has no folders inside, and the chevron turns as it opens, so nothing
  /// appears, disappears or moves.
  Widget _slot(DesktopPalette palette, bool touch) {
    final size = touch ? 28.0 : 18.0;
    final expander = widget.expander;
    if (expander == null) return SizedBox(width: size);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return ExcludeSemantics(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: expander.onToggle,
        child: SizedBox.square(
          dimension: size,
          child: AnimatedRotation(
            turns: expander.open ? (rtl ? -.25 : .25) : 0,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 150),
            curve: Curves.easeOutCubic,
            child: _Listing(
              active: expander.loading,
              child: Icon(
                rtl ? LucideIcons.chevronLeft : LucideIcons.chevronRight,
                size: 14,
                color: palette.secondaryText,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final touch = context.fluffyDensity == FluffyDensity.touch;
    final selected = widget.place == widget.current;
    final expander = widget.expander;
    final row = GestureDetector(
      onSecondaryTapUp: (details) => widget.onMenu(details.globalPosition),
      onLongPressStart: (details) => widget.onMenu(details.globalPosition),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
        child: Semantics(
          selected: selected,
          expanded: expander == null || expander.empty ? null : expander.open,
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: _onKey,
            child: DesktopButton(
              onPressed: _go,
              semanticLabel: widget.label,
              background: _target || selected ? palette.selected : null,
              radius: 8,
              padding: EdgeInsetsDirectional.fromSTEB(
                _PlaceRow.indent(widget.depth),
                7,
                10,
                7,
              ).resolve(Directionality.of(context)),
              child: Row(
                children: [
                  _slot(palette, touch),
                  const SizedBox(width: 6),
                  Icon(
                    widget.icon,
                    size: 16,
                    color: selected ? palette.primary : palette.secondaryText,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.label,
                      semanticsLabel: '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: palette.onSurface,
                      ),
                    ),
                  ),
                  if (widget.problem) ...[
                    const SizedBox(width: 6),
                    Text(
                      context.desktopL10n.filesCantOpenShort,
                      semanticsLabel: '',
                      style: TextStyle(fontSize: 11, color: palette.error),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return FluffyTooltip(
      message: widget.label,
      waitDuration: const Duration(milliseconds: 700),
      child: DragTarget<_DraggedFiles>(
        onWillAcceptWithDetails: (details) {
          _setTarget(true);
          return true;
        },
        onLeave: (_) => _setTarget(false),
        onAcceptWithDetails: (details) {
          _setTarget(false);
          widget.onDrop(
            details.data.items,
            widget.place.source,
            widget.place.folder,
            widget.label,
            details.data.copy,
          );
        },
        builder: (_, _, _) => row,
      ),
    );
  }
}

/// A folder's chevron while the folder lists: it breathes in place, so the
/// row shows the wait without anything appearing or moving. With reduced
/// motion it dims instead.
class _Listing extends StatefulWidget {
  const _Listing({required this.active, required this.child});
  final bool active;
  final Widget child;

  @override
  State<_Listing> createState() => _ListingState();
}

class _ListingState extends State<_Listing>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    lowerBound: .3,
  );

  void _sync(bool still) {
    if (widget.active && !still) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
      _pulse.value = widget.active ? .5 : 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(MediaQuery.disableAnimationsOf(context));
  }

  @override
  void didUpdateWidget(_Listing old) {
    super.didUpdateWidget(old);
    if (old.active != widget.active) {
      _sync(MediaQuery.disableAnimationsOf(context));
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _pulse, child: widget.child);
}
