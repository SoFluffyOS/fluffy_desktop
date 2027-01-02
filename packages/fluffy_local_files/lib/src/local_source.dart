import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'errors.dart';
import 'search.dart';
import 'trash.dart';
import 'seven_zip.dart';
import 'tar.dart';
import 'unpacking.dart';
import 'zip.dart';

/// Files under one folder of the local disk. IDs are absolute paths, and
/// nothing outside [rootPath] can be reached through this source.
class LocalFileSource extends FileSource {
  LocalFileSource({
    required this.id,
    required this._label,
    this._labelOf,
    required String rootPath,
    this.kind = SourceKind.device,
    this.places = const [],
    this.trashStrategy,
    this.readOnly = false,
    this.pictures,
  }) : rootPath = p.normalize(p.absolute(rootPath));

  @override
  final SourceId id;

  final String _label;
  final String Function()? _labelOf;

  /// The source's name: [labelOf]'s answer when one was given, looked up
  /// each time so a translated name follows the language, else `label`.
  @override
  String get label => _labelOf?.call() ?? _label;
  @override
  final SourceKind kind;
  @override
  final List<FilePlace> places;
  final String rootPath;
  final TrashStrategy? trashStrategy;
  final bool readOnly;
  @override
  final FilePictures? pictures;

  static const _chunk = 1024 * 1024;
  static const _partSuffix = partSuffix;

  @override
  Set<FileCapability> get capabilities => {
    FileCapability.browse,
    FileCapability.read,
    FileCapability.watch,
    FileCapability.paths,
    if (!readOnly) ...{
      FileCapability.write,
      FileCapability.createFolder,
      FileCapability.rename,
      FileCapability.move,
      FileCapability.copy,
      FileCapability.delete,
      FileCapability.zip,
      if (trashStrategy != null) FileCapability.trash,
      if (trashStrategy?.canRestore ?? false) FileCapability.restore,
    },
  };

  @override
  ResourceId get root => ResourceId(rootPath);

  /// The ID of a path inside this source.
  ResourceId idOf(String path) => ResourceId(p.normalize(p.absolute(path)));

  String _path(ResourceId id) {
    final path = p.normalize(p.absolute(id.value));
    if (path != rootPath && !p.isWithin(rootPath, path)) {
      throw FileProblem(FileProblemKind.notFound, id);
    }
    return path;
  }

  void _writable() {
    if (readOnly) throw const FileProblem(FileProblemKind.unsupported);
  }

  static const _systemNames = {
    'desktop.ini',
    'thumbs.db',
    r'$recycle.bin',
    'system volume information',
  };

  FileEntry _entry(String path, FileStat stat) {
    final name = path == rootPath ? label : p.basename(path);
    final folder = stat.type == FileSystemEntityType.directory;
    return FileEntry(
      id: ResourceId(path),
      name: name,
      folder: folder,
      size: folder ? null : stat.size,
      modified: stat.modified,
      hidden: isHidden(path, name, root: path == rootPath),
    );
  }

  /// Whether the system keeps the item at [path] out of sight.
  static bool isHidden(String path, String name, {bool root = false}) =>
      name.startsWith('.') ||
      (Platform.isWindows &&
          (_systemNames.contains(name.toLowerCase()) ||
              !root && _hiddenOnWindows(path)));

  static final _attributes = Platform.isWindows
      ? DynamicLibrary.open('kernel32.dll').lookupFunction<
          Uint32 Function(Pointer<Utf16>),
          int Function(Pointer<Utf16>)
        >('GetFileAttributesW')
      : null;

  // Explorer hides items marked hidden, such as AppData and the old
  // "Application Data" junctions in a user's home.
  static bool _hiddenOnWindows(String path) {
    final native = path.toNativeUtf16();
    try {
      final attributes = _attributes!(native);
      const invalid = 0xFFFFFFFF, hidden = 0x2;
      return attributes != invalid && attributes & hidden != 0;
    } finally {
      malloc.free(native);
    }
  }

  Future<FileEntry> _statPath(String path, [ResourceId? id]) async {
    final stat = await FileStat.stat(path);
    if (stat.type == FileSystemEntityType.notFound) {
      throw FileProblem(FileProblemKind.notFound, id ?? ResourceId(path));
    }
    return _entry(path, stat);
  }

  @override
  Future<FileEntry> stat(ResourceId id) => _guard(id, () {
    return _statPath(_path(id), id);
  });

  @override
  Future<List<FileEntry>> list(ResourceId folder) => _guard(folder, () async {
    final path = _path(folder);
    final directory = Directory(path);
    if (!await directory.exists()) {
      throw FileProblem(FileProblemKind.notFound, folder);
    }
    final paths = await directory
        .list(followLinks: false)
        .map((entity) => entity.path)
        .toList();
    final parts = [
      for (final child in paths)
        if (child.endsWith(_partSuffix)) child,
    ];
    if (parts.isNotEmpty) {
      paths.removeWhere((child) => child.endsWith(_partSuffix));
      if (!readOnly) unawaited(_clearParts(parts));
    }
    final entries = <FileEntry>[];
    for (var start = 0; start < paths.length; start += 64) {
      final batch = paths.skip(start).take(64);
      final stats = await Future.wait(
        batch.map((child) async {
          try {
            final stat = await FileStat.stat(child);
            if (stat.type == FileSystemEntityType.notFound) return null;
            return _entry(p.normalize(child), stat);
          } on FileSystemException {
            return null;
          }
        }),
      );
      entries.addAll(stats.nonNulls);
    }
    return entries;
  });

  /// What this source is writing right now.
  static final _writing = <String>{};

  /// A hidden path in [parent] to write [name] at until it's whole. It is the
  /// caller's alone, who takes it out of [_writing] again.
  static String _takePart(String parent, String name) {
    for (var n = 1; ; n++) {
      final own = n == 1 ? name : '$n $name';
      final path = p.join(parent, '.$own$_partSuffix');
      if (_writing.add(path)) return path;
    }
  }

  /// Deletes half-written files of an earlier run, which ended before it was
  /// through: nothing shows them, and they can be large. One that changed
  /// lately may belong to another program with this source.
  static Future<void> _clearParts(List<String> parts) async {
    for (final path in parts) {
      // Only names this source gives to parts.
      final name = p.basename(path);
      if (!name.startsWith('.') || name.endsWith('.$_partSuffix')) continue;
      if (_writing.contains(path)) continue;
      try {
        final stat = await FileStat.stat(path);
        // A folder doesn't change with the files further inside it.
        final quiet = stat.type == FileSystemEntityType.directory
            ? const Duration(days: 1)
            : const Duration(hours: 1);
        if (DateTime.now().difference(stat.modified) < quiet) continue;
        await _deletePath(path);
      } on FileSystemException {
        // The next time the folder shows tries again.
      }
    }
  }

  @override
  Future<List<FileEntry>> ancestors(ResourceId id) => _guard(id, () async {
    final path = _path(id);
    final parts = p.split(p.relative(path, from: rootPath));
    final chain = <FileEntry>[await _statPath(rootPath)];
    var current = rootPath;
    for (final part in parts) {
      if (part == '.') continue;
      current = p.join(current, part);
      chain.add(await _statPath(current));
    }
    return chain;
  });

  @override
  Stream<void> watch(ResourceId folder) {
    try {
      return Directory(_path(folder))
          .watch()
          .map<void>((_) {})
          .handleError((Object _) {});
    } on Object {
      return const Stream.empty();
    }
  }

  @override
  Stream<List<FoundFile>> search(
    ResourceId folder,
    String query, {
    bool hidden = false,
  }) {
    final String from;
    try {
      from = _path(folder);
    } on FileProblem catch (problem) {
      return Stream.error(problem);
    }
    return searchBeside(from, query, hidden: hidden).map(
      (batch) => [
        for (final (path, stat) in batch)
          (
            entry: _entry(path, stat),
            folder: ResourceId(p.dirname(path)),
            where: p.relative(p.dirname(path), from: from),
          ),
      ],
    );
  }

  @override
  Stream<FolderTally> measure(List<ResourceId> folders) {
    try {
      return measureBeside([for (final folder in folders) _path(folder)]);
    } on FileProblem catch (problem) {
      return Stream.error(problem);
    }
  }

  @override
  String? pathOf(ResourceId id) => id.value;

  @override
  Future<ResourceId?> resolve(String path) async {
    var text = path.trim();
    if (text.isEmpty) return null;
    if (text == '~' || text.startsWith('~/') || text.startsWith(r'~\')) {
      text = p.join(
        rootPath,
        text.substring(1).replaceFirst(RegExp(r'^[/\\]'), ''),
      );
    } else if (!p.isAbsolute(text)) {
      text = p.join(rootPath, text);
    }
    final resolved = p.normalize(text);
    if (resolved != rootPath && !p.isWithin(rootPath, resolved)) return null;
    final type = await FileSystemEntity.type(resolved);
    return type == FileSystemEntityType.notFound ? null : ResourceId(resolved);
  }

  @override
  Stream<List<int>> openRead(ResourceId id) {
    try {
      return File(_path(id))
          .openRead()
          .handleError((Object error) => throw problemFrom(error, id));
    } on Object catch (error) {
      return Stream.error(problemFrom(error, id));
    }
  }

  @override
  Future<Uint8List> readPart(ResourceId id, int start, int length) async {
    try {
      final file = await File(_path(id)).open();
      try {
        await file.setPosition(start);
        return await file.read(length);
      } finally {
        await file.close();
      }
    } on Object catch (error) {
      throw problemFrom(error, id);
    }
  }

  /// Rejects names that are empty, reach another folder or that common file
  /// systems refuse, so behavior matches on SD cards and Windows drives.
  static bool validName(String name) {
    if (name.isEmpty || name == '.' || name == '..') return false;
    if (name.length > 255) return false;
    if (RegExp(r'[\\/:*?"<>|\x00-\x1f]').hasMatch(name)) return false;
    if (name.endsWith(' ') || name.endsWith('.')) return false;
    final stem = name.split('.').first.toUpperCase();
    return !RegExp(r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])$').hasMatch(stem);
  }

  String _child(ResourceId folder, String name) {
    if (!validName(name)) throw FileProblem(FileProblemKind.invalidName);
    return p.join(_path(folder), name);
  }

  static Future<bool> _exists(String path) async =>
      await FileSystemEntity.type(path, followLinks: false) !=
      FileSystemEntityType.notFound;

  Future<void> _free(String path) async {
    if (await _exists(path)) {
      throw FileProblem(FileProblemKind.exists, ResourceId(path));
    }
  }

  @override
  Future<FileEntry> write(
    ResourceId folder,
    String name,
    Stream<List<int>> data, {
    int? length,
    FileTransfer? transfer,
  }) => _guard(folder, () async {
    _writable();
    final target = _child(folder, name);
    await _free(target);
    await _writeFile(target, data, transfer);
    return _statPath(target);
  });

  Future<void> _writeFile(
    String target,
    Stream<List<int>> data,
    FileTransfer? transfer,
  ) async {
    final part = File(_takePart(p.dirname(target), p.basename(target)));
    IOSink? sink;
    try {
      sink = part.openWrite();
      await for (final chunk in data) {
        transfer?.check();
        sink.add(chunk);
        transfer?.report(chunk.length);
      }
      await sink.flush();
      await sink.close();
      sink = null;
      transfer?.check();
      await _free(target);
      await part.rename(target);
    } catch (_) {
      await sink?.close().catchError((Object _) {});
      if (await part.exists()) await part.delete().catchError((_) => part);
      rethrow;
    } finally {
      _writing.remove(part.path);
    }
  }

  @override
  Future<FileEntry> createFolder(ResourceId parent, String name) =>
      _guard(parent, () async {
        _writable();
        final target = _child(parent, name);
        await _free(target);
        await Directory(target).create();
        return _statPath(target);
      });

  @override
  Future<FileEntry> rename(ResourceId id, String name) => _guard(id, () async {
    _writable();
    final source = _path(id);
    if (source == rootPath) throw FileProblem(FileProblemKind.denied, id);
    final target = _child(ResourceId(p.dirname(source)), name);
    if (target == source) return _statPath(source);
    final caseOnly = target.toLowerCase() == source.toLowerCase();
    if (!caseOnly) await _free(target);
    final type = await FileSystemEntity.type(source, followLinks: false);
    if (type == FileSystemEntityType.notFound) {
      throw FileProblem(FileProblemKind.notFound, id);
    }
    if (caseOnly) {
      // Case-insensitive file systems need a detour to change only case. Its
      // name shows in Files, should the second half never come.
      final detour = await _freePath(p.dirname(source), '$name~');
      await _renamePath(source, detour, type);
      await _renamePath(detour, target, type);
    } else {
      await _renamePath(source, target, type);
    }
    return _statPath(target);
  });

  static Future<void> _renamePath(
    String from,
    String to,
    FileSystemEntityType type,
  ) => type == FileSystemEntityType.directory
      ? Directory(from).rename(to)
      : File(from).rename(to);

  void _notInside(String source, String folder, ResourceId id) {
    if (folder == source || p.isWithin(source, folder)) {
      throw FileProblem(FileProblemKind.invalidName, id);
    }
  }

  @override
  Future<FileEntry> move(ResourceId id, ResourceId folder, {String? name}) =>
      _guard(id, () async {
        _writable();
        final source = _path(id);
        if (source == rootPath) throw FileProblem(FileProblemKind.denied, id);
        final destination = _path(folder);
        _notInside(source, destination, id);
        final target = _child(folder, name ?? p.basename(source));
        if (target == source) return _statPath(source);
        await _free(target);
        final type = await FileSystemEntity.type(source, followLinks: false);
        if (type == FileSystemEntityType.notFound) {
          throw FileProblem(FileProblemKind.notFound, id);
        }
        try {
          await _renamePath(source, target, type);
        } on FileSystemException catch (error) {
          if (!crossesVolumes(error)) rethrow;
          await _copyPath(source, target, null);
          await _deletePath(source);
        }
        return _statPath(target);
      });

  @override
  Future<FileEntry> copy(
    ResourceId id,
    ResourceId folder, {
    String? name,
    FileTransfer? transfer,
  }) => _guard(id, () async {
    _writable();
    final source = _path(id);
    final destination = _path(folder);
    _notInside(source, destination, id);
    final target = _child(folder, name ?? p.basename(source));
    await _free(target);
    await _copyPath(source, target, transfer);
    return _statPath(target);
  });

  Future<void> _copyPath(
    String source,
    String target,
    FileTransfer? transfer,
  ) async {
    final type = await FileSystemEntity.type(source, followLinks: false);
    switch (type) {
      case FileSystemEntityType.notFound:
        throw FileProblem(FileProblemKind.notFound, ResourceId(source));
      case FileSystemEntityType.directory:
        final created = Directory(target);
        await created.create();
        try {
          await for (final child in Directory(
            source,
          ).list(followLinks: false)) {
            transfer?.check();
            await _copyPath(
              child.path,
              p.join(target, p.basename(child.path)),
              transfer,
            );
          }
        } catch (_) {
          await created.delete(recursive: true).catchError((_) => created);
          rethrow;
        }
      case FileSystemEntityType.link:
        await Link(target).create(await Link(source).target());
      default:
        await _writeFile(
          target,
          File(source).openRead(0).transform(_Chunker(_chunk)),
          transfer,
        );
    }
  }

  @override
  Future<FileEntry> extract(
    ResourceId id,
    ResourceId folder, {
    String? password,
    FileTransfer? transfer,
  }) => _guard(id, () async {
    _writable();
    final zip = _path(id);
    final into = _path(folder);
    final file = p.basename(zip);
    final name = unpackedName(file);
    if (name == null) throw FileProblem(FileProblemKind.unsupported, id);
    // Out of sight until everything is there.
    final part = Directory(_takePart(into, file));
    try {
      if (await part.exists()) await part.delete(recursive: true);
      final top = await switch (packingOf(file)!) {
        Packing.zip => extractZip(
          zip,
          part.path,
          password: password,
          transfer: transfer,
        ),
        Packing.sevenZip => extractSevenZip(
          zip,
          part.path,
          password: password,
          transfer: transfer,
        ),
        Packing.tar => extractTar(zip, part.path, transfer: transfer),
        Packing.one => extractOne(zip, part.path, name, transfer: transfer),
      };
      transfer?.check();
      // A lone folder or file needs no other folder around it.
      final lone = top.length == 1 ? p.join(part.path, top.single) : null;
      final from = lone ?? part.path;
      final type = await FileSystemEntity.type(from, followLinks: false);
      final target = _settle(
        from,
        into,
        lone == null ? safeName(name) : top.single,
        type,
      );
      if (lone != null) await part.delete();
      return await _statPath(target);
    } catch (_) {
      if (await part.exists()) {
        await part.delete(recursive: true).catchError((_) => part);
      }
      rethrow;
    } finally {
      _writing.remove(part.path);
    }
  });

  @override
  Future<FileEntry> compress(
    List<ResourceId> items,
    ResourceId folder,
    String name, {
    FileTransfer? transfer,
  }) => _guard(folder, () async {
    _writable();
    final into = _path(folder);
    final paths = [for (final item in items) _path(item)];
    if (paths.contains(rootPath)) {
      throw FileProblem(FileProblemKind.denied, root);
    }
    final safe = safeName(name);
    _child(folder, safe);
    final part = File(_takePart(into, safe));
    try {
      await makeZip(paths, part.path, transfer: transfer);
      transfer?.check();
      final target = _settle(part.path, into, safe, FileSystemEntityType.file);
      return await _statPath(target);
    } catch (_) {
      if (await part.exists()) await part.delete().catchError((_) => part);
      rethrow;
    } finally {
      _writing.remove(part.path);
    }
  });

  /// Moves what was made at [from] into [parent], as [name] or nearly so, and
  /// says where. In one go: the name could be taken between looking and moving.
  static String _settle(
    String from,
    String parent,
    String name,
    FileSystemEntityType type,
  ) {
    final folder = type == FileSystemEntityType.directory;
    for (var n = 1; ; n++) {
      final path = p.join(
        parent,
        n == 1 ? name : numberedName(name, n, folder: folder),
      );
      if (FileSystemEntity.typeSync(path, followLinks: false) !=
          FileSystemEntityType.notFound) {
        continue;
      }
      switch (type) {
        case FileSystemEntityType.directory:
          Directory(from).renameSync(path);
        case FileSystemEntityType.link:
          Link(from).renameSync(path);
        default:
          File(from).renameSync(path);
      }
      return path;
    }
  }

  static Future<String> _freePath(
    String parent,
    String name, {
    bool folder = false,
  }) async {
    for (var n = 1; ; n++) {
      final path = p.join(
        parent,
        n == 1 ? name : numberedName(name, n, folder: folder),
      );
      if (!await _exists(path)) return path;
    }
  }

  @override
  Future<TrashTicket> trash(ResourceId id) => _guard(id, () async {
    _writable();
    final strategy = trashStrategy;
    if (strategy == null) throw const FileProblem(FileProblemKind.unsupported);
    final path = _path(id);
    if (path == rootPath) throw FileProblem(FileProblemKind.denied, id);
    final entry = await _statPath(path, id);
    final token = await strategy.trash(path);
    return TrashTicket(
      source: this.id,
      name: entry.name,
      from: ResourceId(p.dirname(path)),
      token: token,
      folder: entry.folder,
      trashed: DateTime.now(),
      size: entry.size,
    );
  });

  @override
  Future<FileEntry> restore(TrashTicket ticket) => _guard(null, () async {
    final strategy = _restorer();
    final original = p.join(_path(ticket.from), ticket.name);
    await _free(original);
    final restored = await strategy.restore(ticket.token, original);
    return _statPath(restored);
  });

  @override
  Future<List<TrashTicket>> trashed() => _guard(null, () async {
    final items = await _restorer().list();
    return [
      for (final item in items)
        if (item.original == rootPath || p.isWithin(rootPath, item.original))
          TrashTicket(
            source: id,
            name: p.basename(item.original),
            from: ResourceId(p.dirname(item.original)),
            token: item.token,
            folder: item.folder,
            trashed: item.trashed,
            size: item.size,
          ),
    ]..sort(
      (a, b) => (b.trashed ?? DateTime(0)).compareTo(a.trashed ?? DateTime(0)),
    );
  });

  @override
  Future<void> purge(TrashTicket ticket) =>
      _guard(null, () => _restorer().purge(ticket.token));

  TrashStrategy _restorer() {
    final strategy = trashStrategy;
    if (readOnly || strategy == null || !strategy.canRestore) {
      throw const FileProblem(FileProblemKind.unsupported);
    }
    return strategy;
  }

  @override
  Future<void> delete(ResourceId id) => _guard(id, () async {
    _writable();
    final path = _path(id);
    if (path == rootPath) throw FileProblem(FileProblemKind.denied, id);
    if (!await _exists(path)) throw FileProblem(FileProblemKind.notFound, id);
    await _deletePath(path);
  });

  static Future<void> _deletePath(String path) async {
    final type = await FileSystemEntity.type(path, followLinks: false);
    switch (type) {
      case FileSystemEntityType.directory:
        await Directory(path).delete(recursive: true);
      case FileSystemEntityType.link:
        await Link(path).delete();
      case FileSystemEntityType.notFound:
        return;
      default:
        await File(path).delete();
    }
  }

  static Future<T> _guard<T>(ResourceId? id, Future<T> Function() body) async {
    try {
      return await body();
    } on Object catch (error) {
      throw problemFrom(error, id);
    }
  }
}

/// Splits large reads so progress and cancellation stay responsive.
class _Chunker extends StreamTransformerBase<List<int>, List<int>> {
  const _Chunker(this.size);

  final int size;

  @override
  Stream<List<int>> bind(Stream<List<int>> stream) async* {
    await for (final chunk in stream) {
      if (chunk.length <= size) {
        yield chunk;
        continue;
      }
      for (var start = 0; start < chunk.length; start += size) {
        yield chunk.sublist(
          start,
          start + size > chunk.length ? chunk.length : start + size,
        );
      }
    }
  }
}
