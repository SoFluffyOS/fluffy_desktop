import 'dart:async';
import 'dart:convert';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

import '../l10n.dart';

part 'file_operations.dart';

/// An item together with the source it belongs to.
@immutable
class FileRef {
  const FileRef(this.source, this.entry);

  final FileSource source;
  final FileEntry entry;

  ResourceId get id => entry.id;

  @override
  bool operator ==(Object other) =>
      other is FileRef && other.source.id == source.id && other.id == id;

  @override
  int get hashCode => Object.hash(source.id, id);
}

/// A folder the user pinned to the sidebar.
@immutable
class FilePin {
  const FilePin(this.source, this.id, this.label);

  final SourceId source;
  final ResourceId id;
  final String label;

  Map<String, String> toJson() => {
    'source': source.value,
    'id': id.value,
    'label': label,
  };

  @override
  bool operator ==(Object other) =>
      other is FilePin && other.source == source && other.id == id;

  @override
  int get hashCode => Object.hash(source, id);
}

enum SourceState { ready, needsAccess, disconnected }

/// Why a source cannot be browsed right now, and what fixes it.
@immutable
class SourceStatus {
  const SourceStatus.ready()
    : state = SourceState.ready,
      fix = null,
      _fixLabel = null;

  /// [fixLabel] names the button that runs [fix]; Allow access by default.
  const SourceStatus.needsAccess({this.fix, this._fixLabel})
    : state = SourceState.needsAccess;

  /// [fixLabel] names the button that runs [fix]; Reconnect by default.
  const SourceStatus.disconnected({this.fix, this._fixLabel})
    : state = SourceState.disconnected;

  final SourceState state;
  final VoidCallback? fix;
  final String? _fixLabel;

  /// The host's name for [fix], or the desktop's own in the language on
  /// screen. Null while the source is ready.
  String? get fixLabel => switch (state) {
    SourceState.ready => null,
    SourceState.needsAccess => _fixLabel ?? desktopL10n().filesAllowAccess,
    SourceState.disconnected => _fixLabel ?? desktopL10n().filesReconnect,
  };

  bool get ready => state == SourceState.ready;
}

enum FileView { list, grid, details }

enum FileSort { name, modified, size, kind }

/// The widths of the Files sidebar and preview, and whether the sidebar
/// shows. New windows open with the last ones, and the snapshot keeps them.
@immutable
class FilePanes {
  const FilePanes({
    this.sidebar = 220,
    this.sidebarShown = true,
    this.preview = 340,
  });

  static const sidebarWidths = (min: 160.0, max: 360.0);
  static const previewWidths = (min: 240.0, max: 560.0);

  final double sidebar;
  final bool sidebarShown;
  final double preview;

  FilePanes copyWith({double? sidebar, bool? sidebarShown, double? preview}) =>
      FilePanes(
        sidebar: (sidebar ?? this.sidebar).clamp(
          sidebarWidths.min,
          sidebarWidths.max,
        ),
        sidebarShown: sidebarShown ?? this.sidebarShown,
        preview: (preview ?? this.preview).clamp(
          previewWidths.min,
          previewWidths.max,
        ),
      );

  Map<String, Object> toJson() => {
    'sidebar': sidebar,
    'sidebar_shown': sidebarShown,
    'preview': preview,
  };

  static FilePanes fromJson(Object? json) {
    if (json is! Map) return const FilePanes();
    double? width(Object? value) =>
        value is num && value.isFinite ? value.toDouble() : null;
    return const FilePanes().copyWith(
      sidebar: width(json['sidebar']),
      sidebarShown: json['sidebar_shown'] is bool
          ? json['sidebar_shown'] as bool
          : null,
      preview: width(json['preview']),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is FilePanes &&
      other.sidebar == sidebar &&
      other.sidebarShown == sidebarShown &&
      other.preview == preview;

  @override
  int get hashCode => Object.hash(sidebar, sidebarShown, preview);
}

/// How a tab shows a folder. New tabs copy the current tab's settings.
@immutable
class FileViewSettings {
  const FileViewSettings({
    this.view = FileView.grid,
    this.sort = FileSort.name,
    this.ascending = true,
    this.showHidden = false,
  });

  final FileView view;
  final FileSort sort;
  final bool ascending;
  final bool showHidden;

  FileViewSettings copyWith({
    FileView? view,
    FileSort? sort,
    bool? ascending,
    bool? showHidden,
  }) => FileViewSettings(
    view: view ?? this.view,
    sort: sort ?? this.sort,
    ascending: ascending ?? this.ascending,
    showHidden: showHidden ?? this.showHidden,
  );

  Map<String, Object> toJson() => {
    'view': view.name,
    'sort': sort.name,
    'ascending': ascending,
    'showHidden': showHidden,
  };

  static FileViewSettings fromJson(Object? json) {
    if (json is! Map) return const FileViewSettings();
    T pick<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    return FileViewSettings(
      view: pick(FileView.values, json['view'], FileView.grid),
      sort: pick(FileSort.values, json['sort'], FileSort.name),
      ascending: json['ascending'] != false,
      showHidden: json['showHidden'] == true,
    );
  }

  /// Folders first, then by [sort]. Names compare without case and with
  /// numbers in numeric order, so "Photo 2" comes before "Photo 10".
  List<FileEntry> arrange(Iterable<FileEntry> entries) {
    // Each name is lowercased once, not on every comparison, so folders with
    // tens of thousands of items still sort within a frame or two.
    final keyed = [
      for (final entry in entries)
        if (showHidden || !entry.hidden) (entry, entry.name.toLowerCase()),
    ];
    int compare((FileEntry, String) left, (FileEntry, String) right) {
      final (a, lowerA) = left;
      final (b, lowerB) = right;
      if (a.folder != b.folder) return a.folder ? -1 : 1;
      final order = switch (sort) {
        FileSort.name => 0,
        FileSort.modified => (a.modified ?? DateTime(0)).compareTo(
          b.modified ?? DateTime(0),
        ),
        FileSort.size => (a.size ?? -1).compareTo(b.size ?? -1),
        FileSort.kind =>
          a.kind.index.compareTo(b.kind.index) != 0
              ? a.kind.index.compareTo(b.kind.index)
              : a.extension.compareTo(b.extension),
      };
      final result = order != 0
          ? order
          : _naturalLower(lowerA, lowerB, a.name, b.name);
      return ascending ? result : -result;
    }

    keyed.sort(compare);
    return [for (final (entry, _) in keyed) entry];
  }
}

/// Compares names without case, with runs of digits compared as numbers.
int naturalCompare(String a, String b) =>
    _naturalLower(a.toLowerCase(), b.toLowerCase(), a, b);

bool _digit(int c) => c >= 48 && c <= 57;

int _naturalLower(String x, String y, String a, String b) {
  var i = 0;
  var j = 0;
  while (i < x.length && j < y.length) {
    final cx = x.codeUnitAt(i);
    final cy = y.codeUnitAt(j);
    if (_digit(cx) && _digit(cy)) {
      // Numbers of any length compare by value: without leading zeros, a
      // longer run is larger, and runs of one length compare digit by digit.
      while (i < x.length - 1 &&
          x.codeUnitAt(i) == 48 &&
          _digit(x.codeUnitAt(i + 1))) {
        i++;
      }
      while (j < y.length - 1 &&
          y.codeUnitAt(j) == 48 &&
          _digit(y.codeUnitAt(j + 1))) {
        j++;
      }
      var ei = i;
      var ej = j;
      while (ei < x.length && _digit(x.codeUnitAt(ei))) {
        ei++;
      }
      while (ej < y.length && _digit(y.codeUnitAt(ej))) {
        ej++;
      }
      final length = (ei - i).compareTo(ej - j);
      if (length != 0) return length;
      for (var k = 0; k < ei - i; k++) {
        final order = x.codeUnitAt(i + k).compareTo(y.codeUnitAt(j + k));
        if (order != 0) return order;
      }
      i = ei;
      j = ej;
      continue;
    }
    if (cx != cy) return cx.compareTo(cy);
    i++;
    j++;
  }
  final rest = (x.length - i).compareTo(y.length - j);
  return rest != 0 ? rest : a.compareTo(b);
}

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
