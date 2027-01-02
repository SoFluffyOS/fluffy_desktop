import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart' show Digest;
import 'package:ffi/ffi.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

// What unpacking and packing share, whatever the kind of file.

/// Runs [work] in an isolate of its own, passing its progress to [transfer]
/// and a stop back to it.
Future<T> beside<T>(
  FileTransfer? transfer,
  Future<T> Function(Pace pace) work,
) async {
  transfer?.check();
  final news = ReceivePort();
  // Both sides see this byte: work that never pauses hears no messages.
  final stop = calloc<Uint8>();
  final heard = news.listen((message) {
    if (message case (final int bytes, final int? total)) {
      if (total != null) transfer?.expect(total);
      if (bytes > 0) transfer?.report(bytes);
    }
    if (transfer?.cancelled ?? false) stop.value = 1;
  });
  try {
    return await _spawn(news.sendPort, stop.address, work);
  } finally {
    await heard.cancel();
    news.close();
    calloc.free(stop);
  }
}

// On its own, so that what the isolate gets holds no transfer: that one
// belongs to the UI and can't be sent.
Future<T> _spawn<T>(
  SendPort news,
  int stop,
  Future<T> Function(Pace pace) work,
) => Isolate.run(() async {
  final pace = Pace(news, Pointer.fromAddress(stop));
  try {
    return await work(pace);
  } finally {
    pace.close();
  }
});

/// The working side of a [FileTransfer]: tells how far it is, and lets a
/// stop come in.
class Pace {
  Pace(this._news, this._stop);

  final SendPort _news;
  final Pointer<Uint8> _stop;
  final _since = Stopwatch()..start();
  int _bytes = 0;

  void expect(int total) => _news.send((0, total));

  /// [bytes] more are done.
  void now(int bytes) {
    _bytes += bytes;
    if (_since.elapsedMilliseconds < 50) return;
    _news.send((_bytes, null));
    _bytes = 0;
    _since.reset();
    if (_stop.value != 0) throw const FileProblem(FileProblemKind.cancelled);
  }

  Future<void> step(int bytes) async => now(bytes);

  void close() => _news.send((_bytes, null));
}

/// Keeps the sum that a hash made piece by piece ends with.
class DigestSink implements Sink<Digest> {
  late Digest value;

  @override
  void add(Digest data) => value = data;

  @override
  void close() {}
}

/// What is thrown for a file that can't be unpacked.
const broken = FileProblem(FileProblemKind.unreadable);

/// Where the items of an archive land in the folder it's unpacked into.
///
/// Names the disk sees as one, such as "A" and "a", get one folder, and a
/// second file with the same name gets a name of its own.
class Places {
  Places(String folder) : _folders = {'': folder};

  final Map<String, String> _folders;
  final _taken = <String>{};

  /// The folder for [parts], which it makes.
  String folder(List<String> parts) {
    var key = '';
    var path = _folders['']!;
    for (final part in parts) {
      key = '$key/${part.toLowerCase()}';
      final known = _folders[key];
      if (known == null) {
        path = free(path, part, folder: true);
        Directory(path).createSync();
        _folders[key] = path;
      } else {
        path = known;
      }
    }
    return path;
  }

  /// A path in [parent] that nothing else has, called [name] or nearly so.
  String free(String parent, String name, {bool folder = false}) {
    for (var n = 1; ; n++) {
      final path = p.join(
        parent,
        n == 1 ? name : numberedName(name, n, folder: folder),
      );
      if (_taken.add(path.toLowerCase())) return path;
    }
  }
}

/// The [names] on the way to an item, as the disk can hold them.
List<String> safeParts(Iterable<String> names) {
  final parts = <String>[];
  for (final name in names) {
    if (name.isEmpty || name == '.') continue;
    // A name that leads out of the folder is never there by mistake.
    if (name == '..') throw broken;
    parts.add(safeName(name));
  }
  return parts;
}

/// Lets [programs] run as they did where they came from.
void allowPrograms(List<String> programs) {
  if (Platform.isWindows) return;
  for (var at = 0; at < programs.length; at += 200) {
    try {
      Process.runSync('chmod', ['+x', '--', ...programs.skip(at).take(200)]);
    } on ProcessException {
      return;
    }
  }
}

void setModified(String path, DateTime modified) {
  try {
    File(path).setLastModifiedSync(modified);
  } on FileSystemException {
    // Some disks keep no dates of their own.
  }
}

/// [name] with what common disks refuse replaced, so that a file from
/// another system still comes out.
String safeName(String name) {
  var safe = name.replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), '_');
  safe = safe.replaceFirst(RegExp(r'[ .]$'), '_');
  final stem = safe.split('.').first.toUpperCase();
  return RegExp(r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])$').hasMatch(stem)
      ? '_$safe'
      : safe;
}

/// [name] with [n] before its ending, as in "Report (2).pdf".
String numberedName(String name, int n, {bool folder = false}) {
  final dot = folder ? -1 : name.lastIndexOf('.');
  return dot > 0
      ? '${name.substring(0, dot)} ($n)${name.substring(dot)}'
      : '$name ($n)';
}
