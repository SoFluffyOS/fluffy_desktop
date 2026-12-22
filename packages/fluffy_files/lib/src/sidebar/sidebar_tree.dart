import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_file_tree/fluffy_file_tree.dart'
    show
        FileTreeChange,
        FileTreeChangeKind,
        FileTreeController,
        FileTreeEntry,
        FileTreeSource;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../browser/browser_tab.dart';
import '../workspace/file_workspace.dart';

/// A source's folders for the sidebar's tree: folders only, kept up to date
/// by the source's own watch and by the workspace's operations, for sources
/// that cannot watch.
class _FolderTreeSource extends FileTreeSource {
  const _FolderTreeSource(this.workspace, this.source);

  final FileWorkspace workspace;
  final FileSource source;

  @override
  Future<List<FileTreeEntry>> list(String folderId) async => [
    for (final entry in await source.list(ResourceId(folderId)))
      if (entry.folder) _entryOf(entry),
  ];

  @override
  Future<FileTreeEntry> stat(String id) async =>
      _entryOf(await source.stat(ResourceId(id)));

  static FileTreeEntry _entryOf(FileEntry entry) => FileTreeEntry(
    id: entry.id.value,
    name: entry.name,
    isFolder: entry.folder,
    isHidden: entry.hidden,
    modified: entry.modified,
  );

  @override
  Stream<FileTreeChange> watch(String folderId) {
    final folder = ResourceId(folderId);
    final change = FileTreeChange(
      FileTreeChangeKind.unknown,
      folderId: folderId,
    );
    final subscriptions = <StreamSubscription<Object?>>[];
    late final StreamController<FileTreeChange> changes;
    changes = StreamController<FileTreeChange>(
      onListen: () {
        subscriptions
          ..add(
            source
                .watch(folder)
                .listen((_) => changes.add(change), onError: (Object _) {}),
          )
          ..add(
            workspace.changes
                .where((c) => c.source == source.id && c.folder == folder)
                .listen((_) => changes.add(change)),
          );
      },
      onCancel: () => Future.wait([for (final s in subscriptions) s.cancel()]),
    );
    return changes.stream;
  }
}

/// What is open in the sidebar's tree: one controller for each row opened,
/// kept by the window, so folders stay open across tabs and when the phone
/// drawer closes.
class SidebarTrees extends ChangeNotifier {
  SidebarTrees(this.workspace);

  final FileWorkspace workspace;
  final _trees = <String, FileTreeController>{};
  final _open = <String>{};
  bool _showHidden = false;
  bool _disposed = false;

  /// A row's key: the same folder pinned and listed under its source opens
  /// on its own in each place.
  static String keyOf(String section, BrowserPlace place) =>
      '$section\u0000${place.source.id.value}\u0000${place.folder.value}';

  bool isOpen(String key) => _open.contains(key);

  /// The tree under the row [key] while it is open.
  FileTreeController? treeOf(String key) =>
      _open.contains(key) ? _trees[key] : null;

  void toggle(String key, BrowserPlace place) {
    if (_open.remove(key)) {
      notifyListeners();
      return;
    }
    open(key, place);
  }

  void open(String key, BrowserPlace place) {
    if (!_open.add(key)) return;
    _trees.putIfAbsent(
      key,
      () => FileTreeController(
        source: _FolderTreeSource(workspace, place.source),
        rootId: place.folder.value,
        showHidden: _showHidden,
      )..addListener(_changed),
    );
    notifyListeners();
  }

  /// Follows the current tab's hidden-files setting.
  bool get showHidden => _showHidden;
  set showHidden(bool value) {
    if (value == _showHidden) return;
    _showHidden = value;
    for (final tree in _trees.values) {
      tree.showHidden = value;
    }
  }

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final tree in _trees.values) {
      tree.dispose();
    }
    super.dispose();
  }
}
