import 'dart:async';
import 'dart:convert';

import 'package:fluffy_files/fluffy_files.dart';

/// A writable source held in memory, for widget tests that cannot wait on
/// real disk access. IDs are slash-separated paths below "/".
class MemorySource extends FileSource {
  MemorySource(
    this.label, {
    String? id,
    this.kind = SourceKind.device,
    Map<String, Object> tree = const {},
    this.writable = true,
    this.zips = true,
  }) : id = SourceId(id ?? label.toLowerCase()) {
    _put(root, null);
    _add(root, tree);
  }

  @override
  final SourceId id;
  @override
  final String label;
  @override
  final SourceKind kind;
  final bool writable;

  /// Whether it packs and unpacks. A ZIP file here is the names in it, one
  /// to a line.
  final bool zips;

  @override
  List<FilePlace> places = const [];

  @override
  Set<FileCapability> get capabilities => {
    FileCapability.browse,
    FileCapability.read,
    FileCapability.paths,
    if (writable) ...{
      FileCapability.write,
      FileCapability.createFolder,
      FileCapability.rename,
      FileCapability.move,
      FileCapability.copy,
      FileCapability.trash,
      FileCapability.restore,
      FileCapability.delete,
      if (zips) FileCapability.zip,
    },
  };

  @override
  FilePictures? pictures;

  @override
  ResourceId get root => const ResourceId('/');

  final _items = <ResourceId, List<int>?>{};
  final _trash = <String, (TrashTicket, Map<ResourceId, List<int>?>)>{};
  final _changes = StreamController<void>.broadcast();
  int _tokens = 0;
  DateTime clock = DateTime(2026, 12, 1, 9);

  /// The next list throws this.
  Object? failNext;
  final listed = <ResourceId>[];

  /// Holds every listing until completed, like a slow disk.
  Completer<void>? holdList;

  void _put(ResourceId id, List<int>? bytes) => _items[id] = bytes;

  void _add(ResourceId parent, Map<String, Object> tree) {
    for (final MapEntry(key: name, value: value) in tree.entries) {
      final id = _child(parent, name);
      if (value is Map<String, Object>) {
        _put(id, null);
        _add(id, value);
      } else {
        _put(id, value is List<int> ? value : utf8.encode(value as String));
      }
    }
  }

  ResourceId _child(ResourceId parent, String name) =>
      ResourceId(parent == root ? '/$name' : '${parent.value}/$name');

  ResourceId? _parent(ResourceId id) {
    if (id == root) return null;
    final cut = id.value.lastIndexOf('/');
    return cut <= 0 ? root : ResourceId(id.value.substring(0, cut));
  }

  String _name(ResourceId id) =>
      id == root ? label : id.value.substring(id.value.lastIndexOf('/') + 1);

  bool has(String path) => _items.containsKey(ResourceId(path));

  String? text(String path) {
    final bytes = _items[ResourceId(path)];
    return bytes == null ? null : utf8.decode(bytes);
  }

  bool isFolder(ResourceId id) => _items.containsKey(id) && _items[id] == null;

  FileEntry _entry(ResourceId id) {
    if (!_items.containsKey(id)) {
      throw FileProblem(FileProblemKind.notFound, id);
    }
    final bytes = _items[id];
    return FileEntry(
      id: id,
      name: _name(id),
      folder: bytes == null,
      size: bytes?.length,
      modified: clock,
    );
  }

  Iterable<ResourceId> _below(ResourceId id) => _items.keys.where(
    (key) =>
        key != id && key.value.startsWith(id == root ? '/' : '${id.value}/'),
  );

  void _changed() => _changes.add(null);

  void _need(FileCapability capability) {
    if (!can(capability)) throw const FileProblem(FileProblemKind.unsupported);
  }

  void _free(ResourceId folder, String name) {
    if (!isFolder(folder)) throw FileProblem(FileProblemKind.notFound, folder);
    final taken = _items.keys.any(
      (key) =>
          _parent(key) == folder &&
          _name(key).toLowerCase() == name.toLowerCase(),
    );
    if (taken) throw FileProblem(FileProblemKind.exists, _child(folder, name));
    if (name.isEmpty || name.contains('/')) {
      throw const FileProblem(FileProblemKind.invalidName);
    }
  }

  /// Holds packing and unpacking until completed.
  Completer<void>? holdZip;

  @override
  Future<FileEntry> extract(
    ResourceId id,
    ResourceId folder, {
    String? password,
    FileTransfer? transfer,
  }) async {
    _need(FileCapability.zip);
    var text = utf8.decode(_items[id]!);
    if (holdZip case final hold?) await hold.future;
    transfer?.check();
    // One with a password says so, and holds one file.
    if (text.startsWith('locked ')) {
      if (password == null) throw FileProblem(FileProblemKind.locked, id);
      if (text != 'locked $password') {
        throw FileProblem(FileProblemKind.wrongPassword, id);
      }
      text = 'diary';
    }
    transfer?.report(text.length);
    final made = _child(folder, unpackedName(_name(id))!);
    _put(made, null);
    for (final name in text.split('\n')) {
      _put(_child(made, name), utf8.encode(name));
    }
    _changed();
    return _entry(made);
  }

  @override
  Future<FileEntry> compress(
    List<ResourceId> items,
    ResourceId folder,
    String name, {
    FileTransfer? transfer,
  }) async {
    _need(FileCapability.zip);
    if (holdZip case final hold?) await hold.future;
    transfer?.check();
    final made = _child(folder, name);
    _put(made, utf8.encode(items.map(_name).join('\n')));
    _changed();
    return _entry(made);
  }

  @override
  Future<FileEntry> stat(ResourceId id) async => _entry(id);

  @override
  Future<List<FileEntry>> list(ResourceId folder) async {
    listed.add(folder);
    if (holdList case final hold?) await hold.future;
    final error = failNext;
    failNext = null;
    if (error != null) throw error;
    if (!isFolder(folder)) throw FileProblem(FileProblemKind.notFound, folder);
    return [
      for (final key in _items.keys)
        if (_parent(key) == folder && key != root) _entry(key),
    ];
  }

  @override
  Future<List<FileEntry>> ancestors(ResourceId id) async {
    final trail = <FileEntry>[];
    for (ResourceId? at = id; at != null; at = _parent(at)) {
      trail.insert(0, _entry(at));
    }
    return trail;
  }

  @override
  Stream<void> watch(ResourceId folder) => _changes.stream;

  @override
  String? pathOf(ResourceId id) => id.value;

  @override
  Future<ResourceId?> resolve(String path) async =>
      _items.containsKey(ResourceId(path)) ? ResourceId(path) : null;

  @override
  Stream<List<int>> openRead(ResourceId id) async* {
    final bytes = _items[id];
    if (bytes == null) throw FileProblem(FileProblemKind.notFound, id);
    yield bytes;
  }

  @override
  Future<FileEntry> write(
    ResourceId folder,
    String name,
    Stream<List<int>> data, {
    int? length,
    FileTransfer? transfer,
  }) async {
    _need(FileCapability.write);
    _free(folder, name);
    final bytes = <int>[];
    await for (final chunk in data) {
      transfer?.check();
      bytes.addAll(chunk);
      transfer?.report(chunk.length);
    }
    final id = _child(folder, name);
    _put(id, bytes);
    _changed();
    return _entry(id);
  }

  @override
  Future<FileEntry> createFolder(ResourceId parent, String name) async {
    _need(FileCapability.createFolder);
    _free(parent, name);
    final id = _child(parent, name);
    _put(id, null);
    _changed();
    return _entry(id);
  }

  void _relocate(ResourceId from, ResourceId to, {required bool keep}) {
    final moved = {
      from: _items[from],
      for (final key in _below(from)) key: _items[key],
    };
    if (!keep) moved.keys.forEach(_items.remove);
    for (final MapEntry(key: key, value: value) in moved.entries) {
      _items[ResourceId(to.value + key.value.substring(from.value.length))] =
          value == null ? null : [...value];
    }
  }

  @override
  Future<FileEntry> rename(ResourceId id, String name) async {
    _need(FileCapability.rename);
    final parent = _parent(id)!;
    if (_name(id).toLowerCase() != name.toLowerCase()) _free(parent, name);
    final target = _child(parent, name);
    _relocate(id, target, keep: false);
    _changed();
    return _entry(target);
  }

  @override
  Future<FileEntry> move(
    ResourceId id,
    ResourceId folder, {
    String? name,
  }) async {
    _need(FileCapability.move);
    final target = _child(folder, name ?? _name(id));
    if (folder == id || folder.value.startsWith('${id.value}/')) {
      throw const FileProblem(FileProblemKind.invalidName);
    }
    _free(folder, name ?? _name(id));
    _relocate(id, target, keep: false);
    _changed();
    return _entry(target);
  }

  @override
  Future<FileEntry> copy(
    ResourceId id,
    ResourceId folder, {
    String? name,
    FileTransfer? transfer,
  }) async {
    _need(FileCapability.copy);
    _free(folder, name ?? _name(id));
    final target = _child(folder, name ?? _name(id));
    _relocate(id, target, keep: true);
    transfer?.report(_items[id]?.length ?? 0);
    _changed();
    return _entry(target);
  }

  @override
  Future<TrashTicket> trash(ResourceId id) async {
    _need(FileCapability.trash);
    final entry = _entry(id);
    final token = 't${++_tokens}';
    final ticket = TrashTicket(
      source: this.id,
      name: entry.name,
      from: _parent(id)!,
      token: token,
      folder: entry.folder,
      trashed: clock,
      size: entry.size,
    );
    final saved = {
      id: _items[id],
      for (final key in _below(id)) key: _items[key],
    };
    saved.keys.forEach(_items.remove);
    _trash[token] = (ticket, saved);
    _changed();
    return ticket;
  }

  @override
  Future<FileEntry> restore(TrashTicket ticket) async {
    final saved = _trash.remove(ticket.token);
    if (saved == null) throw const FileProblem(FileProblemKind.notFound);
    final id = _child(ticket.from, ticket.name);
    if (_items.containsKey(id)) {
      _trash[ticket.token] = saved;
      throw FileProblem(FileProblemKind.exists, id);
    }
    _items.addAll(saved.$2);
    _changed();
    return _entry(id);
  }

  @override
  Future<List<TrashTicket>> trashed() async => [
    for (final (ticket, _) in _trash.values) ticket,
  ];

  @override
  Future<void> purge(TrashTicket ticket) async {
    _trash.remove(ticket.token);
    _changed();
  }

  @override
  Future<void> delete(ResourceId id) async {
    _need(FileCapability.delete);
    _entry(id);
    [id, ..._below(id)].forEach(_items.remove);
    _changed();
  }
}
