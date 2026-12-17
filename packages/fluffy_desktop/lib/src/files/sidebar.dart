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

/// Pinned folders, then each source with its places and trash.
class _Sidebar extends StatefulWidget {
  const _Sidebar({
    required this.workspace,
    required this.current,
    required this.background,
    required this.onGo,
    required this.onOpenInTab,
    required this.onDrop,
    this.onClose,
  });

  final FileWorkspace workspace;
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
    unawaited(
      showDesktopMenu(
        context,
        position: position,
        label: 'Place',
        entries: [
          MenuEntry(
            label: 'Open',
            icon: LucideIcons.folderOpen,
            onSelected: () => widget.onGo(place),
          ),
          MenuEntry(
            label: 'Open in new tab',
            icon: LucideIcons.squarePlus,
            onSelected: () => widget.onOpenInTab(place),
          ),
          if (pin != null) ...[
            MenuEntry(
              label: 'Unpin from sidebar',
              icon: LucideIcons.pinOff,
              startsGroup: true,
              onSelected: () => workspace.unpin(pin.source, pin.id),
            ),
            if (workspace.pins.indexOf(pin) > 0)
              MenuEntry(
                label: 'Move up',
                icon: LucideIcons.arrowUp,
                onSelected: () {
                  final index = workspace.pins.indexOf(pin);
                  workspace.movePin(index, index - 1);
                },
              ),
          ],
          if (path != null && !place.trash)
            MenuEntry(
              label: 'Copy path',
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
              semanticLabel: '$title, ${collapsed ? 'collapsed' : 'expanded'}',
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
  Widget build(BuildContext context) {
    final workspace = widget.workspace;
    final palette = context.palette;
    final pins = [
      for (final pin in workspace.pins)
        if (workspace.source(pin.source) case final source?) (pin, source),
    ];
    return ColoredBox(
      color: widget.background,
      child: SafeArea(
        right: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 12),
          children: [
            if (widget.onClose != null)
              Row(
                children: [
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Places',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  DesktopIconButton(
                    label: 'Close places',
                    icon: LucideIcons.x,
                    color: palette.secondaryText,
                    onPressed: widget.onClose,
                  ),
                ],
              ),
            if (pins.isNotEmpty) ...[
              _header('pinned', 'Pinned', icon: LucideIcons.pin),
              if (!_collapsed.contains('pinned'))
                for (final (pin, source) in pins)
                  _PlaceRow(
                    label: pin.label,
                    icon: LucideIcons.folder,
                    place: _Place(source, pin.id),
                    current: widget.current,
                    onGo: widget.onGo,
                    onMenu: (position) =>
                        _menu(position, _Place(source, pin.id), pin: pin),
                    onDrop: widget.onDrop,
                  ),
            ],
            for (final source in workspace.sources) ...[
              _header(source.id.value, source.label, icon: _sourceIcon(source)),
              if (!_collapsed.contains(source.id.value)) ..._sourceRows(source),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _sourceRows(FileSource source) {
    final status = widget.workspace.status(source.id);
    final palette = context.palette;
    if (!status.ready) {
      return [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                status.state == SourceState.needsAccess
                    ? '${source.label} needs your permission before Files can show it.'
                    : "${source.label} isn't connected.",
                style: TextStyle(fontSize: 12, color: palette.secondaryText),
              ),
              if (status.fix != null)
                Button(
                  variant: ButtonVariant.secondary,
                  label: status.fixLabel ?? 'Fix',
                  mainAxisSize: MainAxisSize.min,
                  onPressed: status.fix,
                ),
            ],
          ),
        ),
      ];
    }
    final root = _Place(source, source.root);
    return [
      _PlaceRow(
        label: 'All files',
        icon: _sourceIcon(source),
        place: root,
        current: widget.current,
        onGo: widget.onGo,
        onMenu: (position) => _menu(position, root),
        onDrop: widget.onDrop,
      ),
      for (final place in source.places)
        _PlaceRow(
          label: place.label,
          icon: _placeIcon(place.icon),
          place: _Place(source, place.id),
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) => _menu(position, _Place(source, place.id)),
          onDrop: widget.onDrop,
        ),
      if (source.can(FileCapability.restore))
        _PlaceRow(
          label: 'Trash',
          icon: LucideIcons.trash2,
          place: _Place(source, source.root, trash: true),
          current: widget.current,
          onGo: widget.onGo,
          onMenu: (position) =>
              _menu(position, _Place(source, source.root, trash: true)),
          onDrop: (items, target, _, _, _) {
            if (items.every((i) => i.source.id == target.id)) {
              unawaited(widget.workspace.trash(items).finished);
            }
          },
        ),
    ];
  }
}

class _PlaceRow extends StatefulWidget {
  const _PlaceRow({
    required this.label,
    required this.icon,
    required this.place,
    required this.current,
    required this.onGo,
    required this.onMenu,
    required this.onDrop,
  });

  final String label;
  final IconData icon;
  final _Place place;
  final _Place current;
  final ValueChanged<_Place> onGo;
  final ValueChanged<Offset> onMenu;
  final _DropHandler onDrop;

  @override
  State<_PlaceRow> createState() => _PlaceRowState();
}

class _PlaceRowState extends State<_PlaceRow> {
  bool _target = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final selected = widget.place == widget.current;
    final row = GestureDetector(
      onSecondaryTapUp: (details) => widget.onMenu(details.globalPosition),
      onLongPressStart: (details) => widget.onMenu(details.globalPosition),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
        child: Semantics(
          selected: selected,
          child: DesktopButton(
            onPressed: () => widget.onGo(widget.place),
            semanticLabel: widget.label,
            background: _target || selected ? palette.selected : null,
            radius: 8,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Row(
              spacing: 10,
              children: [
                Icon(
                  widget.icon,
                  size: 16,
                  color: selected ? palette.primary : palette.secondaryText,
                ),
                Expanded(
                  child: Text(
                    widget.label,
                    semanticsLabel: '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: palette.onSurface,
                    ),
                  ),
                ),
              ],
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
          setState(() => _target = true);
          return true;
        },
        onLeave: (_) => setState(() => _target = false),
        onAcceptWithDetails: (details) {
          setState(() => _target = false);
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
