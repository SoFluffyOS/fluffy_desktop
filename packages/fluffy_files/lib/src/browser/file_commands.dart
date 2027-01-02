import 'dart:async';
import 'dart:typed_data';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';

import '../common/formatting.dart';
import '../dialogs/confirm.dart';
import '../dialogs/conflict.dart';
import '../dialogs/failures.dart';
import '../dialogs/password.dart';
import '../dialogs/properties.dart';
import '../l10n.dart';
import '../workspace/file_ref.dart';
import '../workspace/file_workspace.dart';
import '../workspace/view_settings.dart';
import 'wallpaper_scope.dart';
import 'browser_tab.dart';
import 'file_browser.dart';

/// What the browser does to files: copy, move, delete, rename and the rest.
/// Each asks first where it must, and reports what failed.
extension FileCommands on FileBrowserState {
  ConflictResolver get _resolve =>
      (conflict) => askConflict(context, conflict);

  void _track(FileOperation operation) {
    update(() {});
    unawaited(
      operation.finished.then((_) {
        if (!mounted) return;
        update(() {});
        if (operation.failures.isNotEmpty &&
            operation.state != OperationState.cancelled) {
          unawaited(showFailures(context, operation));
        }
      }),
    );
  }

  void copySelection({bool cut = false}) {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final items = tab.selected;
    if (items.isEmpty) return;
    if (cut && !items.every((i) => canRemove(i.source))) return;
    workspace.setClipboard(items, cut: cut, from: tab.place.folder);
  }

  static bool canRemove(FileSource source) =>
      source.can(FileCapability.move) || source.can(FileCapability.delete);

  bool canPasteInto(FileSource target) {
    final clip = workspace.clipboard;
    if (clip == null || clip.items.isEmpty) return false;
    final same = clip.items.every((i) => i.source.id == target.id);
    if (same) {
      return target.can(clip.cut ? FileCapability.move : FileCapability.copy);
    }
    return target.can(FileCapability.write) &&
        target.can(FileCapability.createFolder) &&
        clip.items.every((i) => i.source.can(FileCapability.read));
  }

  void paste([FileRef? into]) {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final target = into?.source ?? tab.source;
    final folder = into?.id ?? tab.place.folder;
    if (!canPasteInto(target)) return;
    final operation = workspace.paste(
      target,
      folder,
      resolve: _resolve,
      targetLabel: into?.entry.name ?? tab.title,
    );
    if (operation != null) _track(operation);
  }

  void dropFiles(
    List<FileRef> items,
    FileSource target,
    ResourceId folder,
    String label, {
    bool copy = false,
  }) {
    if (items.isEmpty) return;
    final same = items.every((i) => i.source.id == target.id);
    final move = same && !copy;
    if (items.any((i) => i.id == folder && i.source.id == target.id)) return;
    final operation = (move ? workspace.move : workspace.copy)(
      items,
      target,
      folder,
      resolve: _resolve,
      targetLabel: label,
      from: tab?.source.id == items.first.source.id ? tab?.place.folder : null,
    );
    _track(operation);
  }

  /// Whether all of [items] are archives this place can unpack.
  bool canExtract(List<FileRef> items) =>
      items.isNotEmpty &&
      items.every(
        (item) =>
            !item.entry.folder &&
            packingOf(item.entry.name) != null &&
            item.source.can(FileCapability.zip),
      );

  void extractSelection() => extractFiles(tab?.selected ?? const []);

  void extractFiles(List<FileRef> items) {
    final tab = this.tab;
    if (tab == null || tab.place.trash || !canExtract(items)) return;
    // Something a search found comes out where it is.
    final folder = items.first.folder ?? tab.place.folder;
    // In a narrow window the selection's bar hides how far it is.
    tab.clearSelection();
    _track(
      workspace.extract(
        items,
        folder,
        password: (item, {required wrong}) async => mounted
            ? askPassword(context, item.entry.name, wrong: wrong)
            : null,
        onMade: (made) => unawaited(_show(tab, folder, made)),
      ),
    );
  }

  void compressSelection() {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final items = tab.selected;
    if (items.isEmpty || !tab.source.can(FileCapability.zip)) return;
    final one = items.length == 1 ? items.single.entry : null;
    final dot = one == null || one.folder ? -1 : one.name.lastIndexOf('.');
    final stem = dot > 0
        ? one!.name.substring(0, dot)
        : one?.name ?? filesL10n().filesArchiveName;
    final folder = tab.place.folder;
    tab.clearSelection();
    _track(
      workspace.compress(
        items,
        folder,
        '$stem.zip',
        onMade: (made) => unawaited(_show(tab, folder, made)),
      ),
    );
  }

  /// Selects what was [made], unless the tab went elsewhere meanwhile.
  Future<void> _show(BrowserTab tab, ResourceId folder, FileEntry made) async {
    bool there() => mounted && !tab.place.trash && tab.place.folder == folder;
    if (!there()) return;
    await tab.refresh();
    if (there()) tab.reveal(made.id);
  }

  Future<void> trashSelection() async {
    final tab = this.tab;
    if (tab == null || tab.place.trash) return;
    final items = tab.selected;
    if (items.isEmpty) return;
    if (!tab.source.can(FileCapability.trash)) {
      await deleteForever();
      return;
    }
    if (!tab.source.can(FileCapability.restore)) {
      // The system trash keeps the items, but undo cannot bring them back.
      final l10n = filesL10n();
      final ok = await confirmAction(
        context,
        title: items.length == 1
            ? l10n.filesRecycleOneTitle(items.single.entry.name)
            : l10n.filesRecycleManyTitle(items.length),
        body: l10n.filesRecycleBody,
        action: l10n.filesMoveToRecycleBin,
      );
      if (!ok) return;
    }
    _track(workspace.trash(items, from: tab.place.folder));
  }

  Future<void> deleteForever() async {
    final tab = this.tab;
    if (tab == null) return;
    final l10n = filesL10n();
    if (tab.place.trash) {
      final tickets = tab.selectedTrash;
      if (tickets.isEmpty) return;
      final ok = await confirmAction(
        context,
        title: tickets.length == 1
            ? l10n.filesDeleteOneTitle(tickets.single.name)
            : l10n.filesDeleteManyTitle(tickets.length),
        body: l10n.filesCantUndo,
        action: l10n.filesDelete,
        destructive: true,
      );
      if (ok) _track(workspace.purge(tab.source, tickets));
      return;
    }
    final items = tab.selected;
    if (items.isEmpty || !tab.source.can(FileCapability.delete)) return;
    final ok = await confirmAction(
      context,
      title: items.length == 1
          ? l10n.filesDeleteOneTitle(items.single.entry.name)
          : l10n.filesDeleteManyTitle(items.length),
      body: l10n.filesDeleteForeverBody,
      action: l10n.filesDelete,
      destructive: true,
    );
    if (ok) _track(workspace.delete(items, from: tab.place.folder));
  }

  Future<void> emptyTrash() async {
    final tab = this.tab;
    if (tab == null || !tab.place.trash || tab.trashed.isEmpty) return;
    final l10n = filesL10n();
    final ok = await confirmAction(
      context,
      title: l10n.filesEmptyTrashTitle(tab.source.label),
      body: l10n.filesEmptyTrashBody(tab.trashed.length),
      action: l10n.filesEmptyTrash,
      destructive: true,
    );
    if (ok) _track(workspace.purge(tab.source, tab.trashed));
  }

  void restoreSelection() {
    final tab = this.tab;
    if (tab == null || !tab.place.trash) return;
    final tickets = tab.selectedTrash;
    if (tickets.isNotEmpty) _track(workspace.restore(tab.source, tickets));
  }

  Future<void> newFolder() async {
    final tab = this.tab;
    if (tab == null ||
        tab.place.trash ||
        !tab.source.can(FileCapability.createFolder)) {
      return;
    }
    final taken = {for (final e in tab.entries) e.name.toLowerCase()};
    final l10n = filesL10n();
    var name = l10n.filesNewFolderName;
    for (var n = 2; taken.contains(name.toLowerCase()); n++) {
      name = l10n.filesNewFolderNumbered(n);
    }
    try {
      final folder = await workspace.createFolder(
        tab.source,
        tab.place.folder,
        name,
      );
      await tab.refresh();
      tab.startRename(folder.id);
    } on Object catch (error) {
      if (mounted) {
        showNotice(context, problemText(FileProblem.from(error), name: name));
      }
    }
  }

  void renameSelected() {
    final tab = this.tab;
    final items = tab?.selected ?? const [];
    if (tab == null ||
        items.length != 1 ||
        !tab.source.can(FileCapability.rename)) {
      return;
    }
    tab.startRename(items.single.id);
  }

  Future<void> commitRename(FileRef item, String name) async {
    final tab = this.tab;
    tab?.stopRename();
    final trimmed = name.trim();
    if (tab == null || trimmed.isEmpty || trimmed == item.entry.name) {
      focus.requestFocus();
      return;
    }
    try {
      final renamed = await workspace.rename(
        item,
        trimmed,
        from: item.folder ?? tab.place.folder,
      );
      tab.renamed(item.id, renamed);
      await tab.refresh();
      tab.reveal(renamed.id);
    } on Object catch (error) {
      if (mounted) {
        showNotice(
          context,
          problemText(FileProblem.from(error), name: trimmed),
        );
      }
    }
    focus.requestFocus();
  }

  Future<void> undo() async {
    if (!workspace.canUndo) return;
    final problem = await workspace.undo();
    if (problem != null && mounted) {
      showNotice(context, filesL10n().filesUndoFailed(problemText(problem)));
    }
  }

  void togglePin(FileRef folder) {
    if (workspace.isPinned(folder.source.id, folder.id)) {
      workspace.unpin(folder.source.id, folder.id);
    } else {
      workspace.pin(folder);
    }
  }

  bool canBeWallpaper(FileRef item) =>
      FileWallpaperScope.of(context) != null &&
      item.entry.kind == FileKind.image &&
      !const {'svg', 'heic', 'heif'}.contains(item.entry.extension) &&
      (item.entry.size ?? 0) <= FileWallpaperScope.of(context)!.maxBytes &&
      item.source.can(FileCapability.read);

  Future<void> setWallpaper(FileRef item) async {
    final pictures = FileWallpaperScope.of(context);
    if (pictures == null) return;
    final name = item.entry.name;
    try {
      final builder = BytesBuilder(copy: false);
      await for (final chunk in item.source.openRead(item.id)) {
        builder.add(chunk);
        if (builder.length > pictures.maxBytes) {
          if (mounted) {
            showNotice(context, filesL10n().filesTooLargeForWallpaper(name));
          }
          return;
        }
      }
      if (await pictures.use(builder.takeBytes()) || !mounted) return;
      showNotice(context, filesL10n().filesNotAWallpaper(name));
    } on Object catch (error) {
      if (mounted) {
        showNotice(context, problemText(FileProblem.from(error), name: name));
      }
    }
  }

  /// Tells about the selected items, or else about the folder itself.
  void showPropertiesOf(BrowserTab tab) {
    final current = tab.current;
    final items = tab.selected;
    if (items.isEmpty && current == null) return;
    final trail = tab.trail;
    final parent = items.isNotEmpty
        ? items.first.folder ?? tab.place.folder
        : trail.length > 1
        ? trail[trail.length - 2].id
        : null;
    unawaited(
      showProperties(
        context,
        items.isEmpty ? [current!] : items,
        location: parent == null ? null : tab.source.pathOf(parent),
      ),
    );
  }

  void copyPath(FileRef item) {
    final path = item.source.pathOf(item.id);
    if (path != null) unawaited(Clipboard.setData(ClipboardData(text: path)));
  }

  void applySettings(FileViewSettings settings) {
    tab?.apply(settings);
    workspace.settings = settings;
  }
}
