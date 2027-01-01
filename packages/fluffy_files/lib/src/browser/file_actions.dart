import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';
import '../workspace/file_workspace.dart';
import '../workspace/view_settings.dart';
import 'browser_tab.dart';
import 'file_browser.dart';
import 'shortcuts.dart';
import 'file_commands.dart';
import 'file_keys.dart';
import 'file_program.dart';

/// What an action does, so the toolbar and bars pick actions by it rather
/// than by their words.
enum FileActionId {
  open,
  openWith,
  openInTab,
  openItsFolder,
  preview,
  share,
  wallpaper,
  cut,
  copy,
  pasteInto,
  rename,
  trash,
  deleteForever,
  extract,
  compress,
  pin,
  copyPath,
  properties,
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
class FileAction {
  const FileAction(
    this.id,
    this.label,
    this.icon,
    this.run, {
    this.shortcut,
    this.group = false,
    this.children = const [],
  });

  final FileActionId id;
  final String label;
  final IconData icon;

  /// Null when the action does not apply right now.
  final VoidCallback? run;
  final String? shortcut;

  /// Starts a new group in menus.
  final bool group;

  /// A submenu's entries, which the action opens in menus. Bars leave such
  /// an action to their menu.
  final List<MenuEntry> children;

  MenuEntry entry({bool first = false}) => MenuEntry(
    label: label,
    icon: icon,
    shortcut: shortcut,
    startsGroup: group && !first,
    onSelected: run ?? () {},
    children: children,
  );
}

extension FileBrowserActions on FileBrowserState {
  /// Actions for the selected items.
  List<FileAction> itemActions(BrowserTab tab) {
    if (tab.place.trash) return trashItemActions(tab);
    final items = tab.selected;
    if (items.isEmpty) return const [];
    final source = tab.source;
    final one = items.length == 1 ? items.single : null;
    final folders = items.every((item) => item.entry.folder);
    final pinned = one != null && workspace.isPinned(source.id, one.id);
    final readable =
        source.can(FileCapability.read) || source.can(FileCapability.copy);
    final programs = one == null || one.entry.folder
        ? const <FileProgram>[]
        : widget.programs?.call(one) ?? const <FileProgram>[];
    final l10n = filesL10n();
    return [
      if (one != null)
        FileAction(
          FileActionId.open,
          l10n.filesOpen,
          one.entry.folder ? LucideIcons.folderOpen : LucideIcons.externalLink,
          () => unawaited(openItem(one)),
          shortcut: 'Enter',
        ),
      if (programs.isNotEmpty)
        FileAction(
          FileActionId.openWith,
          l10n.filesOpenWith,
          LucideIcons.appWindow,
          () {},
          children: [
            for (final program in programs)
              MenuEntry(
                label: program.label,
                onSelected: () => unawaited(openWith(program)),
              ),
          ],
        ),
      if (one?.folder != null)
        FileAction(
          FileActionId.openItsFolder,
          l10n.filesOpenItsFolder,
          LucideIcons.folderSearch,
          () => openItsFolder(one!),
        ),
      if (canExtract(items))
        FileAction(
          FileActionId.extract,
          l10n.filesExtract,
          LucideIcons.packageOpen,
          extractSelection,
        ),
      if (folders)
        FileAction(
          FileActionId.openInTab,
          l10n.filesOpenInNewTab(items.length),
          LucideIcons.squarePlus,
          () => items.forEach(openInTab),
          shortcut: shortcutOf(FileShortcuts.openInTab),
        ),
      if (one != null && !one.entry.folder && source.can(FileCapability.read))
        FileAction(
          FileActionId.preview,
          l10n.filesPreview,
          LucideIcons.eye,
          () => update(() => previewing = true),
          shortcut: shortcutOf(FileShortcuts.preview),
        ),
      if (widget.onShare != null && items.every((item) => !item.entry.folder))
        FileAction(
          FileActionId.share,
          l10n.filesShare,
          LucideIcons.share2,
          () => unawaited(shareSelection()),
        ),
      if (one != null && canBeWallpaper(one))
        FileAction(
          FileActionId.wallpaper,
          l10n.filesSetAsWallpaper,
          LucideIcons.wallpaper,
          () => unawaited(setWallpaper(one)),
        ),
      FileAction(
        FileActionId.cut,
        l10n.filesCut,
        LucideIcons.scissors,
        FileCommands.canRemove(source) ? () => copySelection(cut: true) : null,
        shortcut: 'Ctrl+X',
        group: true,
      ),
      FileAction(
        FileActionId.copy,
        l10n.filesCopy,
        LucideIcons.copy,
        readable ? copySelection : null,
        shortcut: 'Ctrl+C',
      ),
      if (one != null && one.entry.folder && canPasteInto(source))
        FileAction(
          FileActionId.pasteInto,
          l10n.filesPasteIntoFolder,
          LucideIcons.clipboardPaste,
          () => paste(one),
        ),
      if (source.can(FileCapability.rename))
        FileAction(
          FileActionId.rename,
          l10n.filesRename,
          LucideIcons.pencil,
          one == null ? null : renameSelected,
          shortcut: shortcutOf(FileShortcuts.rename),
          group: true,
        ),
      if (source.can(FileCapability.zip))
        FileAction(
          FileActionId.compress,
          l10n.filesCompress,
          LucideIcons.fileArchive,
          compressSelection,
        ),
      if (source.can(FileCapability.trash))
        FileAction(
          FileActionId.trash,
          source.can(FileCapability.restore)
              ? l10n.filesMoveToTrash
              : l10n.filesMoveToRecycleBin,
          LucideIcons.trash2,
          () => unawaited(trashSelection()),
          shortcut: 'Delete',
        ),
      if (source.can(FileCapability.delete))
        FileAction(
          FileActionId.deleteForever,
          l10n.filesDeletePermanently,
          LucideIcons.ban,
          () => unawaited(deleteForever()),
          shortcut: 'Shift+Delete',
          group:
              !source.can(FileCapability.trash) &&
              !source.can(FileCapability.rename),
        ),
      if (one != null && one.entry.folder)
        FileAction(
          FileActionId.pin,
          pinned ? l10n.filesUnpinFromSidebar : l10n.filesPinToSidebar,
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => togglePin(one),
          group: true,
        ),
      if (one != null && source.can(FileCapability.paths))
        FileAction(
          FileActionId.copyPath,
          l10n.filesCopyPath,
          LucideIcons.link,
          () => copyPath(one),
          group: !(one.entry.folder),
        ),
      FileAction(
        FileActionId.properties,
        l10n.filesProperties,
        LucideIcons.info,
        () => showPropertiesOf(tab),
        shortcut: shortcutOf(FileShortcuts.properties),
        group: true,
      ),
    ];
  }

  List<FileAction> trashItemActions(BrowserTab tab) {
    final tickets = tab.selectedTrash;
    if (tickets.isEmpty) return const [];
    final l10n = filesL10n();
    return [
      FileAction(
        FileActionId.restore,
        l10n.filesRestore,
        LucideIcons.archiveRestore,
        restoreSelection,
      ),
      FileAction(
        FileActionId.deleteForever,
        l10n.filesDeletePermanently,
        LucideIcons.ban,
        () => unawaited(deleteForever()),
        shortcut: 'Delete',
      ),
    ];
  }

  String pasteLabel() {
    final l10n = filesL10n();
    final clip = workspace.clipboard;
    if (clip == null) return l10n.filesPaste;
    return clip.items.length == 1
        ? l10n.filesPasteNamed(clip.items.single.entry.name)
        : l10n.filesPasteCount(clip.items.length);
  }

  /// Actions for the folder itself, from its empty space.
  List<FileAction> folderActions(BrowserTab tab) {
    final l10n = filesL10n();
    if (tab.place.trash) {
      return [
        FileAction(
          FileActionId.emptyTrash,
          l10n.filesEmptyTrash,
          LucideIcons.trash2,
          tab.trashed.isEmpty ? null : () => unawaited(emptyTrash()),
        ),
        FileAction(
          FileActionId.refresh,
          l10n.filesRefresh,
          LucideIcons.refreshCw,
          () => unawaited(tab.refresh()),
          shortcut: shortcutOf(FileShortcuts.refresh),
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
        FileAction(
          FileActionId.newFolder,
          l10n.filesNewFolder,
          LucideIcons.folderPlus,
          () => unawaited(newFolder()),
          shortcut: shortcutOf(FileShortcuts.newFolder),
        ),
      if (canPasteInto(source))
        FileAction(
          FileActionId.paste,
          pasteLabel(),
          LucideIcons.clipboardPaste,
          paste,
          shortcut: 'Ctrl+V',
        ),
      if (workspace.canUndo)
        FileAction(
          FileActionId.undo,
          workspace.undoLabel ?? l10n.filesUndo,
          LucideIcons.undo2,
          () => unawaited(undo()),
          shortcut: 'Ctrl+Z',
        ),
      FileAction(
        FileActionId.selectAll,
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
        FileAction(
          FileActionId.view,
          label,
          settings.view == view ? LucideIcons.check : icon,
          () => applySettings(settings.copyWith(view: view)),
          group: view == FileView.list,
        ),
      for (final (sort, label) in [
        (FileSort.name, l10n.filesSortByName),
        (FileSort.modified, l10n.filesSortByModified),
        (FileSort.size, l10n.filesSortBySize),
        (FileSort.kind, l10n.filesSortByType),
      ])
        FileAction(
          FileActionId.sort,
          label,
          settings.sort == sort
              ? (settings.ascending
                    ? LucideIcons.arrowDownAZ
                    : LucideIcons.arrowUpAZ)
              : LucideIcons.arrowDownAZ,
          () => applySettings(
            settings.sort == sort
                ? settings.copyWith(ascending: !settings.ascending)
                : settings.copyWith(
                    sort: sort,
                    ascending: sort == FileSort.name,
                  ),
          ),
          group: sort == FileSort.name,
        ),
      FileAction(
        FileActionId.hidden,
        settings.showHidden ? l10n.filesHideHidden : l10n.filesShowHidden,
        settings.showHidden ? LucideIcons.eyeOff : LucideIcons.eye,
        () =>
            applySettings(settings.copyWith(showHidden: !settings.showHidden)),
        shortcut: shortcutOf(FileShortcuts.hidden),
        group: true,
      ),
      if (current != null && tab.trail.length > 1)
        FileAction(
          FileActionId.pin,
          pinned ? l10n.filesUnpinFromSidebar : l10n.filesPinToSidebar,
          pinned ? LucideIcons.pinOff : LucideIcons.pin,
          () => togglePin(current),
        ),
      if (current != null && source.can(FileCapability.paths))
        FileAction(
          FileActionId.copyPath,
          l10n.filesCopyPath,
          LucideIcons.link,
          () => copyPath(current),
        ),
      FileAction(
        FileActionId.refresh,
        l10n.filesRefresh,
        LucideIcons.refreshCw,
        () => unawaited(tab.refresh()),
        shortcut: shortcutOf(FileShortcuts.refresh),
      ),
      if (current != null)
        FileAction(
          FileActionId.properties,
          l10n.filesProperties,
          LucideIcons.info,
          () => showPropertiesOf(tab),
          shortcut: shortcutOf(FileShortcuts.properties),
          group: true,
        ),
    ];
  }

  Future<void> showMenu(
    Offset position,
    List<FileAction> actions,
    String label,
  ) {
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
