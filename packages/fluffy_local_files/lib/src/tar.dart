import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'unpacking.dart';

const _chunk = 256 * 1024;

/// Unpacks the TAR file at [tar], compressed or not, into [folder], which it
/// makes. Returns the names at the top of it. It runs beside the UI, and a
/// failure or a stop leaves [folder] for the caller to remove.
Future<List<String>> extractTar(
  String tar,
  String folder, {
  FileTransfer? transfer,
}) => beside(transfer, (pace) => _Untar(tar, folder, pace).run());

/// Unpacks the one file in [packed], such as a `.gz`, into [folder], which it
/// makes, and calls it [name]. Otherwise like [extractTar].
Future<List<String>> extractOne(
  String packed,
  String folder,
  String name, {
  FileTransfer? transfer,
}) => beside(transfer, (pace) => _extractOne(packed, folder, name, pace));

Future<List<String>> _extractOne(
  String packed,
  String folder,
  String name,
  Pace pace,
) async {
  final safe = safeName(name);
  Directory(folder).createSync();
  final bytes = _decoded(packed, pace);
  if (bytes == null) throw broken;
  final target = Places(folder).free(folder, safe);
  try {
    await _write(target, bytes, pace);
  } on FormatException {
    throw broken;
  }
  setModified(target, File(packed).lastModifiedSync());
  return [safe];
}

Future<void> _write(String target, Stream<List<int>> bytes, Pace pace) async {
  final out = File(target).openSync(mode: FileMode.writeOnly);
  try {
    await for (final piece in bytes) {
      out.writeFromSync(piece);
      // A small file can unpack to a huge one, with nothing read meanwhile.
      await pace.step(0);
    }
  } finally {
    out.closeSync();
  }
}

/// What the file at [path] holds once decompressed, or null when it isn't
/// compressed. Its first bytes tell, since names are wrong at times.
Stream<List<int>>? _decoded(String path, Pace pace) {
  final file = File(path).openSync();
  final Uint8List head;
  try {
    head = file.readSync(6);
  } finally {
    file.closeSync();
  }
  bool starts(List<int> magic) =>
      head.length >= magic.length &&
      Iterable<int>.generate(magic.length).every((i) => head[i] == magic[i]);
  final bytes = _read(path, pace);
  if (starts(const [0x1f, 0x8b])) return _gunzip(bytes);
  if (starts(const [0xfd, 0x37, 0x7a, 0x58, 0x5a, 0])) {
    return _decode(const XzDecoderConverter(), bytes);
  }
  if (starts(const [0x42, 0x5a, 0x68])) {
    return _decode(const BZip2DecoderConverter(), bytes);
  }
  if (starts(const [0x28, 0xb5, 0x2f, 0xfd])) {
    return _decode(const ZstdDecoderConverter(), bytes);
  }
  return null;
}

Stream<List<int>> _read(String path, Pace pace) async* {
  final file = File(path).openSync();
  try {
    for (;;) {
      final bytes = file.readSync(_chunk);
      if (bytes.isEmpty) return;
      yield bytes;
      await pace.step(bytes.length);
    }
  } finally {
    file.closeSync();
  }
}

/// Decompresses [bytes] no faster than what comes out is used. Bound to a
/// stream, these decoders read on while the disk still writes, and the rest
/// of a large archive would wait in memory.
Stream<List<int>> _decode(
  Converter<List<int>, List<int>> decoder,
  Stream<List<int>> bytes,
) async* {
  final out = _Pieces();
  final sink = decoder.startChunkedConversion(out);
  await for (final piece in bytes) {
    // A few bytes can stand for megabytes, so only a few go in at a time.
    for (var at = 0; at < piece.length; at += _sip) {
      final end = at + _sip;
      sink.add(piece.sublist(at, end < piece.length ? end : piece.length));
      yield* out.take();
    }
  }
  sink.close();
  yield* out.take();
}

const _sip = 1024;

/// Holds what a decoder gives until it's taken.
class _Pieces implements Sink<List<int>> {
  final _held = <List<int>>[];

  @override
  void add(List<int> piece) => _held.add(piece);

  @override
  void close() {}

  Stream<List<int>> take() async* {
    while (_held.isNotEmpty) {
      yield _held.removeAt(0);
    }
  }
}

/// Decompresses gzip. Dart's decoder takes a file that was cut off for a
/// whole one. So a second part with a known text goes in behind it: only
/// after a whole file does that text come out.
Stream<List<int>> _gunzip(Stream<List<int>> bytes) async* {
  final mark = ascii.encode('the whole file came before this');
  Stream<List<int>> marked() async* {
    yield* bytes;
    yield gzip.encode(mark);
  }

  // The last bytes so far, which may be the mark.
  var held = Uint8List(0);
  await for (final piece in marked().transform(gzip.decoder)) {
    final all =
        (BytesBuilder(copy: false)
              ..add(held)
              ..add(piece))
            .takeBytes();
    final ready = all.length - mark.length;
    if (ready <= 0) {
      held = all;
      continue;
    }
    yield Uint8List.sublistView(all, 0, ready);
    held = Uint8List.fromList(Uint8List.sublistView(all, ready));
  }
  if (held.length != mark.length) throw broken;
  for (var i = 0; i < mark.length; i++) {
    if (held[i] != mark[i]) throw broken;
  }
}

class _Untar {
  _Untar(this.tar, this.folder, this.pace);

  final String tar;
  final String folder;
  final Pace pace;

  /// Where each file and link of the archive is, by its name there.
  final _paths = <String, String>{};

  /// What each link points to, by its name.
  final _links = <String, String>{};
  final _programs = <String>{};

  Future<List<String>> run() async {
    Directory(folder).createSync();
    final places = Places(folder);
    final bytes = _decoded(tar, pace) ?? _read(tar, pace);
    const names = Utf8Codec(allowMalformed: true);
    var empty = true;
    try {
      await for (final entry in const TarDecoderTransformer(
        filenameEncoding: names,
      ).bind(bytes)) {
        empty = false;
        await _entry(entry, places);
        await pace.step(0);
      }
    } on FormatException {
      throw broken;
    }
    if (empty) throw broken;
    // Only now, so that nothing in the archive is written through a link.
    _links.forEach(_link);
    allowPrograms([..._programs]);
    return [
      for (final entry in Directory(folder).listSync(followLinks: false))
        p.basename(entry.path),
    ];
  }

  Future<void> _entry(TarEntry entry, Places places) async {
    final parts = safeParts(entry.name.split('/'));
    if (parts.isEmpty) return;
    if (entry.isDirectory) {
      places.folder(parts);
      return;
    }
    final link = entry.symbolicLink;
    final hard = entry.type == TarEntryType.hardLink;
    // Devices and such have no place in a folder of files.
    if (!entry.isFile &&
        entry.type != TarEntryType.contiguousFile &&
        !((hard || entry.isSymbolicLink) && link != null)) {
      return;
    }
    final name = parts.join('/');
    final parent = parts.sublist(0, parts.length - 1);
    // A name that comes twice stands for its last one, as when a file was
    // added to the archive again after a change.
    final path = _paths[name] ??= places.free(
      places.folder(parent),
      parts.last,
    );
    _links.remove(name);
    _programs.remove(path);
    if (entry.isSymbolicLink) {
      final file = File(path);
      if (file.existsSync()) file.deleteSync();
      _links[name] = link!;
      return;
    }
    if (hard) {
      // Another name for a file that came before: it gets a copy.
      final from = _paths[_target(name, link!)];
      if (from == null || !File(from).existsSync()) throw broken;
      if (from != path) File(from).copySync(path);
      if (_programs.contains(from)) _programs.add(path);
      return;
    }
    await _write(path, entry.content, pace);
    if (File(path).lengthSync() != entry.size) throw broken;
    if (entry.mode & 0x40 != 0) _programs.add(path);
    setModified(
      path,
      DateTime.fromMillisecondsSinceEpoch(entry.lastModTime * 1000),
    );
  }

  void _link(String name, String target) {
    final path = _paths[name]!;
    try {
      Link(path).createSync(target);
      return;
    } on FileSystemException {
      // Android's shared storage has no links, and Windows asks for a
      // permission: a copy of the file does the same there.
    }
    String? at = name;
    for (var steps = 0; at != null && steps < 20; steps++) {
      final next = _links[at];
      if (next == null) break;
      at = _target(at, next);
    }
    final from = _paths[at];
    if (from == null || _links.containsKey(at)) return;
    File(from).copySync(path);
    if (_programs.contains(from)) _programs.add(path);
  }

  /// The name in the archive that [link], found at [name], points to, or null
  /// when that is outside.
  static String? _target(String name, String link) {
    if (link.startsWith('/')) return null;
    final parts = name.split('/')..removeLast();
    for (final part in link.split('/')) {
      if (part.isEmpty || part == '.') continue;
      if (part != '..') {
        parts.add(safeName(part));
      } else if (parts.isEmpty) {
        return null;
      } else {
        parts.removeLast();
      }
    }
    return parts.join('/');
  }
}
