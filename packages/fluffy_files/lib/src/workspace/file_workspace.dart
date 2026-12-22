import 'dart:async';
import 'dart:convert';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

import '../l10n.dart';
import 'file_ref.dart';
import 'source_status.dart';
import 'view_settings.dart';

part 'file_operations.dart';

/// Items waiting to be pasted. A cut moves them on paste.
@immutable
class FileClipboard {
  const FileClipboard(this.items, {required this.cut, this.from});

  final List<FileRef> items;
  final bool cut;

  /// The folder the items were in, when they share one.
  final ResourceId? from;
}

/// A folder whose contents changed through the workspace.
typedef FolderChange = ({SourceId source, ResourceId folder});

/// Shared by every Files window of one desktop: the sources, pins, clipboard,
/// running operations and undo. The host owns and disposes it.
class FileWorkspace extends ChangeNotifier {
  FileWorkspace({Iterable<FileSource> sources = const [], String? snapshot}) {
    for (final source in sources) {
      _sources[source.id] = source;
    }
    _restore(snapshot);
  }

  final _sources = <SourceId, FileSource>{};
  final _status = <SourceId, SourceStatus>{};
  final _pins = <FilePin>[];
  FileViewSettings _settings = const FileViewSettings();
  FilePanes _panes = const FilePanes();
  FileClipboard? _clipboard;
  final _operations = <FileOperation>[];
  final _undo = <_Undo>[];
  final _changes = StreamController<FolderChange>.broadcast();
  final _queues = <SourceId, Future<void>>{};
  bool _disposed = false;

  List<FileSource> get sources => List.unmodifiable(_sources.values);
  FileSource? source(SourceId id) => _sources[id];
  SourceStatus status(SourceId id) => _status[id] ?? const SourceStatus.ready();
  List<FilePin> get pins => List.unmodifiable(_pins);
  FileViewSettings get settings => _settings;
  FilePanes get panes => _panes;
  FileClipboard? get clipboard => _clipboard;
  List<FileOperation> get operations => List.unmodifiable(_operations);

  /// Folders changed by operations here, for browsers whose source cannot
  /// watch for changes itself.
  Stream<FolderChange> get changes => _changes.stream;

  void addSource(FileSource source) {
    _sources[source.id] = source;
    _notify();
  }

  void removeSource(SourceId id) {
    if (_sources.remove(id) == null) return;
    _status.remove(id);
    final clip = _clipboard;
    if (clip != null && clip.items.any((item) => item.source.id == id)) {
      _clipboard = null;
    }
    _notify();
  }

  void setStatus(SourceId id, SourceStatus status) {
    _status[id] = status;
    _notify();
  }

  bool isPinned(SourceId source, ResourceId id) =>
      _pins.contains(FilePin(source, id, ''));

  void pin(FileRef folder) {
    final pin = FilePin(folder.source.id, folder.id, folder.entry.name);
    if (_pins.contains(pin)) return;
    _pins.add(pin);
    _notify();
  }

  void unpin(SourceId source, ResourceId id) {
    _pins.remove(FilePin(source, id, ''));
    _notify();
  }

  void movePin(int from, int to) {
    if (from < 0 || from >= _pins.length) return;
    final pin = _pins.removeAt(from);
    _pins.insert(to.clamp(0, _pins.length), pin);
    _notify();
  }

  /// The default for new windows. Tabs copy it and report changes back.
  set settings(FileViewSettings value) {
    if (value == _settings) return;
    _settings = value;
    _notify();
  }

  /// The pane widths for new windows, as a browser last left them.
  set panes(FilePanes value) {
    if (value == _panes) return;
    _panes = value;
    _notify();
  }

  void setClipboard(
    List<FileRef> items, {
    required bool cut,
    ResourceId? from,
  }) {
    _clipboard = items.isEmpty
        ? null
        : FileClipboard(List.unmodifiable(items), cut: cut, from: from);
    _notify();
  }

  bool isCut(FileRef item) =>
      (_clipboard?.cut ?? false) && _clipboard!.items.contains(item);

  /// Pins, view settings and pane widths, for the host to store.
  String encode() => jsonEncode({
    'version': 1,
    'pins': [for (final pin in _pins) pin.toJson()],
    'settings': _settings.toJson(),
    'panes': _panes.toJson(),
  });

  void _restore(String? snapshot) {
    if (snapshot == null) return;
    try {
      final data = jsonDecode(snapshot);
      if (data is! Map) return;
      for (final pin in data['pins'] as List? ?? const []) {
        if (pin is Map &&
            pin['source'] is String &&
            pin['id'] is String &&
            pin['label'] is String) {
          final item = FilePin(
            SourceId(pin['source'] as String),
            ResourceId(pin['id'] as String),
            pin['label'] as String,
          );
          if (!_pins.contains(item)) _pins.add(item);
        }
      }
      _settings = FileViewSettings.fromJson(data['settings']);
      _panes = FilePanes.fromJson(data['panes']);
    } on FormatException {
      return;
    }
  }

  void _changed(SourceId source, ResourceId folder) {
    if (!_disposed) _changes.add((source: source, folder: folder));
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final operation in _operations) {
      operation.cancel();
    }
    unawaited(_changes.close());
    super.dispose();
  }
}
