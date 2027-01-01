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

  /// What was searched for in the places of the history, by their index, so
  /// that going back to one shows its results again.
  final _filters = <int, String>{};
  List<FoundFile> _found = const [];
  Map<ResourceId, FoundFile> _foundById = const {};
  StreamSubscription<List<FoundFile>>? _search;
  Timer? _searchSoon;
  bool _searching = false;
  bool _foundMore = false;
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

  /// Whether the folders inside are still being searched.
  bool get searching => _searching;

  /// Whether there was more to find than [entries] holds.
  bool get foundMore => _foundMore;

  /// Where a search found the item [id], or null for one of this folder.
  FoundFile? foundAt(ResourceId id) => _foundById[id];

  FileRef refOf(FileEntry entry) =>
      FileRef(source, entry, folder: _foundById[entry.id]?.folder);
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
      if (selection.contains(entry.id)) refOf(entry),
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
    _filters
      ..removeWhere((index, _) => index > _index)
      ..[_index] = _filter;
    _history
      ..removeRange(_index + 1, _history.length)
      ..add(target);
    if (_history.length > 100) {
      _history.removeAt(0);
      final kept = {
        for (final MapEntry(:key, :value) in _filters.entries)
          if (key > 0) key - 1: value,
      };
      _filters
        ..clear()
        ..addAll(kept);
    }
    _index = _history.length - 1;
    _reset();
  }

  void back() {
    if (!canBack) return;
    _filters[_index] = _filter;
    _index--;
    _reset();
  }

  void forward() {
    if (!canForward) return;
    _filters[_index] = _filter;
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
    _endSearch();
    _filter = _filters[_index] ?? '';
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
        await _recheck();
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
        if (!keep) _searchInside();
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
    if (place.trash || change.folder == place.folder || _found.isNotEmpty) {
      _soon();
    }
  }

  void _arrange() {
    final entries = _entries ?? const <FileEntry>[];
    _arranged = settings.arrange(entries);
    _hidden = entries.where((e) => e.hidden).length;
    _applyFilter();
  }

  // Typing in the filter only narrows the sorted list; it never sorts again.
  void _applyFilter() {
    final query = plainText(_filter);
    _visible = query.isEmpty
        ? _arranged
        : [
            for (final entry in _arranged)
              if (plainText(entry.name).contains(query)) entry,
            for (final found in _found) found.entry,
          ];
    final ids = {for (final e in _visible) e.id};
    selection.removeWhere((id) => !ids.contains(id));
    if (focus != null && !ids.contains(focus)) focus = null;
  }

  set filter(String value) {
    if (value == _filter) return;
    _filter = value;
    _endSearch(keep: true);
    _applyFilter();
    _searchInside(after: const Duration(milliseconds: 250));
    _notify();
  }

  /// The most items a search shows. Past that, more letters help more.
  static const foundLimit = 1000;

  /// Looks for the filter's text in the folders inside. One Latin letter is
  /// in most names, so those wait for a second one.
  void _searchInside({Duration after = Duration.zero}) {
    final query = plainText(_filter);
    if (query.isEmpty || query.length < 2 && query.codeUnitAt(0) < 0x2e80) {
      return;
    }
    if (place.trash || _entries == null) return;
    _searching = true;
    _searchSoon = Timer(after, () {
      _search = source
          .search(place.folder, _filter, hidden: settings.showHidden)
          .listen(
            _add,
            onError: (Object _) {},
            onDone: () {
              _searching = false;
              _notify();
            },
          );
    });
  }

  void _add(List<FoundFile> batch) {
    final room = foundLimit - _found.length;
    final fresh = [
      for (final found in batch)
        if (!_foundById.containsKey(found.entry.id)) found,
    ];
    _setFound([..._found, ...fresh.take(room)]);
    if (fresh.length > room) {
      _foundMore = true;
      _searching = false;
      unawaited(_search?.cancel());
      _search = null;
    }
    _applyFilter();
    _notify();
  }

  void _setFound(List<FoundFile> found) {
    _found = found;
    _foundById = {for (final item in found) item.entry.id: item};
  }

  /// Ends the search. With [keep], what it found and still fits the filter
  /// stays, so the results don't blink while somebody types on.
  void _endSearch({bool keep = false}) {
    _searchSoon?.cancel();
    unawaited(_search?.cancel());
    _search = null;
    _searching = _foundMore = false;
    if (_found.isEmpty) return;
    final query = plainText(_filter);
    _setFound([
      if (keep && query.isNotEmpty)
        for (final found in _found)
          if (plainText(found.entry.name).contains(query)) found,
    ]);
  }

  /// Looks at what was found again, after something changed: items may be
  /// gone, or have grown.
  Future<void> _recheck() async {
    final before = _found;
    if (before.isEmpty) return;
    final now = <ResourceId, FileEntry?>{};
    for (var at = 0; at < before.length; at += 64) {
      await Future.wait([
        for (final found in before.skip(at).take(64))
          source
              .stat(found.entry.id)
              .then<void>(
                (entry) => now[found.entry.id] = entry,
                onError: (Object _) => now[found.entry.id] = null,
              ),
      ]);
    }
    if (_disposed || _found.isEmpty) return;
    _setFound([
      for (final found in _found)
        if (!now.containsKey(found.entry.id))
          found
        else if (now[found.entry.id] case final entry?)
          (entry: entry, folder: found.folder, where: found.where),
    ]);
    _applyFilter();
    _notify();
  }

  /// Shows [entry] in place of [old], which a search found: it has another
  /// name now, and may no longer fit the filter.
  void renamed(ResourceId old, FileEntry entry) {
    if (!_foundById.containsKey(old)) return;
    _setFound([
      for (final found in _found)
        found.entry.id == old
            ? (entry: entry, folder: found.folder, where: found.where)
            : found,
    ]);
    _applyFilter();
  }

  void apply(FileViewSettings value) {
    final again = value.showHidden != settings.showHidden;
    settings = value;
    if (again) _endSearch();
    _setFound([
      for (final entry in settings.arrange([for (final f in _found) f.entry]))
        _foundById[entry.id]!,
    ]);
    _arrange();
    if (again) _searchInside();
    _notify();
  }

  // Selection.

  List<ResourceId> get _ids => place.trash
      ? [for (final t in _trashed) ResourceId(t.token)]
      : [for (final e in _visible) e.id];

  /// Where the item [id] is in what shows, or -1.
  int indexOf(ResourceId id) => _ids.indexOf(id);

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
    final query = plainText(_typed);
    final names = place.trash
        ? [for (final t in _trashed) (ResourceId(t.token), t.name)]
        : [for (final e in _visible) (e.id, e.name)];
    if (names.isEmpty) return;
    final start = focus == null ? 0 : names.indexWhere((n) => n.$1 == focus);
    // A repeated single letter cycles through the matches.
    final skip = _typed.length == 1 && focus != null ? 1 : 0;
    for (var i = 0; i < names.length; i++) {
      final (id, name) = names[(start + skip + i) % names.length];
      if (plainText(name).startsWith(query)) {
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
    _searchSoon?.cancel();
    unawaited(_search?.cancel());
    unawaited(_watch?.cancel());
    unawaited(_changes?.cancel());
    super.dispose();
  }
}
