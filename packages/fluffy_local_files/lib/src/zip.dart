import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

// The layout of a ZIP file: each file's header and data one after another,
// then a directory that lists them all, then the directory's own end.
// https://pkware.cachefly.net/webdocs/casestudies/APPNOTE.TXT

const _localHeader = 0x04034b50;
const _directoryHeader = 0x02014b50;
const _directoryEnd = 0x06054b50;
const _directoryEnd64 = 0x06064b50;
const _directoryLocator64 = 0x07064b50;

/// Stands for "see the 64-bit field" in a 32-bit one.
const _max32 = 0xffffffff;
const _max16 = 0xffff;

const _stored = 0;
const _deflated = 8;
const _chunk = 256 * 1024;

/// Unpacks the ZIP file at [zip] into [folder], which it makes. Returns the
/// names at the top of it. It runs beside the UI, and a failure or a stop
/// leaves [folder] for the caller to remove.
Future<List<String>> extractZip(
  String zip,
  String folder, {
  FileTransfer? transfer,
}) => _beside(transfer, (pace) => _Unpack(zip, folder, pace).run());

/// Packs [paths], with everything in them, into a new ZIP file at [target].
/// It runs beside the UI, and a failure or a stop leaves [target] for the
/// caller to remove.
Future<void> makeZip(
  List<String> paths,
  String target, {
  FileTransfer? transfer,
}) => _beside(transfer, (pace) => _Pack(paths, target, pace).run());

/// Runs [work] in an isolate of its own, passing its progress to [transfer]
/// and a stop back to it.
Future<T> _beside<T>(
  FileTransfer? transfer,
  Future<T> Function(_Pace pace) work,
) async {
  transfer?.check();
  final news = ReceivePort();
  SendPort? stop;
  final heard = news.listen((message) {
    switch (message) {
      case final SendPort port:
        stop = port;
      case (final int bytes, final int? total):
        if (total != null) transfer?.expect(total);
        if (bytes > 0) transfer?.report(bytes);
    }
    if (transfer?.cancelled ?? false) stop?.send(null);
  });
  try {
    return await _spawn(news.sendPort, work);
  } finally {
    await heard.cancel();
    news.close();
  }
}

// On its own, so that what the isolate gets holds no transfer: that one
// belongs to the UI and can't be sent.
Future<T> _spawn<T>(SendPort news, Future<T> Function(_Pace pace) work) =>
    Isolate.run(() async {
      final pace = _Pace(news);
      try {
        return await work(pace);
      } finally {
        pace.close();
      }
    });

/// The working side of a [FileTransfer]: tells how far it is, and lets a
/// stop come in.
class _Pace {
  _Pace(this._news) {
    _stop.listen((_) => _stopped = true);
    _news.send(_stop.sendPort);
  }

  final SendPort _news;
  final _stop = ReceivePort();
  final _since = Stopwatch()..start();
  bool _stopped = false;
  int _bytes = 0;

  void expect(int total) => _news.send((0, total));

  Future<void> step(int bytes) async {
    _bytes += bytes;
    if (_since.elapsedMilliseconds < 50) return;
    _news.send((_bytes, null));
    _bytes = 0;
    // A turn of the event loop, for a stop to arrive in.
    await Future<void>.delayed(Duration.zero);
    _since.reset();
    if (_stopped) throw const FileProblem(FileProblemKind.cancelled);
  }

  void close() {
    _news.send((_bytes, null));
    _stop.close();
  }
}

const _broken = FileProblem(FileProblemKind.unreadable);

/// One file or folder in a ZIP file's directory.
typedef _Item = ({
  List<String> parts,
  bool folder,
  int method,
  int crc,
  int packed,
  int size,
  int offset,
  DateTime? modified,

  /// Whether it's a program, where its system keeps that.
  bool runs,
});

class _Unpack {
  _Unpack(this.zip, this.folder, this.pace);

  final String zip;
  final String folder;
  final _Pace pace;
  final _programs = <String>[];

  Future<List<String>> run() async {
    final file = File(zip).openSync();
    try {
      final items = _directory(file);
      Directory(folder).createSync();
      // Names the disk sees as one, such as "A" and "a", get one folder,
      // and a second file with the same name gets a name of its own.
      final folders = <String, String>{'': folder};
      final taken = <String>{};
      for (final item in items) {
        final parts = item.parts;
        final parent = item.folder ? parts : parts.sublist(0, parts.length - 1);
        final into = _folderFor(parent, folders, taken);
        if (!item.folder) {
          await _file(file, item, _free(into, parts.last, taken));
        }
        await pace.step(0);
      }
      _allowPrograms();
      return [
        for (final entry in Directory(folder).listSync(followLinks: false))
          p.basename(entry.path),
      ];
    } finally {
      file.closeSync();
    }
  }

  /// Lets programs run as they did where they came from.
  void _allowPrograms() {
    if (Platform.isWindows) return;
    for (var at = 0; at < _programs.length; at += 200) {
      try {
        Process.runSync('chmod', ['+x', '--', ..._programs.skip(at).take(200)]);
      } on ProcessException {
        return;
      }
    }
  }

  static String _folderFor(
    List<String> parts,
    Map<String, String> folders,
    Set<String> taken,
  ) {
    var key = '';
    var path = folders['']!;
    for (final part in parts) {
      key = '$key/${part.toLowerCase()}';
      final known = folders[key];
      if (known == null) {
        path = _free(path, part, taken, folder: true);
        Directory(path).createSync();
        folders[key] = path;
      } else {
        path = known;
      }
    }
    return path;
  }

  static String _free(
    String parent,
    String name,
    Set<String> taken, {
    bool folder = false,
  }) {
    for (var n = 1; ; n++) {
      final path = p.join(
        parent,
        n == 1 ? name : numberedName(name, n, folder: folder),
      );
      if (taken.add(path.toLowerCase())) return path;
    }
  }

  Future<void> _file(RandomAccessFile file, _Item item, String target) async {
    file.setPositionSync(item.offset);
    final header = _View(file.readSync(30));
    if (header.length < 30 || header.u32(0) != _localHeader) throw _broken;
    file.setPositionSync(item.offset + 30 + header.u16(26) + header.u16(28));
    final filter = item.method == _deflated
        ? RawZLibFilter.inflateFilter(raw: true)
        : null;
    final out = File(target).openSync(mode: FileMode.writeOnly);
    final crc = _Crc32();
    var written = 0;
    void write(List<int> bytes) {
      written += bytes.length;
      // More than the directory promised: made to fill the disk, or broken.
      if (written > item.size) throw _broken;
      crc.add(bytes);
      out.writeFromSync(bytes);
    }

    try {
      var left = item.packed;
      while (left > 0) {
        final bytes = file.readSync(left < _chunk ? left : _chunk);
        if (bytes.isEmpty) throw _broken;
        left -= bytes.length;
        if (filter == null) {
          write(bytes);
        } else {
          filter.process(bytes, 0, bytes.length);
          for (
            var out = filter.processed(flush: false);
            out != null;
            out = filter.processed(flush: false)
          ) {
            if (out.isNotEmpty) write(out);
            await pace.step(0);
          }
        }
        await pace.step(bytes.length);
      }
      if (filter != null) {
        for (
          var out = filter.processed(end: true);
          out != null;
          out = filter.processed(end: true)
        ) {
          if (out.isNotEmpty) write(out);
          await pace.step(0);
        }
      }
    } on FormatException {
      throw _broken;
    } finally {
      out.closeSync();
    }
    if (written != item.size || crc.value != item.crc) throw _broken;
    if (item.runs) _programs.add(target);
    if (item.modified case final modified?) {
      try {
        File(target).setLastModifiedSync(modified);
      } on FileSystemException {
        // Some disks keep no dates of their own.
      }
    }
  }

  List<_Item> _directory(RandomAccessFile file) {
    final length = file.lengthSync();
    // The end holds a comment of up to 65,535 bytes.
    final tail = length < 22 + _max16 ? length : 22 + _max16;
    file.setPositionSync(length - tail);
    final last = _View(file.readSync(tail));
    var at = last.length - 22;
    while (at >= 0 &&
        (last.u32(at) != _directoryEnd ||
            at + 22 + last.u16(at + 20) > last.length)) {
      at--;
    }
    if (at < 0) throw _broken;
    final end = length - tail + at;
    var disk = last.u16(at + 4);
    var count = last.u16(at + 10);
    var size = last.u32(at + 12);
    var offset = last.u32(at + 16);
    var after = end;
    if (count == _max16 || size == _max32 || offset == _max32) {
      final locator = end < 20 ? null : _read(file, end - 20, 20);
      if (locator != null && locator.u32(0) == _directoryLocator64) {
        final at64 = locator.u64(8);
        final end64 = _read(file, at64, 56);
        if (end64.u32(0) != _directoryEnd64) throw _broken;
        disk = end64.u32(16);
        count = end64.u64(32);
        size = end64.u64(40);
        offset = end64.u64(48);
        after = at64;
      }
    }
    // One of a ZIP file split into several.
    if (disk != 0) throw _broken;
    if (size < 0 || offset < 0 || size > after) throw _broken;
    // A program that unpacks itself comes before its files, and not every
    // one counts itself in the offsets.
    var before = 0;
    if (count > 0 && _read(file, offset, 4).u32(0) != _directoryHeader) {
      before = after - size - offset;
      if (before < 0) throw _broken;
    }
    final directory = _read(file, before + offset, size);
    final items = <_Item>[];
    for (var pos = 0, n = 0; n < count; n++) {
      if (pos + 46 > directory.length ||
          directory.u32(pos) != _directoryHeader) {
        throw _broken;
      }
      final names = directory.u16(pos + 28);
      final extras = directory.u16(pos + 30);
      final next = pos + 46 + names + extras + directory.u16(pos + 32);
      if (next > directory.length) throw _broken;
      final item = _item(directory, pos, names, extras, before);
      if (item != null) items.add(item);
      pos = next;
    }
    return items;
  }

  static _View _read(RandomAccessFile file, int at, int length) {
    if (at < 0 || at + length > file.lengthSync()) throw _broken;
    file.setPositionSync(at);
    return _View(file.readSync(length));
  }

  static _Item? _item(_View view, int at, int names, int extras, int before) {
    final flags = view.u16(at + 8);
    final method = view.u16(at + 10);
    var packed = view.u32(at + 20);
    var size = view.u32(at + 24);
    var offset = view.u32(at + 42);
    var modified = _dosDate(view.u16(at + 14), view.u16(at + 12));
    final raw = view.bytes(at + 46, names);
    String? unicode;
    final end = at + 46 + names + extras;
    for (var pos = at + 46 + names; pos + 4 <= end;) {
      final id = view.u16(pos);
      final length = view.u16(pos + 2);
      var field = pos + 4;
      final stop = field + length;
      if (stop > end) break;
      switch (id) {
        // The sizes and the offset that don't fit in 32 bits, in order.
        case 0x0001:
          int wide(int narrow) {
            if (narrow != _max32) return narrow;
            if (field + 8 > stop) throw _broken;
            field += 8;
            return view.u64(field - 8);
          }
          size = wide(size);
          packed = wide(packed);
          offset = wide(offset);
        // The time in seconds since 1970, which knows no time zones.
        case 0x5455 when length >= 5 && view.u8(field) & 1 != 0:
          modified = DateTime.fromMillisecondsSinceEpoch(
            view.i32(field + 1) * 1000,
          );
        // The name in Unicode, beside one in an older encoding.
        case 0x7075 when length > 5 && view.u8(field) == 1:
          if (view.u32(field + 1) == (_Crc32()..add(raw)).value) {
            unicode = utf8.decode(
              view.bytes(field + 5, length - 5),
              allowMalformed: true,
            );
          }
      }
      pos = stop;
    }
    final name = unicode ?? _name(raw, flags & 0x800 != 0);
    final folder = name.endsWith('/') || name.endsWith(r'\');
    final parts = <String>[];
    for (final part in name.split(RegExp(r'[/\\]'))) {
      if (part.isEmpty || part == '.') continue;
      // A name that leads out of the folder is never there by mistake.
      if (part == '..') throw _broken;
      parts.add(safeName(part));
    }
    // macOS keeps its own notes about the files in this folder.
    if (parts.isEmpty || parts.first == '__MACOSX') return null;
    if (!folder) {
      if (flags & 1 != 0) throw const FileProblem(FileProblemKind.locked);
      if (method != _stored && method != _deflated) throw _broken;
      if (packed < 0 || size < 0 || offset < 0) throw _broken;
      if (method == _stored && packed != size) throw _broken;
    }
    return (
      parts: parts,
      folder: folder,
      method: method,
      crc: view.u32(at + 16),
      packed: packed,
      size: size,
      offset: before + offset,
      modified: modified,
      // Made on Unix, a file that its owner may run.
      runs: view.u8(at + 5) == 3 && view.u32(at + 38) >> 16 & 0xf040 == 0x8040,
    );
  }

  /// Names are in UTF-8 when the file says so. Many programs write UTF-8
  /// without saying so, and older ones the PC's first character set.
  static String _name(Uint8List raw, bool unicode) {
    if (!unicode) {
      try {
        return utf8.decode(raw);
      } on FormatException {
        return String.fromCharCodes([
          for (final byte in raw)
            byte < 0x80 ? byte : _cp437.codeUnitAt(byte - 0x80),
        ]);
      }
    }
    return utf8.decode(raw, allowMalformed: true);
  }

  static const _cp437 =
      'ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜ¢£¥₧ƒáíóúñÑªº¿⌐¬½¼¡«»'
      '░▒▓│┤╡╢╖╕╣║╗╝╜╛┐└┴┬├─┼╞╟╚╔╩╦╠═╬╧╨╤╥╙╘╒╓╫╪┘┌█▄▌▐▀'
      'αßΓπΣσµτΦΘΩδ∞φε∩≡±≥≤⌠⌡÷≈°∙·√ⁿ²■\u00a0';

  static DateTime? _dosDate(int date, int time) {
    final month = date >> 5 & 15;
    final day = date & 31;
    if (month < 1 || month > 12 || day < 1) return null;
    return DateTime(
      1980 + (date >> 9),
      month,
      day,
      time >> 11,
      time >> 5 & 63,
      (time & 31) * 2,
    );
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

/// One file, folder or link on its way into a ZIP file.
typedef _Source = ({String path, String name, FileStat stat, String? link});

class _Pack {
  _Pack(this.paths, this.target, this.pace);

  final List<String> paths;
  final String target;
  final _Pace pace;

  Future<void> run() async {
    final sources = <_Source>[];
    final taken = <String>{};
    for (final path in paths) {
      final name = p.basename(path);
      var free = name;
      for (var n = 2; !taken.add(free.toLowerCase()); n++) {
        free = numberedName(name, n);
      }
      await _collect(path, free, sources);
    }
    pace.expect(sources.fold(0, (sum, source) => sum + _sizeOf(source)));
    final out = File(target).openSync(mode: FileMode.write);
    try {
      final directory = BytesBuilder();
      for (final source in sources) {
        directory.add(await _add(out, source));
      }
      final at = out.positionSync();
      final bytes = directory.takeBytes();
      out.writeFromSync(bytes);
      out.writeFromSync(_end(sources.length, at, bytes.length));
      out.flushSync();
    } finally {
      out.closeSync();
    }
  }

  static int _sizeOf(_Source source) =>
      source.link == null && source.stat.type == FileSystemEntityType.file
      ? source.stat.size
      : 0;

  Future<void> _collect(String path, String name, List<_Source> into) async {
    await pace.step(0);
    final type = FileSystemEntity.typeSync(path, followLinks: false);
    switch (type) {
      case FileSystemEntityType.notFound:
        throw FileProblem(FileProblemKind.notFound, ResourceId(path));
      case FileSystemEntityType.link:
        into.add((
          path: path,
          name: name,
          stat: FileStat.statSync(path),
          link: Link(path).targetSync(),
        ));
      case FileSystemEntityType.directory:
        into.add((
          path: path,
          name: '$name/',
          stat: FileStat.statSync(path),
          link: null,
        ));
        final children = Directory(path).listSync(followLinks: false)
          ..sort((a, b) => a.path.compareTo(b.path));
        for (final child in children) {
          // Something Files is still writing.
          if (child.path.endsWith('.fluffy-part')) continue;
          await _collect(child.path, '$name/${p.basename(child.path)}', into);
        }
      case FileSystemEntityType.file:
        into.add((
          path: path,
          name: name,
          stat: FileStat.statSync(path),
          link: null,
        ));
      default:
        // A pipe or a socket holds nothing to keep.
        break;
    }
  }

  /// Writes one header and its data. Returns its entry for the directory.
  Future<Uint8List> _add(RandomAccessFile out, _Source source) async {
    final name = utf8.encode(source.name);
    final offset = out.positionSync();
    final expected = _sizeOf(source);
    // Deflate can make a file that doesn't shrink a little larger.
    final wide = expected > 0xff000000;
    final method = expected > 0 && !_isPacked(source.name)
        ? _deflated
        : _stored;
    final (date, time) = _dosDate(source.stat.modified);

    Uint8List header(int crc, int packed, int size) =>
        (_Bytes()
              ..u32(_localHeader)
              ..u16(wide ? 45 : 20)
              ..u16(0x800)
              ..u16(method)
              ..u16(time)
              ..u16(date)
              ..u32(crc)
              ..u32(wide ? _max32 : packed)
              ..u32(wide ? _max32 : size)
              ..u16(name.length)
              ..u16(wide ? 20 : 0)
              ..raw(name)
              ..wide(wide ? [size, packed] : const []))
            .take();

    // Written again once the sizes are known.
    out.writeFromSync(header(0, 0, 0));
    final start = out.positionSync();
    final crc = _Crc32();
    var size = 0;
    if (source.link case final link?) {
      final bytes = utf8.encode(link);
      size = bytes.length;
      crc.add(bytes);
      out.writeFromSync(bytes);
    } else if (expected > 0) {
      size = await _data(out, source.path, expected, method, crc);
    }
    final end = out.positionSync();
    final packed = end - start;
    out.setPositionSync(offset);
    out.writeFromSync(header(crc.value, packed, size));
    out.setPositionSync(end);

    final far = offset >= _max32;
    final extra = [
      if (wide) ...[size, packed],
      if (far) offset,
    ];
    return (_Bytes()
          ..u32(_directoryHeader)
          // Made on Unix, so the permissions below count.
          ..u16(3 << 8 | 45)
          ..u16(extra.isEmpty ? 20 : 45)
          ..u16(0x800)
          ..u16(method)
          ..u16(time)
          ..u16(date)
          ..u32(crc.value)
          ..u32(wide ? _max32 : packed)
          ..u32(wide ? _max32 : size)
          ..u16(name.length)
          ..u16(extra.isEmpty ? 0 : 4 + extra.length * 8)
          ..u16(0)
          ..u16(0)
          ..u16(0)
          ..u32(_mode(source) << 16 | (source.name.endsWith('/') ? 0x10 : 0))
          ..u32(far ? _max32 : offset)
          ..raw(name)
          ..wide(extra))
        .take();
  }

  Future<int> _data(
    RandomAccessFile out,
    String path,
    int expected,
    int method,
    _Crc32 crc,
  ) async {
    final file = File(path).openSync();
    final filter = method == _deflated
        ? RawZLibFilter.deflateFilter(raw: true)
        : null;
    void drain({required bool end}) {
      for (
        var packed = filter!.processed(flush: false, end: end);
        packed != null;
        packed = filter.processed(flush: false, end: end)
      ) {
        out.writeFromSync(packed);
      }
    }

    try {
      // A file that grows meanwhile is kept as long as it was.
      var size = 0;
      while (size < expected) {
        final left = expected - size;
        final bytes = file.readSync(left < _chunk ? left : _chunk);
        if (bytes.isEmpty) break;
        size += bytes.length;
        crc.add(bytes);
        if (filter == null) {
          out.writeFromSync(bytes);
        } else {
          filter.process(bytes, 0, bytes.length);
          drain(end: false);
        }
        await pace.step(bytes.length);
      }
      if (filter != null) drain(end: true);
      return size;
    } finally {
      file.closeSync();
    }
  }

  static Uint8List _end(int count, int at, int size) {
    final wide = count >= _max16 || at >= _max32 || size >= _max32;
    final bytes = _Bytes();
    if (wide) {
      bytes
        ..u32(_directoryEnd64)
        ..u64(44)
        ..u16(3 << 8 | 45)
        ..u16(45)
        ..u32(0)
        ..u32(0)
        ..u64(count)
        ..u64(count)
        ..u64(size)
        ..u64(at)
        ..u32(_directoryLocator64)
        ..u32(0)
        ..u64(at + size)
        ..u32(1);
    }
    return (bytes
          ..u32(_directoryEnd)
          ..u16(0)
          ..u16(0)
          ..u16(wide ? _max16 : count)
          ..u16(wide ? _max16 : count)
          ..u32(wide ? _max32 : size)
          ..u32(wide ? _max32 : at)
          ..u16(0))
        .take();
  }

  static int _mode(_Source source) {
    if (source.link != null) return 0xa1ff;
    final folder = source.stat.type == FileSystemEntityType.directory;
    final kind = folder ? 0x4000 : 0x8000;
    if (Platform.isWindows) return kind | (folder ? 0x1ed : 0x1a4);
    return kind | source.stat.mode & 0x1ff;
  }

  /// Files that are packed already only lose time by being packed again.
  static bool _isPacked(String name) => const {
    '.zip', '.7z', '.rar', '.gz', '.xz', '.bz2', '.zst', '.apk', '.jar', //
    '.jpg', '.jpeg', '.png', '.gif', '.webp', '.heic', '.heif', '.avif',
    '.mp3', '.m4a', '.aac', '.ogg', '.opus', '.flac', //
    '.mp4', '.m4v', '.mkv', '.mov', '.webm', '.avi', '.3gp',
    '.docx', '.xlsx', '.pptx', '.odt', '.ods', '.odp', '.epub',
  }.contains(p.extension(name).toLowerCase());

  static (int, int) _dosDate(DateTime modified) {
    if (modified.year < 1980) return (1 << 5 | 1, 0);
    final year = modified.year > 2107 ? 2107 : modified.year;
    return (
      (year - 1980) << 9 | modified.month << 5 | modified.day,
      modified.hour << 11 | modified.minute << 5 | modified.second >> 1,
    );
  }
}

/// Reads little-endian numbers from some bytes.
class _View {
  _View(this._bytes) : _data = ByteData.sublistView(_bytes);

  final Uint8List _bytes;
  final ByteData _data;

  int get length => _bytes.length;
  int u8(int at) => _data.getUint8(at);
  int u16(int at) => _data.getUint16(at, Endian.little);
  int u32(int at) => _data.getUint32(at, Endian.little);
  int i32(int at) => _data.getInt32(at, Endian.little);
  int u64(int at) => _data.getInt64(at, Endian.little);
  Uint8List bytes(int at, int length) =>
      Uint8List.sublistView(_bytes, at, at + length);
}

/// Writes little-endian numbers.
class _Bytes {
  final _out = BytesBuilder();

  void _number(int value, int bytes) {
    for (var i = 0; i < bytes; i++) {
      _out.addByte(value >> i * 8 & 0xff);
    }
  }

  void u16(int value) => _number(value, 2);
  void u32(int value) => _number(value, 4);
  void u64(int value) => _number(value, 8);
  void raw(List<int> bytes) => _out.add(bytes);

  /// The field for numbers that don't fit in 32 bits, if there are any.
  void wide(List<int> values) {
    if (values.isEmpty) return;
    u16(1);
    u16(values.length * 8);
    values.forEach(u64);
  }

  Uint8List take() => _out.takeBytes();
}

/// The checksum a ZIP file keeps of each file in it.
class _Crc32 {
  static final _table = () {
    final table = Uint32List(256);
    for (var n = 0; n < 256; n++) {
      var c = n;
      for (var k = 0; k < 8; k++) {
        c = c & 1 != 0 ? 0xedb88320 ^ c >> 1 : c >> 1;
      }
      table[n] = c;
    }
    return table;
  }();

  int _crc = 0xffffffff;

  int get value => _crc ^ 0xffffffff;

  void add(List<int> bytes) {
    final table = _table;
    var crc = _crc;
    for (var i = 0; i < bytes.length; i++) {
      crc = table[(crc ^ bytes[i]) & 0xff] ^ crc >> 8;
    }
    _crc = crc;
  }
}
