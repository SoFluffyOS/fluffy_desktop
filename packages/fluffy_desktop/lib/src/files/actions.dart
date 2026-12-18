part of 'file_browser.dart';

/// What an action does, so the toolbar and bars pick actions by it rather
/// than by their words.
enum _Do {
  open,
  openInTab,
  preview,
  wallpaper,
  cut,
  copy,
  pasteInto,
  rename,
  trash,
  deleteForever,
  pin,
  copyPath,
  restore,
  emptyTrash,
  refresh,
  newFolder,
  paste,
  undo,
  selectAll,
  view,
  sort,
  hidden,

  /// A tab's own menu, never picked by its id.
  tab,
}

/// One entry of the action table. The toolbar, menus, the touch selection
/// bar and the shortcuts all read the same entries. It's built each time
/// one shows, so its label is in the language on screen.
class _Action {
  const _Action(
    this.id,
    this.label,
    this.icon,
    this.run, {
    this.shortcut,
    this.group = false,
  });

  final _Do id;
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
    final l10n = desktopL10n();
    return [
      if (one != null)
        _Action(
          _Do.open,
          l10n.filesOpen,
          one.entry.folder ? LucideIcons.folderOpen : LucideIcons.externalLink,
          () => unawaited(_openItem(one)),
          shortcut: 'Enter',
        ),
      if (folders)
        _Action(
          _Do.openInTab,
          l10n.filesOpenInNewTab(items.length),
          LucideIcons.squarePlus,
          () => items.forEach(_openInTab),
          shortcut: _shortcut(FileShortcuts.openInTab),
        ),
      if (one != null && !one.entry.folder && source.can(FileCapability.read))
        _Action(
          _Do.preview,
          l10n.filesPreview,
          LucideIcons.eye,
          () => update(() => _preview = true),
          shortcut: _shortcut(FileShortcuts.preview),
        ),
      if (one != null && _canBeWallpaper(one))
        _Action(
          _Do.wallpaper,
          l10n.filesSetAsWallpaper,
          LucideIcons.wallpaper,
          () => unawaited(_setWallpaper(one)),
        ),
      _Action(
        _Do.cut,
        l10n.filesCut,
        LucideIcons.scissors,
        _DesktopFileBrowserState._canRemove(source)
            ? () => _copy(cut: true)
            : null,
        shortcut: 'Ctrl+X',
        group: true,
      ),
      _Action(
        _Do.copy,
        l10n.filesCopy,
        LucideIcons.copy,
        readable ? _copy : null,
        shortcut: 'Ctrl+C',
      ),
      if (one != null && one.entry.folder && _canPasteInto(source))
        _Action(
          _Do.pasteInto,
          l10n.filesPasteIntoFolder,
          LucideIcons.clipboardPaste,
          () => _paste(one),
        ),
      if (source.can(FileCapability.rename))
        _Action(
          _Do.rename,
          l10n.filesRename,
          LucideIcons.pencil,
          one == null ? null : _rename,
          shortcut: _shortcut(FileShortcuts.rename),
          group: true,
        ),
      if (source.can(FileCapability.trash))
        _Action(
          _Do.trash,
          source.can(FileCapability.restore)
              ? l10n.filesMoveToTrash
              : l10n.filesMoveToRecycleBin,
          LucideIcons.trash2,
          () => unawaited(_trash()),
          shortcut: 'Delete',
        ),
      if (source.can(FileCapability.delete))
        _Action(
          _Do.deleteForever,
          l10n.filesDeletePermanently,
          LucideIcons.ban,
          () => unawaited(_deleteForever()),
          shortcut: 'Shift+Delete',
          group:
              !source.can(FileCapability.trash) &&
              !source.can(FileCapability.rename),
        ),
      if (one != null && one.entry.folder)
        _Action(
          _Do.pin,
          pinned ? l10n.filesUnpinFromSidebar : l10n.filesPinToSidebar,
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => _togglePin(one),
          group: true,
        ),
      if (one != null && source.can(FileCapability.paths))
        _Action(
          _Do.copyPath,
          l10n.filesCopyPath,
          LucideIcons.link,
          () => _copyPath(one),
          group: !(one.entry.folder),
        ),
    ];
  }

  List<_Action> trashItemActions(_FileTab tab) {
    final tickets = tab.selectedTrash;
    if (tickets.isEmpty) return const [];
    final l10n = desktopL10n();
    return [
      _Action(
        _Do.restore,
        l10n.filesRestore,
        LucideIcons.archiveRestore,
        _restore,
      ),
      _Action(
        _Do.deleteForever,
        l10n.filesDeletePermanently,
        LucideIcons.ban,
        () => unawaited(_deleteForever()),
        shortcut: 'Delete',
      ),
    ];
  }

  String _pasteLabel() {
    final l10n = desktopL10n();
    final clip = workspace.clipboard;
    if (clip == null) return l10n.filesPaste;
    return clip.items.length == 1
        ? l10n.filesPasteNamed(clip.items.single.entry.name)
        : l10n.filesPasteCount(clip.items.length);
  }

  /// Actions for the folder itself, from its empty space.
  List<_Action> folderActions(_FileTab tab) {
    final l10n = desktopL10n();
    if (tab.place.trash) {
      return [
        _Action(
          _Do.emptyTrash,
          l10n.filesEmptyTrash,
          LucideIcons.trash2,
          tab.trashed.isEmpty ? null : () => unawaited(_emptyTrash()),
        ),
        _Action(
          _Do.refresh,
          l10n.filesRefresh,
          LucideIcons.refreshCw,
          () => unawaited(tab.refresh()),
          shortcut: _shortcut(FileShortcuts.refresh),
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
          _Do.newFolder,
          l10n.filesNewFolder,
          LucideIcons.folderPlus,
          () => unawaited(_newFolder()),
          shortcut: _shortcut(FileShortcuts.newFolder),
        ),
      if (_canPasteInto(source))
        _Action(
          _Do.paste,
          _pasteLabel(),
          LucideIcons.clipboardPaste,
          _paste,
          shortcut: 'Ctrl+V',
        ),
      if (workspace.canUndo)
        _Action(
          _Do.undo,
          workspace.undoLabel ?? l10n.filesUndo,
          LucideIcons.undo2,
          () => unawaited(_undo()),
          shortcut: 'Ctrl+Z',
        ),
      _Action(
        _Do.selectAll,
        l10n.filesSelectAll,
        LucideIcons.squareCheck,
        tab.entries.isEmpty ? null : tab.selectAll,
        shortcut: 'Ctrl+A',
      ),
      for (final (view, label, icon) in [
        (FileView.list, l10n.filesViewList, LucideIcons.list),
        (FileView.grid, l10n.filesViewGrid, LucideIcons.layoutGrid),
        (FileView.details, l10n.filesViewDetails, LucideIcons.table),
      ])
        _Action(
          _Do.view,
          label,
          settings.view == view ? LucideIcons.check : icon,
          () => _applySettings(settings.copyWith(view: view)),
          group: view == FileView.list,
        ),
      for (final (sort, label) in [
        (FileSort.name, l10n.filesSortByName),
        (FileSort.modified, l10n.filesSortByModified),
        (FileSort.size, l10n.filesSortBySize),
        (FileSort.kind, l10n.filesSortByType),
      ])
        _Action(
          _Do.sort,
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
        _Do.hidden,
        settings.showHidden ? l10n.filesHideHidden : l10n.filesShowHidden,
        settings.showHidden ? LucideIcons.eyeOff : LucideIcons.eye,
        () =>
            _applySettings(settings.copyWith(showHidden: !settings.showHidden)),
        shortcut: _shortcut(FileShortcuts.hidden),
        group: true,
      ),
      if (current != null && tab.trail.length > 1)
        _Action(
          _Do.pin,
          pinned ? l10n.filesUnpinFromSidebar : l10n.filesPinToSidebar,
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => _togglePin(current),
        ),
      if (current != null && source.can(FileCapability.paths))
        _Action(
          _Do.copyPath,
          l10n.filesCopyPath,
          LucideIcons.link,
          () => _copyPath(current),
        ),
      _Action(
        _Do.refresh,
        l10n.filesRefresh,
        LucideIcons.refreshCw,
        () => unawaited(tab.refresh()),
        shortcut: _shortcut(FileShortcuts.refresh),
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
    final l10n = context.desktopL10n;
    final selected = tab.selection.isNotEmpty;
    final List<_Action> actions;
    if (!state.workspace.status(tab.source.id).ready) {
      actions = const [];
    } else if (selected && !compact) {
      // On a phone the bar under the folder has the selection's actions.
      actions = state.itemActions(tab).where((a) => a.run != null).toList();
    } else if (tab.place.trash) {
      actions = state.folderActions(tab).take(1).toList();
    } else {
      final all = state.folderActions(tab);
      actions = all
          .where(
            (a) =>
                a.run != null &&
                const {_Do.newFolder, _Do.paste, _Do.undo}.contains(a.id),
          )
          .toList();
    }
    return SizedBox(
      height: _grown(context, 40),
      child: Row(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  // A phone scrolls its icons; a desktop shows the actions
                  // that fit whole, and the rest wait in More actions.
                  for (final action
                      in compact
                          ? actions
                          : _fitting(context, actions, box.maxWidth - 16))
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 2),
                        child: DesktopButton(
                          onPressed: action.run,
                          tooltip: switch (action.shortcut) {
                            final keys? => l10n.withKeys(action.label, keys),
                            null => action.label,
                          },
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
          ),
          if (selected && !compact)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DesktopIconButton(
                label: l10n.filesMoreActions,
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
                      l10n.filesActions,
                    ),
                  );
                },
              ),
            ),
          if (!tab.place.trash) ...[
            _menuButton(
              context,
              tooltip: l10n.filesSort,
              icon: tab.settings.ascending
                  ? LucideIcons.arrowDownAZ
                  : LucideIcons.arrowUpAZ,
              text: compact
                  ? null
                  : switch (tab.settings.sort) {
                      FileSort.name => l10n.filesName,
                      FileSort.modified => l10n.filesDateModified,
                      FileSort.size => l10n.filesSize,
                      FileSort.kind => l10n.filesType,
                    },
              actions: () => state
                  .folderActions(tab)
                  .where((a) => a.id == _Do.sort)
                  .toList(),
            ),
            _menuButton(
              context,
              tooltip: l10n.filesView,
              icon: switch (tab.settings.view) {
                FileView.list => LucideIcons.list,
                FileView.grid => LucideIcons.layoutGrid,
                FileView.details => LucideIcons.table,
              },
              actions: () {
                final all = state.folderActions(tab);
                return [
                  ...all.where((a) => a.id == _Do.view),
                  ...all.where((a) => a.id == _Do.hidden),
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
        semanticLabel: text == null
            ? tooltip
            : context.desktopL10n.filesMenuValue(tooltip, text),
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
    final l10n = context.desktopL10n;
    final actions = state.itemActions(tab).where((a) => a.run != null).toList();
    const quick = {
      _Do.cut,
      _Do.copy,
      _Do.rename,
      _Do.trash,
      _Do.restore,
      _Do.deleteForever,
      _Do.open,
    };
    final shown = actions.where((a) => quick.contains(a.id)).take(4).toList();
    final inset = MediaQuery.paddingOf(context).bottom;
    Widget button(
      String label,
      IconData icon,
      VoidCallback? run,
      Color color,
    ) => DesktopIconButton(
      label: label,
      icon: icon,
      color: color,
      size: _barHeight - 4,
      iconSize: 18,
      onPressed: run,
    );
    return Container(
      // The status bar's height, so selecting never moves the items.
      height: _grown(context, _barHeight) + inset,
      decoration: BoxDecoration(
        color: palette.raised,
        border: Border(top: BorderSide(color: palette.hairline)),
      ),
      padding: EdgeInsets.fromLTRB(4, 0, 4, inset),
      child: Row(
        children: [
          button(
            l10n.filesClearSelection,
            LucideIcons.x,
            tab.clearSelection,
            palette.secondaryText,
          ),
          Expanded(
            child: Text(
              l10n.filesSelected(tab.selection.length),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          for (final action in shown)
            button(action.label, action.icon, action.run, palette.onSurface),
          button(l10n.filesMoreActions, LucideIcons.ellipsis, () {
            final box = context.findRenderObject()! as RenderBox;
            unawaited(
              state.showMenu(
                box.localToGlobal(Offset(box.size.width - 40, 0)),
                actions,
                l10n.filesActions,
              ),
            );
          }, palette.onSurface),
        ],
      ),
    );
  }
}

/// The leading [actions] whose labelled buttons fit in [width].
List<_Action> _fitting(
  BuildContext context,
  List<_Action> actions,
  double width,
) {
  final style = DefaultTextStyle.of(context).style
      .merge(const TextStyle(fontSize: 13));
  final scaler = MediaQuery.textScalerOf(context);
  final shown = <_Action>[];
  var used = 0.0;
  for (final action in actions) {
    final label = TextPainter(
      text: TextSpan(text: action.label, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    // Padding, icon, gap, label, and the space after the button.
    used += 8 + 16 + 6 + label.width + 8 + 2;
    label.dispose();
    if (used > width) break;
    shown.add(action);
  }
  return shown;
}
