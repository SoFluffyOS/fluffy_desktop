import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../l10n.dart';
import '../workspace/file_ref.dart';
import '../workspace/file_workspace.dart';
import '../workspace/view_settings.dart';

/// A folder of one source, or that source's trash.
@immutable
class BrowserPlace {
  const BrowserPlace(this.source, this.folder, {this.trash = false});

  final FileSource source;
  final ResourceId folder;
  final bool trash;

  @override
  bool operator ==(Object other) =>
      other is BrowserPlace &&
      other.source.id == source.id &&
      other.folder == folder &&
      other.trash == trash;

  @override
  int get hashCode => Object.hash(source.id, folder, trash);
}

/// One tab: where it is, how it got there, what it shows and what is
/// selected. Each tab loads and watches its own folder.
class BrowserTab extends ChangeNotifier {
  BrowserTab(this.workspace, BrowserPlace place, this.settings) {
    _history.add(place);
    _changes = workspace.changes.listen(_onChange);
    unawaited(_load());
  }

  final FileWorkspace workspace;
  final _history = <BrowserPlace>[];
  int _index = 0;
  FileViewSettings settings;

  List<FileEntry>? _entries;
  List<FileEntry> _arranged = const [];
  List<FileEntry> _visible = const [];
  int _hidden = 0;
  List<TrashTicket> _trashed = const [];
  List<FileEntry> _trail = const [];
  FileProblem? _problem;
  bool _loading = false;
  int _generation = 0;
  String _filter = '';
  StreamSubscription<void>? _watch;
  StreamSubscription<FolderChange>? _changes;
  Timer? _debounce;
  DateTime? _changedSince;
  Future<void>? _refreshing;
  bool _refreshAgain = false;
  bool _disposed = false;

  final selection = <ResourceId>{};
  ResourceId? anchor;
  ResourceId? focus;
  ResourceId? renaming;

  /// Touch selection mode: taps toggle instead of opening.
  bool selecting = false;

  String _typed = '';
  DateTime _typedAt = DateTime(0);

  BrowserPlace get place => _history[_index];
  FileSource get source => place.source;
  bool get canBack => _index > 0;
  bool get canForward => _index + 1 < _history.length;
  bool get loading => _loading;
  FileProblem? get problem => _problem;
  List<FileEntry> get entries => _visible;
  List<TrashTicket> get trashed => _trashed;
  List<FileEntry> get trail => _trail;
  String get filter => _filter;
  bool get loaded => _entries != null || place.trash;

  /// Items hidden by the hidden-files setting, for the status bar.
  int get hiddenCount => settings.showHidden ? 0 : _hidden;

  String get title {
    if (place.trash) return filesL10n().filesTrash;
    if (_trail.isNotEmpty) return _trail.last.name;
    return place.folder == source.root ? source.label : '…';
  }

  List<FileRef> get selected => [
    for (final entry in _visible)
      if (selection.contains(entry.id)) FileRef(source, entry),
  ];

  List<TrashTicket> get selectedTrash => [
    for (final ticket in _trashed)
      if (selection.contains(ResourceId(ticket.token))) ticket,
  ];

  FileRef? get current => _trail.isEmpty ? null : FileRef(source, _trail.last);

  void go(BrowserPlace target) {
    if (target == place) {
      unawaited(refresh());
      return;
    }
    _history
      ..removeRange(_index + 1, _history.length)
      ..add(target);
    if (_history.length > 100) _history.removeAt(0);
    _index = _history.length - 1;
    _reset();
  }

  void back() {
    if (!canBack) return;
    _index--;
    _reset();
  }

  void forward() {
    if (!canForward) return;
    _index++;
    _reset();
  }

  bool get canUp => !place.trash && _trail.length > 1;

  void up() {
    if (!canUp) return;
    final child = _trail.last.id;
    go(BrowserPlace(source, _trail[_trail.length - 2].id));
    // Coming back up selects the folder you were in.
    selection
      ..clear()
      ..add(child);
    anchor = focus = child;
  }

  void _reset() {
    selection.clear();
    anchor = focus = renaming = null;
    selecting = false;
    _filter = '';
    _entries = null;
    _arranged = _visible = const [];
    _hidden = 0;
    _trashed = const [];
    unawaited(_load());
  }

  /// Reloads the folder in place. A call while a reload runs makes exactly
  /// one more reload after it, so a slow folder never piles up reloads.
  Future<void> refresh() {
    if (_refreshing case final running?) {
      _refreshAgain = true;
      return running;
    }
    return _refreshing = _refreshUntilCurrent();
  }

  Future<void> _refreshUntilCurrent() async {
    try {
      do {
        _refreshAgain = false;
        await _load(keep: true);
      } while (_refreshAgain && !_disposed);
    } finally {
      _refreshing = null;
    }
  }

  Future<void> _load({bool keep = false}) async {
    final generation = ++_generation;
    final target = place;
    _loading = true;
    if (!keep) _problem = null;
    _notify();
    await _watch?.cancel();
    _watch = null;
    try {
      if (target.trash) {
        final items = await target.source.trashed();
        if (generation != _generation) return;
        _trashed = items;
        _trail = const [];
      } else if (!workspace.status(target.source.id).ready) {
        // Nothing is listed until the user allows access; the browser
        // reloads the tab once the source is ready.
        final trail = await target.source.ancestors(target.folder);
        if (generation != _generation) return;
        _entries = null;
        _arranged = _visible = const [];
        _hidden = 0;
        _trail = trail;
      } else {
        final results = await Future.wait([
          target.source.list(target.folder),
          target.source.ancestors(target.folder),
        ]);
        if (generation != _generation) return;
        _entries = results[0];
        _trail = results[1];
        _arrange();
        if (target.source.can(FileCapability.watch)) {
          _watch = target.source.watch(target.folder).listen((_) => _soon());
        }
      }
      _problem = null;
    } on Object catch (error) {
      if (generation != _generation) return;
      _problem = FileProblem.from(error, target.folder);
      if (!keep) {
        _entries = null;
        _arranged = _visible = const [];
        _hidden = 0;
      }
    } finally {
      if (generation == _generation) {
        _loading = false;
        _notify();
      }
    }
  }

  static const _quiet = Duration(milliseconds: 250);
  static const _longestWait = Duration(seconds: 1);

  // Changes reload after a quiet moment, and at least every second while
  // they keep coming, such as during a long copy into this folder.
  void _soon() {
    final now = DateTime.now();
    final since = _changedSince ??= now;
    _debounce?.cancel();
    final waited = now.difference(since);
    _debounce = Timer(waited >= _longestWait ? Duration.zero : _quiet, () {
      _changedSince = null;
      unawaited(refresh());
    });
  }

  void _onChange(FolderChange change) {
    if (change.source != source.id) return;
    if (place.trash || change.folder == place.folder) _soon();
  }

  void _arrange() {
    final entries = _entries ?? const <FileEntry>[];
    _arranged = settings.arrange(entries);
    _hidden = entries.where((e) => e.hidden).length;
    _applyFilter();
  }

  // Typing in the filter only narrows the sorted list; it never sorts again.
  void _applyFilter() {
    final query = _filter.toLowerCase();
    _visible = query.isEmpty
        ? _arranged
        : _arranged.where((e) => e.name.toLowerCase().contains(query)).toList();
    final ids = {for (final e in _visible) e.id};
    selection.removeWhere((id) => !ids.contains(id));
    if (focus != null && !ids.contains(focus)) focus = null;
  }

  set filter(String value) {
    _filter = value;
    _applyFilter();
    _notify();
  }

  void apply(FileViewSettings value) {
    settings = value;
    _arrange();
    _notify();
  }

  // Selection.

  List<ResourceId> get _ids => place.trash
      ? [for (final t in _trashed) ResourceId(t.token)]
      : [for (final e in _visible) e.id];

  void click(ResourceId id, {bool toggle = false, bool range = false}) {
    final ids = _ids;
    if (range && anchor != null && ids.contains(anchor)) {
      final a = ids.indexOf(anchor!);
      final b = ids.indexOf(id);
      final span = ids.sublist(a < b ? a : b, (a < b ? b : a) + 1);
      if (!toggle) selection.clear();
      selection.addAll(span);
    } else if (toggle) {
      if (!selection.remove(id)) selection.add(id);
      anchor = id;
    } else {
      selection
        ..clear()
        ..add(id);
      anchor = id;
    }
    focus = id;
    if (selection.isEmpty) selecting = false;
    _notify();
  }

  void selectAll() {
    selection
      ..clear()
      ..addAll(_ids);
    _notify();
  }

  void clearSelection() {
    if (selection.isEmpty && !selecting) return;
    selection.clear();
    selecting = false;
    _notify();
  }

  void selectOnly(Iterable<ResourceId> ids, {bool add = false}) {
    if (!add) selection.clear();
    selection.addAll(ids);
    _notify();
  }

  /// Moves the keyboard focus by [delta] items. Shift extends the selection
  /// from the anchor; Ctrl moves the focus alone.
  void moveFocus(int delta, {bool extend = false, bool focusOnly = false}) {
    final ids = _ids;
    if (ids.isEmpty) return;
    final from = focus == null ? -1 : ids.indexOf(focus!);
    final to = from < 0
        ? (delta >= 0 ? 0 : ids.length - 1)
        : (from + delta).clamp(0, ids.length - 1);
    final id = ids[to];
    focus = id;
    if (focusOnly) {
      _notify();
      return;
    }
    if (extend) {
      anchor ??= ids[from < 0 ? to : from];
      final a = ids.indexOf(anchor!);
      selection
        ..clear()
        ..addAll(ids.sublist(a < to ? a : to, (a < to ? to : a) + 1));
    } else {
      selection
        ..clear()
        ..add(id);
      anchor = id;
    }
    _notify();
  }

  void focusEdge({required bool end, bool extend = false}) =>
      moveFocus(end ? 1 << 30 : -(1 << 30), extend: extend);

  void toggleFocused() {
    final id = focus;
    if (id == null) return;
    click(id, toggle: true);
  }

  /// Jumps to the next name starting with the letters typed in quick
  /// succession.
  void type(String character, {DateTime? now}) {
    final time = now ?? DateTime.now();
    _typed = time.difference(_typedAt) > const Duration(milliseconds: 900)
        ? character
        : _typed + character;
    _typedAt = time;
    final query = _typed.toLowerCase();
    final names = place.trash
        ? [for (final t in _trashed) (ResourceId(t.token), t.name)]
        : [for (final e in _visible) (e.id, e.name)];
    if (names.isEmpty) return;
    final start = focus == null ? 0 : names.indexWhere((n) => n.$1 == focus);
    // A repeated single letter cycles through the matches.
    final skip = _typed.length == 1 && focus != null ? 1 : 0;
    for (var i = 0; i < names.length; i++) {
      final (id, name) = names[(start + skip + i) % names.length];
      if (name.toLowerCase().startsWith(query)) {
        click(id);
        return;
      }
    }
  }

  void startRename(ResourceId id) {
    renaming = id;
    selection
      ..clear()
      ..add(id);
    focus = anchor = id;
    _notify();
  }

  void stopRename() {
    if (renaming == null) return;
    renaming = null;
    _notify();
  }

  /// Places a just-created or pasted item in view and selects it.
  void reveal(ResourceId id) {
    selection
      ..clear()
      ..add(id);
    focus = anchor = id;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _debounce?.cancel();
    unawaited(_watch?.cancel());
    unawaited(_changes?.cancel());
    super.dispose();
  }
}
