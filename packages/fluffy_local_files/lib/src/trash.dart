import 'dart:convert';
import 'dart:io';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'errors.dart';
import 'recycle_bin.dart';

typedef TrashedItem = ({
  String token,
  String original,
  bool folder,
  DateTime? trashed,
  int? size,
});

/// Where [LocalFileSource] puts trashed items. Pick the one the platform's
/// own file manager understands.
abstract interface class TrashStrategy {
  /// Whether items can be listed, restored and purged.
  bool get canRestore;

  /// Moves [path] to the trash and returns a token for [restore].
  Future<String> trash(String path);

  /// Puts the item back at [original] and returns that path.
  Future<String> restore(String token, String original);

  Future<List<TrashedItem>> list();

  Future<void> purge(String token);

  /// The platform's usual trash for the current user, or null when there is
  /// no system trash and the host should pick a folder.
  static TrashStrategy? system() {
    if (Platform.isWindows) return const WindowsRecycleBin();
    if (Platform.isLinux) {
      final data = Platform.environment['XDG_DATA_HOME'];
      final home = Platform.environment['HOME'];
      if (data != null && data.isNotEmpty) {
        return FreedesktopTrash(p.join(data, 'Trash'));
      }
      if (home != null) {
        return FreedesktopTrash(p.join(home, '.local', 'share', 'Trash'));
      }
    }
    return null;
  }
}

Future<void> _moveAcross(String from, String to) async {
  final type = await FileSystemEntity.type(from, followLinks: false);
  try {
    if (type == FileSystemEntityType.directory) {
      await Directory(from).rename(to);
    } else {
      await File(from).rename(to);
    }
  } on FileSystemException catch (error) {
    if (!crossesVolumes(error)) rethrow;
    await _copyTree(from, to);
    if (type == FileSystemEntityType.directory) {
      await Directory(from).delete(recursive: true);
    } else {
      await File(from).delete();
    }
  }
}

Future<void> _copyTree(String from, String to) async {
  if (await FileSystemEntity.isDirectory(from)) {
    await Directory(to).create();
    await for (final child in Directory(from).list(followLinks: false)) {
      await _copyTree(child.path, p.join(to, p.basename(child.path)));
    }
  } else {
    await File(from).copy(to);
  }
}

Future<void> _remove(String path) async {
  final type = await FileSystemEntity.type(path, followLinks: false);
  if (type == FileSystemEntityType.directory) {
    await Directory(path).delete(recursive: true);
  } else if (type != FileSystemEntityType.notFound) {
    await File(path).delete();
  }
}

Future<int?> _sizeOf(String path) async {
  final stat = await FileStat.stat(path);
  return stat.type == FileSystemEntityType.file ? stat.size : null;
}

/// Keeps trashed items in a host folder, with a small record of where each
/// came from. Put [directory] on the same volume as the files for instant
/// moves; other volumes are copied.
class FolderTrash implements TrashStrategy {
  FolderTrash(this.directory);

  final String directory;
  int _counter = 0;

  String get _files => p.join(directory, 'files');
  String get _info => p.join(directory, 'info');

  @override
  bool get canRestore => true;

  @override
  Future<String> trash(String path) async {
    await Directory(_files).create(recursive: true);
    await Directory(_info).create(recursive: true);
    final token = '${DateTime.now().microsecondsSinceEpoch}-${_counter++}';
    final folder = await FileSystemEntity.isDirectory(path);
    final record = File(p.join(_info, '$token.json'));
    await record.writeAsString(
      jsonEncode({
        'path': path,
        'folder': folder,
        'trashed': DateTime.now().toIso8601String(),
        'size': await _sizeOf(path),
      }),
    );
    try {
      await _moveAcross(path, p.join(_files, token));
    } catch (_) {
      await record.delete();
      rethrow;
    }
    return token;
  }

  @override
  Future<String> restore(String token, String original) async {
    final stored = p.join(_files, token);
    if (!await FileSystemEntity.isDirectory(stored) &&
        !await File(stored).exists()) {
      throw const FileProblem(FileProblemKind.notFound);
    }
    await Directory(p.dirname(original)).create(recursive: true);
    await _moveAcross(stored, original);
    await _remove(p.join(_info, '$token.json'));
    return original;
  }

  @override
  Future<List<TrashedItem>> list() async {
    final folder = Directory(_info);
    if (!await folder.exists()) return const [];
    final items = <TrashedItem>[];
    await for (final file in folder.list()) {
      if (file is! File || !file.path.endsWith('.json')) continue;
      try {
        final data = jsonDecode(await file.readAsString()) as Map;
        items.add((
          token: p.basenameWithoutExtension(file.path),
          original: data['path'] as String,
          folder: data['folder'] as bool? ?? false,
          trashed: DateTime.tryParse(data['trashed'] as String? ?? ''),
          size: data['size'] as int?,
        ));
      } on Object {
        continue;
      }
    }
    return items;
  }

  @override
  Future<void> purge(String token) async {
    await _remove(p.join(_files, token));
    await _remove(p.join(_info, '$token.json'));
  }
}

/// The freedesktop.org trash used by Linux desktops, so items trashed here
/// also show up in the system file manager and can be restored there.
class FreedesktopTrash implements TrashStrategy {
  FreedesktopTrash(this.directory);

  final String directory;

  String get _files => p.join(directory, 'files');
  String get _info => p.join(directory, 'info');

  @override
  bool get canRestore => true;

  @override
  Future<String> trash(String path) async {
    await Directory(_files).create(recursive: true);
    await Directory(_info).create(recursive: true);
    final base = p.basename(path);
    final stem = p.basenameWithoutExtension(base);
    final ext = p.extension(base);
    for (var n = 1; ; n++) {
      final name = n == 1 ? base : '$stem $n$ext';
      final info = File(p.join(_info, '$name.trashinfo'));
      try {
        await info.create(exclusive: true);
      } on FileSystemException {
        continue;
      }
      final now = DateTime.now();
      String two(int v) => v.toString().padLeft(2, '0');
      final date =
          '${now.year}-${two(now.month)}-${two(now.day)}T'
          '${two(now.hour)}:${two(now.minute)}:${two(now.second)}';
      await info.writeAsString(
        '[Trash Info]\nPath=${Uri.file(path).path}\nDeletionDate=$date\n',
      );
      try {
        await _moveAcross(path, p.join(_files, name));
      } catch (_) {
        await info.delete();
        rethrow;
      }
      return name;
    }
  }

  @override
  Future<String> restore(String token, String original) async {
    final stored = p.join(_files, token);
    if (await FileSystemEntity.type(stored, followLinks: false) ==
        FileSystemEntityType.notFound) {
      throw const FileProblem(FileProblemKind.notFound);
    }
    await Directory(p.dirname(original)).create(recursive: true);
    await _moveAcross(stored, original);
    await _remove(p.join(_info, '$token.trashinfo'));
    return original;
  }

  @override
  Future<List<TrashedItem>> list() async {
    final folder = Directory(_info);
    if (!await folder.exists()) return const [];
    final items = <TrashedItem>[];
    await for (final file in folder.list()) {
      if (file is! File || !file.path.endsWith('.trashinfo')) continue;
      try {
        String? path;
        DateTime? date;
        for (final line in await file.readAsLines()) {
          if (line.startsWith('Path=')) {
            path = Uri.parse('file://${line.substring(5)}').toFilePath();
          } else if (line.startsWith('DeletionDate=')) {
            date = DateTime.tryParse(line.substring(13));
          }
        }
        if (path == null) continue;
        final token = p.basenameWithoutExtension(file.path);
        final stored = p.join(_files, token);
        items.add((
          token: token,
          original: path,
          folder: await FileSystemEntity.isDirectory(stored),
          trashed: date,
          size: await _sizeOf(stored),
        ));
      } on Object {
        continue;
      }
    }
    return items;
  }

  @override
  Future<void> purge(String token) async {
    await _remove(p.join(_files, token));
    await _remove(p.join(_info, '$token.trashinfo'));
  }
}

/// Sends items to the Windows Recycle Bin. Windows has no supported call to
/// restore a specific item, so this strategy cannot list or restore.
class WindowsRecycleBin implements TrashStrategy {
  const WindowsRecycleBin();

  @override
  bool get canRestore => false;

  @override
  Future<String> trash(String path) async {
    if (!await recycle(path)) {
      throw FileProblem(FileProblemKind.failed, ResourceId(path));
    }
    return '';
  }

  @override
  Future<String> restore(String token, String original) =>
      Future.error(const FileProblem(FileProblemKind.unsupported));

  @override
  Future<List<TrashedItem>> list() =>
      Future.error(const FileProblem(FileProblemKind.unsupported));

  @override
  Future<void> purge(String token) =>
      Future.error(const FileProblem(FileProblemKind.unsupported));
}
