part of 'file_browser.dart';

/// One entry of the action table. The toolbar, menus, the touch selection
/// bar and the shortcuts all read the same entries.
class _Action {
  const _Action(
    this.label,
    this.icon,
    this.run, {
    this.shortcut,
    this.group = false,
  });

  final String label;
  final IconData icon;

  /// Null when the action does not apply right now.
  final VoidCallback? run;
  final String? shortcut;

  /// Starts a new group in menus.
  final bool group;

  MenuEntry entry({bool first = false}) => MenuEntry(
    label: label,
    icon: icon,
    shortcut: shortcut,
    startsGroup: group && !first,
    onSelected: run ?? () {},
  );
}

extension _Actions on _DesktopFileBrowserState {
  /// Actions for the selected items.
  List<_Action> itemActions(_FileTab tab) {
    if (tab.place.trash) return trashItemActions(tab);
    final items = tab.selected;
    if (items.isEmpty) return const [];
    final source = tab.source;
    final one = items.length == 1 ? items.single : null;
    final folders = items.every((item) => item.entry.folder);
    final pinned = one != null && workspace.isPinned(source.id, one.id);
    final readable =
        source.can(FileCapability.read) || source.can(FileCapability.copy);
    return [
      if (one != null)
        _Action(
          'Open',
          one.entry.folder ? LucideIcons.folderOpen : LucideIcons.externalLink,
          () => unawaited(_openItem(one)),
          shortcut: 'Enter',
        ),
      if (folders)
        _Action(
          items.length == 1 ? 'Open in new tab' : 'Open in new tabs',
          LucideIcons.squarePlus,
          () => items.forEach(_openInTab),
          shortcut: 'Ctrl+Enter',
        ),
      if (one != null && !one.entry.folder && source.can(FileCapability.read))
        _Action(
          'Preview',
          LucideIcons.eye,
          () => update(() => _preview = true),
          shortcut: 'Space',
        ),
      _Action(
        'Cut',
        LucideIcons.scissors,
        _DesktopFileBrowserState._canRemove(source)
            ? () => _copy(cut: true)
            : null,
        shortcut: 'Ctrl+X',
        group: true,
      ),
      _Action(
        'Copy',
        LucideIcons.copy,
        readable ? _copy : null,
        shortcut: 'Ctrl+C',
      ),
      if (one != null && one.entry.folder && _canPasteInto(source))
        _Action(
          'Paste into folder',
          LucideIcons.clipboardPaste,
          () => _paste(one),
        ),
      if (source.can(FileCapability.rename))
        _Action(
          'Rename',
          LucideIcons.pencil,
          one == null ? null : _rename,
          shortcut: 'F2',
          group: true,
        ),
      if (source.can(FileCapability.trash))
        _Action(
          source.can(FileCapability.restore)
              ? 'Move to trash'
              : 'Move to Recycle Bin',
          LucideIcons.trash2,
          () => unawaited(_trash()),
          shortcut: 'Delete',
        ),
      if (source.can(FileCapability.delete))
        _Action(
          'Delete permanently',
          LucideIcons.ban,
          () => unawaited(_deleteForever()),
          shortcut: 'Shift+Delete',
          group:
              !source.can(FileCapability.trash) &&
              !source.can(FileCapability.rename),
        ),
      if (one != null && one.entry.folder)
        _Action(
          pinned ? 'Unpin from sidebar' : 'Pin to sidebar',
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => _togglePin(one),
          group: true,
        ),
      if (one != null && source.can(FileCapability.paths))
        _Action(
          'Copy path',
          LucideIcons.link,
          () => _copyPath(one),
          group: !(one.entry.folder),
        ),
    ];
  }

  List<_Action> trashItemActions(_FileTab tab) {
    final tickets = tab.selectedTrash;
    if (tickets.isEmpty) return const [];
    return [
      _Action('Restore', LucideIcons.archiveRestore, _restore),
      _Action(
        'Delete permanently',
        LucideIcons.ban,
        () => unawaited(_deleteForever()),
        shortcut: 'Delete',
      ),
    ];
  }

  String _pasteLabel() {
    final clip = workspace.clipboard;
    if (clip == null) return 'Paste';
    return clip.items.length == 1
        ? 'Paste "${clip.items.single.entry.name}"'
        : 'Paste ${clip.items.length} items';
  }

  /// Actions for the folder itself, from its empty space.
  List<_Action> folderActions(_FileTab tab) {
    if (tab.place.trash) {
      return [
        _Action(
          'Empty trash',
          LucideIcons.trash2,
          tab.trashed.isEmpty ? null : () => unawaited(_emptyTrash()),
        ),
        _Action(
          'Refresh',
          LucideIcons.refreshCw,
          () => unawaited(tab.refresh()),
          shortcut: 'F5',
          group: true,
        ),
      ];
    }
    final source = tab.source;
    final settings = tab.settings;
    final current = tab.current;
    final pinned = current != null && workspace.isPinned(source.id, current.id);
    return [
      if (source.can(FileCapability.createFolder))
        _Action(
          'New folder',
          LucideIcons.folderPlus,
          () => unawaited(_newFolder()),
          shortcut: 'Ctrl+Shift+N',
        ),
      if (_canPasteInto(source))
        _Action(
          _pasteLabel(),
          LucideIcons.clipboardPaste,
          _paste,
          shortcut: 'Ctrl+V',
        ),
      if (workspace.canUndo)
        _Action(
          workspace.undoLabel ?? 'Undo',
          LucideIcons.undo2,
          () => unawaited(_undo()),
          shortcut: 'Ctrl+Z',
        ),
      _Action(
        'Select all',
        LucideIcons.squareCheck,
        tab.entries.isEmpty ? null : tab.selectAll,
        shortcut: 'Ctrl+A',
      ),
      for (final (view, label, icon) in const [
        (FileView.list, 'List', LucideIcons.list),
        (FileView.grid, 'Grid', LucideIcons.layoutGrid),
        (FileView.details, 'Details', LucideIcons.table),
      ])
        _Action(
          label,
          settings.view == view ? LucideIcons.check : icon,
          () => _applySettings(settings.copyWith(view: view)),
          group: view == FileView.list,
        ),
      for (final (sort, label) in const [
        (FileSort.name, 'Sort by name'),
        (FileSort.modified, 'Sort by date modified'),
        (FileSort.size, 'Sort by size'),
        (FileSort.kind, 'Sort by type'),
      ])
        _Action(
          label,
          settings.sort == sort
              ? (settings.ascending
                    ? LucideIcons.arrowDownAZ
                    : LucideIcons.arrowUpAZ)
              : LucideIcons.arrowDownAZ,
          () => _applySettings(
            settings.sort == sort
                ? settings.copyWith(ascending: !settings.ascending)
                : settings.copyWith(
                    sort: sort,
                    ascending: sort == FileSort.name,
                  ),
          ),
          group: sort == FileSort.name,
        ),
      _Action(
        settings.showHidden ? 'Hide hidden files' : 'Show hidden files',
        settings.showHidden ? LucideIcons.eyeOff : LucideIcons.eye,
        () =>
            _applySettings(settings.copyWith(showHidden: !settings.showHidden)),
        shortcut: 'Ctrl+H',
        group: true,
      ),
      if (current != null && tab.trail.length > 1)
        _Action(
          pinned ? 'Unpin from sidebar' : 'Pin to sidebar',
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => _togglePin(current),
        ),
      if (current != null && source.can(FileCapability.paths))
        _Action('Copy path', LucideIcons.link, () => _copyPath(current)),
      _Action(
        'Refresh',
        LucideIcons.refreshCw,
        () => unawaited(tab.refresh()),
        shortcut: 'F5',
      ),
    ];
  }

  Future<void> showMenu(Offset position, List<_Action> actions, String label) {
    final live = actions.where((a) => a.run != null).toList();
    return showDesktopMenu(
      context,
      position: position,
      label: label,
      entries: [
        for (var i = 0; i < live.length; i++) live[i].entry(first: i == 0),
      ],
      canRun: () => mounted,
    );
  }
}

/// The actions for the selection, or for the folder when nothing is
/// selected. Labels drop away when space is short.
class _Toolbar extends StatelessWidget {
  const _Toolbar({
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
    final selected = tab.selection.isNotEmpty;
    final List<_Action> actions;
    if (!state.workspace.status(tab.source.id).ready) {
      actions = const [];
    } else if (selected) {
      actions = state.itemActions(tab).where((a) => a.run != null).toList();
    } else if (tab.place.trash) {
      actions = state.folderActions(tab).take(1).toList();
    } else {
      final all = state.folderActions(tab);
      actions = all
          .where(
            (a) =>
                a.run != null &&
                (a.label == 'New folder' ||
                    a.label.startsWith('Paste') ||
                    a.label.startsWith('Undo')),
          )
          .toList();
    }
    return SizedBox(
      height: _grown(context, 40),
      child: Row(
        children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                for (final action in actions)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 2),
                      child: DesktopButton(
                        onPressed: action.run,
                        tooltip: action.shortcut == null
                            ? action.label
                            : '${action.label} (${action.shortcut})',
                        semanticLabel: action.label,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 6,
                          children: [
                            Icon(
                              action.icon,
                              size: 16,
                              color: palette.secondaryText,
                            ),
                            if (!compact)
                              Text(
                                action.label,
                                semanticsLabel: '',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: palette.onSurface,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (selected && !compact)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DesktopIconButton(
                label: 'More actions',
                icon: LucideIcons.ellipsis,
                color: palette.secondaryText,
                size: 32,
                onPressed: () {
                  final box = context.findRenderObject()! as RenderBox;
                  unawaited(
                    state.showMenu(
                      box.localToGlobal(
                        Offset(box.size.width - 40, box.size.height),
                      ),
                      state.itemActions(tab),
                      'Actions',
                    ),
                  );
                },
              ),
            ),
          if (!tab.place.trash) ...[
            _menuButton(
              context,
              tooltip: 'Sort',
              icon: tab.settings.ascending
                  ? LucideIcons.arrowDownAZ
                  : LucideIcons.arrowUpAZ,
              text: compact
                  ? null
                  : switch (tab.settings.sort) {
                      FileSort.name => 'Name',
                      FileSort.modified => 'Date modified',
                      FileSort.size => 'Size',
                      FileSort.kind => 'Type',
                    },
              actions: () => state
                  .folderActions(tab)
                  .where((a) => a.label.startsWith('Sort by'))
                  .toList(),
            ),
            _menuButton(
              context,
              tooltip: 'View',
              icon: switch (tab.settings.view) {
                FileView.list => LucideIcons.list,
                FileView.grid => LucideIcons.layoutGrid,
                FileView.details => LucideIcons.table,
              },
              actions: () {
                final all = state.folderActions(tab);
                return [
                  ...all.where(
                    (a) => const {'List', 'Grid', 'Details'}.contains(a.label),
                  ),
                  ...all.where((a) => a.shortcut == 'Ctrl+H'),
                ];
              },
            ),
            const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }

  Widget _menuButton(
    BuildContext context, {
    required String tooltip,
    required IconData icon,
    required List<_Action> Function() actions,
    String? text,
  }) {
    final palette = context.palette;
    return Builder(
      builder: (context) => DesktopButton(
        tooltip: tooltip,
        semanticLabel: text == null ? tooltip : '$tooltip: $text',
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        onPressed: () {
          final box = context.findRenderObject()! as RenderBox;
          unawaited(
            state.showMenu(
              box.localToGlobal(Offset(0, box.size.height)),
              actions(),
              tooltip,
            ),
          );
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            Icon(icon, size: 16, color: palette.secondaryText),
            if (text != null)
              Text(
                text,
                semanticsLabel: '',
                style: TextStyle(fontSize: 13, color: palette.onSurface),
              ),
            Icon(
              LucideIcons.chevronDown,
              size: 12,
              color: palette.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}

/// On a phone, the actions for a touch selection sit at the bottom.
class _SelectionBar extends StatelessWidget {
  const _SelectionBar({required this.state, required this.tab});

  final _DesktopFileBrowserState state;
  final _FileTab tab;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final actions = state.itemActions(tab).where((a) => a.run != null).toList();
    const quick = {
      'Cut',
      'Copy',
      'Rename',
      'Move to trash',
      'Move to Recycle Bin',
      'Restore',
      'Delete permanently',
      'Open',
    };
    final shown = actions
        .where((a) => quick.contains(a.label))
        .take(4)
        .toList();
    return Container(
      decoration: BoxDecoration(
        color: palette.raised,
        border: Border(top: BorderSide(color: palette.hairline)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            DesktopIconButton(
              label: 'Clear selection',
              icon: LucideIcons.x,
              color: palette.secondaryText,
              onPressed: tab.clearSelection,
            ),
            Expanded(
              child: Text(
                '${tab.selection.length} selected',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            for (final action in shown)
              DesktopIconButton(
                label: action.label,
                icon: action.icon,
                color: palette.onSurface,
                onPressed: action.run,
              ),
            DesktopIconButton(
              label: 'More actions',
              icon: LucideIcons.ellipsis,
              color: palette.onSurface,
              onPressed: () {
                final box = context.findRenderObject()! as RenderBox;
                unawaited(
                  state.showMenu(
                    box.localToGlobal(Offset(box.size.width - 40, 0)),
                    actions,
                    'Actions',
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
