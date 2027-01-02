import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' show sha256;
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'aes_cbc.dart';
import 'code_filters.dart';
import 'unpacking.dart';

// The layout of a 7z file: a short start, the packed data, then a header that
// says what is in there. The data comes in blocks, each packed in its own way
// and often with many files one after another.
// https://github.com/ip7z/7zip/blob/main/DOC/7zFormat.txt

/// Unpacks the 7z file at [packed] into [folder], which it makes. Returns the
/// names at the top of it. It runs beside the UI, and a failure or a stop
/// leaves [folder] for the caller to remove.
Future<List<String>> extractSevenZip(
  String packed,
  String folder, {
  String? password,
  FileTransfer? transfer,
}) => beside(
  transfer,
  (pace) async => _Unpack(packed, folder, password, pace).run(),
);

const _wrong = FileProblem(FileProblemKind.wrongPassword);

/// Larger windows into the data that came before take more memory than a
/// phone has to give.
const _mostMemory = 256 * 1024 * 1024;

class _Unpack {
  _Unpack(this.packed, this.folder, this.password, this.pace);

  final String packed;
  final String folder;
  final String? password;
  final Pace pace;
  final _programs = <String>[];

  /// The keys made from the password, which take a moment each.
  final _keys = <String, Uint8List>{};

  List<String> run() {
    final file = File(packed).openSync();
    try {
      final (:items, :blocks) = _header(file);
      if (password == null && blocks.any((block) => block.locked)) {
        throw const FileProblem(FileProblemKind.locked);
      }
      Directory(folder).createSync();
      final places = Places(folder);
      String place(_Item item) {
        final parent = item.parts.sublist(0, item.parts.length - 1);
        return places.free(places.folder(parent), item.parts.last);
      }

      final full = items.where((item) => item.full).iterator;
      for (final block in blocks) {
        final out = _Files(this, place, [
          for (final (size, crc) in block.streams)
            (
              item: full.moveNext() ? full.current : throw broken,
              size: size,
              crc: crc,
            ),
        ]);
        try {
          _unpack(file, block, out);
          out.close();
        } finally {
          out.release();
        }
      }
      if (full.moveNext()) throw broken;
      for (final item in items) {
        if (item.full || item.parts.isEmpty) continue;
        if (item.folder) {
          places.folder(item.parts);
        } else {
          final target = place(item);
          File(target).createSync();
          _finish(item, target);
        }
        pace.now(0);
      }
      allowPrograms(_programs);
      return [
        for (final entry in Directory(folder).listSync(followLinks: false))
          p.basename(entry.path),
      ];
    } finally {
      file.closeSync();
    }
  }

  void _finish(_Item item, String target) {
    if (item.runs) _programs.add(target);
    if (item.modified case final modified?) setModified(target, modified);
  }

  ({List<_Item> items, List<_Block> blocks}) _header(RandomAccessFile file) {
    final start = ByteData.sublistView(file.readSync(32));
    if (start.lengthInBytes < 32 ||
        start.getUint32(0) != 0x377abcaf ||
        start.getUint16(4) != 0x271c) {
      throw broken;
    }
    final offset = start.getUint64(12, Endian.little);
    final size = start.getUint64(20, Endian.little);
    if (size == 0) return (items: const [], blocks: const []);
    final end = file.lengthSync() - 32;
    if (offset < 0 || size < 0 || offset > end || size > end - offset) {
      throw broken;
    }
    file.setPositionSync(32 + offset);
    var bytes = file.readSync(size);
    if (getCrc32(bytes) != start.getUint32(28, Endian.little)) throw broken;
    try {
      for (;;) {
        final header = _Header(bytes);
        final kind = header.byte();
        if (kind == _Id.header) return header.contents();
        if (kind != _Id.packedHeader) throw broken;
        // The header is packed as well, and locked if the names are.
        final block = header.blocks().single;
        if (block.size > _mostMemory) throw broken;
        if (block.locked && password == null) {
          throw const FileProblem(FileProblemKind.locked);
        }
        final out = _Memory(block.size);
        _unpack(file, block, out);
        out.close();
        if (block.crc case final crc? when getCrc32(out.bytes) != crc) {
          throw block.locked ? _wrong : broken;
        }
        bytes = out.bytes;
      }
    } on RangeError {
      // It ends before it's over.
      throw broken;
    } on StateError {
      throw broken;
    }
  }

  void _unpack(RandomAccessFile file, _Block block, ByteTaker out) {
    try {
      _decode(file, block, out);
    } on ArchiveException {
      throw block.locked ? _wrong : broken;
    } on RangeError {
      throw block.locked ? _wrong : broken;
    } on StateError {
      throw block.locked ? _wrong : broken;
    } on FileProblem catch (problem) {
      // Nothing in the file says that a password is wrong: what comes out
      // makes no sense then.
      if (block.locked && problem.kind == FileProblemKind.unreadable) {
        throw _wrong;
      }
      rethrow;
    }
  }

  void _decode(RandomAccessFile file, _Block block, ByteTaker out) {
    /// What a step reads, where it can go back and forth in it.
    AbstractFileHandle open(_Source source) {
      switch (source) {
        case _Packed(:final offset, :final size):
          return _Part(file, 32 + offset, size, pace);
        case _Step(id: _Id.aes):
          final (:key, :start) = _unlock(source.settings);
          return _LockedPart(
            open(source.from.single),
            AesCbc(key),
            start,
            source.size,
          );
        case _Step():
          throw broken;
      }
    }

    void undo(_Source source, ByteTaker to) {
      Uint8List whole(_Source source) {
        if (source.size > _mostMemory) throw broken;
        final memory = _Memory(source.size);
        undo(source, memory);
        memory.close();
        return memory.bytes;
      }

      void through(CodeChange change) {
        final filter = CodeFilter(change, to);
        undo((source as _Step).from.first, filter);
        filter.close();
      }

      switch (source) {
        case _Step(id: _Id.lzma, :final from, :final settings, :final size):
          final input = InputFileStream.withFileHandle(open(from.single));
          _lzma(input, settings, size, _Sink(to, pace));
        case _Step(id: _Id.lzma2, :final from, :final settings):
          final input = InputFileStream.withFileHandle(open(from.single));
          _lzma2(input, settings, _Sink(to, pace));
        case _Step(id: _Id.copy, :final from):
          undo(from.single, to);
        case _Step(id: _Id.x86):
          through(X86Code());
        case _Step(id: _Id.arm64):
          through(Arm64Code());
        case _Step(id: _Id.delta, :final settings):
          through(DeltaCode(settings.single + 1));
        case _Step(id: _Id.x86Apart, :final from) when from.length == 4:
          final join = JoinedX86Code(
            calls: whole(from[1]),
            jumps: whole(from[2]),
            which: whole(from[3]),
            size: source.size,
            to: to,
          );
          undo(from[0], join);
          join.close();
        case _Packed() || _Step(id: _Id.aes):
          final data = open(source);
          for (var left = data.length; left > 0;) {
            final piece = Uint8List(left < _chunk ? left : _chunk);
            final read = data.readInto(piece);
            if (read == 0) throw broken;
            to.add(Uint8List.sublistView(piece, 0, read));
            left -= read;
          }
        case _Step():
          throw broken;
      }
    }

    undo(block.last, out);
  }

  static const _chunk = 256 * 1024;

  static LzmaDecoder _decoder(int window, int size) {
    final limit = window < 4096 ? 4096 : window;
    if (limit > _mostMemory && size > _mostMemory) throw broken;
    return LzmaDecoder()
      ..dictionaryLimit = limit
      // What it keeps before it lets go of the oldest, and a piece more.
      ..dictionaryCap = limit + (limit >> 2) + 4 * 1024 * 1024;
  }

  static void _lzma(
    InputStream input,
    Uint8List settings,
    int size,
    OutputStream out,
  ) {
    final window = ByteData.sublistView(settings).getUint32(1, Endian.little);
    final (:context, :literal, :position) = _bits(settings[0]);
    _decoder(window, size)
      ..reset(
        literalContextBits: context,
        literalPositionBits: literal,
        positionBits: position,
      )
      ..decodeToOutput(input, size, out);
  }

  static ({int context, int literal, int position}) _bits(int packed) {
    if (packed >= 9 * 5 * 5) throw broken;
    return (
      context: packed % 9,
      literal: packed ~/ 9 % 5,
      position: packed ~/ 45,
    );
  }

  static void _lzma2(InputStream input, Uint8List settings, OutputStream out) {
    final packed = settings.single;
    if (packed > 40) throw broken;
    final window = packed == 40
        ? 0xffffffff
        : (2 | packed & 1) << packed ~/ 2 + 11;
    final decoder = _decoder(window, window);
    var (:context, :literal, :position) = (context: 0, literal: 0, position: 0);
    for (var first = true; ; first = false) {
      final control = input.isEOS ? throw broken : input.readByte();
      if (control == 0) return;
      int pair() => input.readByte() << 8 | input.readByte();
      if (control < 0x80) {
        if (control > 2 || first && control != 1) throw broken;
        if (control == 1) decoder.reset(resetDictionary: true);
        final size = pair() + 1;
        out.writeBytes(decoder.decodeUncompressed(input, size));
      } else {
        // What starts anew: nothing, the state, its settings or everything.
        final anew = control >> 5 & 3;
        if (first && anew != 3) throw broken;
        final size = ((control & 0x1f) << 16 | pair()) + 1;
        final length = pair() + 1;
        if (anew >= 2) {
          (:context, :literal, :position) = _bits(input.readByte());
          if (context + literal > 4) throw broken;
        }
        if (anew > 0) {
          decoder.reset(
            literalContextBits: context,
            literalPositionBits: literal,
            positionBits: position,
            resetDictionary: anew == 3,
          );
        }
        decoder.decodeToOutput(input.readBytes(length), size, out);
      }
      decoder.trimDictionary(decoder.dictionaryLimit);
    }
  }

  /// The key for a locked block, and what its first bytes are mixed with.
  ({Uint8List key, Uint8List start}) _unlock(Uint8List settings) {
    final first = settings[0];
    final rounds = first & 0x3f;
    // Every password takes a moment to try, but not an hour.
    if (rounds > 24) throw broken;
    var at = 1;
    var salts = 0, starts = 0;
    if (first & 0xc0 != 0) {
      final second = settings[at++];
      salts = (first >> 7 & 1) + (second >> 4);
      starts = (first >> 6 & 1) + (second & 15);
    }
    final salt = settings.sublist(at, at += salts);
    final start = Uint8List(16)..setAll(0, settings.sublist(at, at + starts));
    final key = _keys['$rounds $salt'] ??= _key(password!, salt, rounds);
    return (key: key, start: start);
  }

  static Uint8List _key(String password, Uint8List salt, int rounds) {
    final units = password.codeUnits;
    final one = Uint8List(salt.length + units.length * 2 + 8)..setAll(0, salt);
    for (final (i, unit) in units.indexed) {
      one[salt.length + i * 2] = unit & 0xff;
      one[salt.length + i * 2 + 1] = unit >> 8;
    }
    final many = rounds < 10 ? 1 << rounds : 1024;
    final bytes = Uint8List(one.length * many);
    for (var i = 0; i < many; i++) {
      bytes.setAll(i * one.length, one);
    }
    final counts = ByteData.sublistView(bytes);
    final digest = DigestSink();
    final sum = sha256.startChunkedConversion(digest);
    for (var count = 0; count < 1 << rounds;) {
      for (var i = 1; i <= many; i++) {
        counts.setUint64(i * one.length - 8, count++, Endian.little);
      }
      sum.add(bytes);
    }
    sum.close();
    return Uint8List.fromList(digest.value.bytes);
  }
}

/// One file or folder.
typedef _Item = ({
  List<String> parts,
  bool folder,

  /// Whether it has anything in it.
  bool full,
  DateTime? modified,
  bool runs,
});

/// Where bytes come from: the file, or a step that undoes how they were packed.
sealed class _Source {
  int get size;
}

/// A piece of the packed data.
class _Packed extends _Source {
  int offset = 0;

  @override
  int size = 0;
}

class _Step extends _Source {
  _Step(this.id, this.settings, this.size);

  final int id;
  final Uint8List settings;

  @override
  final int size;

  List<_Source> from = const [];
}

/// A part of the data that unpacks as one, with the size and checksum of each
/// file in it.
class _Block {
  _Block(this.last, this.packed, {required this.locked});

  /// The step that gives the files. It reads what other steps give, and they
  /// read [packed].
  final _Step last;
  final List<_Packed> packed;
  final bool locked;
  int? crc;
  List<(int, int?)> streams = const [];

  int get size => last.size;
}

abstract final class _Id {
  static const end = 0;
  static const header = 1;
  static const archive = 2;
  static const moreStreams = 3;
  static const streams = 4;
  static const files = 5;
  static const packs = 6;
  static const blocks = 7;
  static const parts = 8;
  static const sizes = 9;
  static const sums = 10;
  static const block = 11;
  static const blockSizes = 12;
  static const partCounts = 13;
  static const noData = 14;
  static const emptyFile = 15;
  static const anti = 16;
  static const names = 17;
  static const modified = 20;
  static const attributes = 21;
  static const packedHeader = 23;

  static const copy = 0;
  static const delta = 3;
  static const arm64 = 10;
  static const lzma2 = 0x21;
  static const lzma = 0x030101;
  static const x86 = 0x03030103;
  static const x86Apart = 0x0303011b;
  static const aes = 0x06f10701;
}

/// How a block was packed: its steps, which input reads which step, and which
/// ones read the file.
typedef _Way = ({
  List<({int id, Uint8List settings, int inputs})> steps,
  Map<int, int> links,
  List<int> packed,
});

/// Reads the header. What ends too early is a [RangeError].
class _Header {
  _Header(this._bytes) : _data = ByteData.sublistView(_bytes);

  final Uint8List _bytes;
  final ByteData _data;
  int _at = 0;

  int byte() => _bytes[_at++];

  Uint8List _take(int count) => Uint8List.sublistView(
    _bytes,
    _at,
    _at = RangeError.checkValidRange(_at, _at + count, _bytes.length),
  );

  int _u32() => _data.getUint32((_at += 4) - 4, Endian.little);

  /// A number, whose first byte says how many more there are.
  int number() {
    final first = byte();
    var value = 0;
    for (var i = 0, mask = 0x80; i < 8; i++, mask >>= 1) {
      if (first & mask == 0) return value | (first & mask - 1) << 8 * i;
      value |= byte() << 8 * i;
    }
    if (value < 0) throw broken;
    return value;
  }

  /// How many of something there are. Each takes room in the header.
  int _count() {
    final count = number();
    if (count > _bytes.length * 8) throw broken;
    return count;
  }

  List<bool> _flags(int count) {
    final bits = _take((count + 7) ~/ 8);
    return [
      for (var i = 0; i < count; i++) bits[i >> 3] & 0x80 >> (i & 7) != 0,
    ];
  }

  /// Flags that are left out when all are set.
  List<bool> _flagsOrAll(int count) =>
      byte() != 0 ? List.filled(count, true) : _flags(count);

  List<int?> _sums(int count) => [
    for (final known in _flagsOrAll(count)) known ? _u32() : null,
  ];

  void _expect(int id) {
    if (byte() != id) throw broken;
  }

  ({List<_Item> items, List<_Block> blocks}) contents() {
    var packed = const <_Block>[];
    var items = const <_Item>[];
    for (;;) {
      switch (byte()) {
        case _Id.end:
          return (items: items, blocks: packed);
        case _Id.archive:
          while (byte() != _Id.end) {
            _take(number());
          }
        case _Id.moreStreams:
          blocks();
        case _Id.streams:
          packed = blocks();
        case _Id.files:
          items = _files();
        default:
          throw broken;
      }
    }
  }

  List<_Block> blocks() {
    var offset = 0;
    var packs = const <int>[];
    var found = const <_Block>[];
    for (;;) {
      switch (byte()) {
        case _Id.end:
          final sizes = packs.iterator;
          for (final block in found) {
            for (final part in block.packed) {
              if (!sizes.moveNext()) throw broken;
              part
                ..offset = offset
                ..size = sizes.current;
              offset += part.size;
            }
          }
          return found;
        case _Id.packs:
          offset = number();
          final count = _count();
          for (var id = byte(); id != _Id.end; id = byte()) {
            if (id == _Id.sizes) {
              packs = [for (var i = 0; i < count; i++) number()];
            } else if (id == _Id.sums) {
              _sums(count);
            } else {
              throw broken;
            }
          }
        case _Id.blocks:
          found = _blocks();
          for (final block in found) {
            block.streams = [(block.size, block.crc)];
          }
        case _Id.parts:
          _parts(found);
        default:
          throw broken;
      }
    }
  }

  List<_Block> _blocks() {
    _expect(_Id.block);
    final count = _count();
    if (byte() != 0) throw broken;
    final ways = [for (var i = 0; i < count; i++) _way()];
    _expect(_Id.blockSizes);
    final blocks = [for (final way in ways) _blockOf(way)];
    for (var id = byte(); id != _Id.end; id = byte()) {
      if (id != _Id.sums) throw broken;
      for (final (i, sum) in _sums(count).indexed) {
        blocks[i].crc = sum;
      }
    }
    return blocks;
  }

  _Way _way() {
    final count = number();
    if (count < 1 || count > 32) throw broken;
    final steps = <({int id, Uint8List settings, int inputs})>[];
    var inputs = 0;
    for (var i = 0; i < count; i++) {
      final flags = byte();
      var id = 0;
      for (final part in _take(flags & 15)) {
        id = id << 8 | part;
      }
      var own = 1;
      if (flags & 0x10 != 0) {
        own = number();
        if (own < 1 || own > 32 || number() != 1) throw broken;
      }
      inputs += own;
      steps.add((
        id: id,
        settings: flags & 0x20 != 0 ? _take(number()) : Uint8List(0),
        inputs: own,
      ));
    }
    final links = {for (var i = 1; i < count; i++) number(): number()};
    final packs = inputs - count + 1;
    if (links.length != count - 1 || packs < 1) throw broken;
    return (
      steps: steps,
      links: links,
      packed: packs > 1
          ? [for (var i = 0; i < packs; i++) number()]
          : [
              for (var i = 0; i < inputs; i++)
                if (!links.containsKey(i)) i,
            ],
    );
  }

  /// Ties the steps of a block together, once their sizes are next.
  _Block _blockOf(_Way way) {
    final steps = [
      for (final step in way.steps) _Step(step.id, step.settings, number()),
    ];
    final packed = [for (final _ in way.packed) _Packed()];
    var input = 0;
    _Source next() {
      final at = input++;
      if (way.links[at] case final step?) return steps[step];
      final pack = way.packed.indexOf(at);
      return pack < 0 ? throw broken : packed[pack];
    }

    for (final (i, step) in steps.indexed) {
      step.from = [for (var n = 0; n < way.steps[i].inputs; n++) next()];
    }
    final last = [
      for (final (i, step) in steps.indexed)
        if (!way.links.containsValue(i)) step,
    ].single;
    // Each leads to the last one, and none to itself.
    final seen = <_Source>{};
    void visit(_Source source) {
      if (!seen.add(source)) throw broken;
      if (source is _Step) source.from.forEach(visit);
    }

    visit(last);
    if (seen.length != steps.length + packed.length) throw broken;
    return _Block(
      last,
      packed,
      locked: steps.any((step) => step.id == _Id.aes),
    );
  }

  void _parts(List<_Block> blocks) {
    var counts = List.filled(blocks.length, 1);
    var id = byte();
    if (id == _Id.partCounts) {
      counts = [for (final _ in blocks) _count()];
      id = byte();
    }
    final sizes = <List<int>>[];
    for (final (i, block) in blocks.indexed) {
      final own = <int>[];
      if (counts[i] > 0) {
        var left = block.size;
        for (var n = 1; n < counts[i]; n++) {
          final size = id == _Id.sizes ? number() : throw broken;
          own.add(size);
          left -= size;
        }
        if (left < 0) throw broken;
        own.add(left);
      }
      sizes.add(own);
    }
    if (id == _Id.sizes) id = byte();
    // Only those that the block's own checksum doesn't cover are here.
    bool covered(int i) => counts[i] == 1 && blocks[i].crc != null;
    Iterator<int?>? sums;
    for (; id != _Id.end; id = byte()) {
      if (id != _Id.sums) throw broken;
      var missing = 0;
      for (var i = 0; i < blocks.length; i++) {
        if (!covered(i)) missing += counts[i];
      }
      sums = _sums(missing).iterator;
    }
    for (final (i, block) in blocks.indexed) {
      block.streams = [
        for (final size in sizes[i])
          (
            size,
            covered(i)
                ? block.crc
                : sums != null && sums.moveNext()
                ? sums.current
                : null,
          ),
      ];
    }
  }

  List<_Item> _files() {
    final count = _count();
    var full = List.filled(count, true);
    var files = const <bool>[], anti = const <bool>[];
    var names = const <String>[];
    var times = const <int?>[], attributes = const <int?>[];
    List<int?> each(int Function() read) {
      final known = _flagsOrAll(count);
      if (byte() != 0) throw broken;
      return [for (final there in known) there ? read() : null];
    }

    for (;;) {
      final id = number();
      if (id == _Id.end) break;
      final next = number() + _at;
      final empty = full.where((full) => !full).length;
      switch (id) {
        case _Id.noData:
          full = [for (final without in _flags(count)) !without];
        case _Id.emptyFile:
          files = _flags(empty);
        case _Id.anti:
          anti = _flags(empty);
        case _Id.names:
          if (byte() != 0) throw broken;
          names = [for (var i = 0; i < count; i++) _name()];
        case _Id.modified:
          times = each(() => _data.getUint64((_at += 8) - 8, Endian.little));
        case _Id.attributes:
          attributes = each(_u32);
      }
      _at = next;
    }
    if (names.length != count) throw broken;
    final items = <_Item>[];
    var empty = 0;
    for (var i = 0; i < count; i++) {
      var folder = false, gone = false;
      if (!full[i]) {
        folder = files.elementAtOrNull(empty) != true;
        gone = anti.elementAtOrNull(empty) ?? false;
        empty++;
      }
      final about = attributes.elementAtOrNull(i) ?? 0;
      final time = times.elementAtOrNull(i);
      items.add((
        // One that stands for a file to delete says nothing here.
        parts: gone ? const [] : safeParts(names[i].split(RegExp(r'[/\\]'))),
        folder: folder,
        full: full[i],
        // Tenths of a microsecond since 1601.
        modified: time == null || time <= 0
            ? null
            : DateTime.fromMicrosecondsSinceEpoch(
                time ~/ 10 - 11644473600000000,
              ),
        // Packed on Unix, a file that its owner may run.
        runs: about & 0x8000 != 0 && about >> 16 & 0xf040 == 0x8040,
      ));
    }
    return items;
  }

  String _name() {
    final units = <int>[];
    for (;;) {
      final unit = _data.getUint16((_at += 2) - 2, Endian.little);
      if (unit == 0) return String.fromCharCodes(units);
      units.add(unit);
    }
  }
}

class _Memory implements ByteTaker {
  _Memory(int size) : bytes = Uint8List(size);

  final Uint8List bytes;
  int _at = 0;

  @override
  void add(Uint8List piece) {
    if (_at + piece.length > bytes.length) throw broken;
    bytes.setAll(_at, piece);
    _at += piece.length;
  }

  @override
  void close() {
    if (_at != bytes.length) throw broken;
  }
}

/// Cuts what a block unpacks to into its files.
class _Files implements ByteTaker {
  _Files(this._unpack, this._place, this._items);

  final _Unpack _unpack;
  final String Function(_Item item) _place;
  final List<({_Item item, int size, int? crc})> _items;
  int _index = 0, _written = 0, _crc = 0;
  RandomAccessFile? _out;
  String _target = '';

  @override
  void add(Uint8List piece) {
    var at = 0;
    while (at < piece.length) {
      if (_index >= _items.length) throw broken;
      final (:item, :size, crc: _) = _items[_index];
      final left = size - _written;
      final end = piece.length - at < left ? piece.length : at + left;
      if (item.parts.isNotEmpty && _out == null) {
        _target = _place(item);
        _out = File(_target).openSync(mode: FileMode.writeOnly);
      }
      _out?.writeFromSync(piece, at, end);
      _crc = getCrc32(Uint8List.sublistView(piece, at, end), _crc);
      _written += end - at;
      at = end;
      if (_written == size) _next();
    }
  }

  void _next() {
    final (:item, size: _, :crc) = _items[_index++];
    final out = _out;
    _out = null;
    out?.closeSync();
    if (crc != null && crc != _crc) throw broken;
    if (out != null) _unpack._finish(item, _target);
    _written = _crc = 0;
  }

  @override
  void close() {
    if (_index != _items.length) throw broken;
  }

  /// Lets go of a file that is only half there.
  void release() => _out?.closeSync();
}

/// The packed data of a block.
class _Part extends AbstractFileHandle {
  _Part(this._file, this._start, this.length, this._pace) {
    if (length < 0 || _start + length > _file.lengthSync()) throw broken;
  }

  final RandomAccessFile _file;
  final int _start;
  final Pace _pace;
  int _furthest = 0;

  @override
  final int length;

  @override
  int position = 0;

  @override
  bool get isOpen => true;

  @override
  Future<void> close() async {}

  @override
  void closeSync() {}

  @override
  int readInto(Uint8List buffer, [int? length]) {
    var count = length ?? buffer.length;
    if (count > this.length - position) count = this.length - position;
    if (count <= 0) return 0;
    _file.setPositionSync(_start + position);
    final read = _file.readIntoSync(buffer, 0, count);
    position += read;
    // Some of it is read twice, but done once.
    final more = position - _furthest;
    if (more > 0) _furthest = position;
    _pace.now(more > 0 ? more : 0);
    return read;
  }

  @override
  void writeFromSync(List<int> buffer, [int start = 0, int? end]) =>
      throw UnsupportedError('Only read');
}

/// The same behind a password.
class _LockedPart extends AbstractFileHandle {
  _LockedPart(this._part, this._aes, this._first, this.length) {
    if (length > _part.length) throw broken;
  }

  final AbstractFileHandle _part;
  final AesCbc _aes;
  final Uint8List _first;

  @override
  final int length;

  @override
  int position = 0;

  @override
  bool get isOpen => true;

  @override
  Future<void> close() async {}

  @override
  void closeSync() {}

  @override
  int readInto(Uint8List buffer, [int? length]) {
    var count = length ?? buffer.length;
    if (count > this.length - position) count = this.length - position;
    if (count <= 0) return 0;
    // Whole blocks, and the one before, which the first is mixed with.
    final from = position & ~15;
    final until = position + count + 15 & ~15;
    final before = from == 0 ? 0 : 16;
    final bytes = Uint8List(until - from + before);
    _part.position = from - before;
    if (_part.readInto(bytes) < bytes.length) throw broken;
    final start = from == 0 ? _first : Uint8List.sublistView(bytes, 0, 16);
    final data = Uint8List.sublistView(bytes, before);
    _aes.open(data, Uint8List.fromList(start));
    buffer.setRange(0, count, data, position - from);
    position += count;
    return count;
  }

  @override
  void writeFromSync(List<int> buffer, [int start = 0, int? end]) =>
      throw UnsupportedError('Only read');
}

/// Passes on what a decoder writes.
class _Sink extends OutputStream {
  _Sink(this._to, this._pace) : super(byteOrder: ByteOrder.littleEndian);

  final ByteTaker _to;
  final Pace _pace;

  @override
  int length = 0;

  @override
  void clear() {}

  @override
  void flush() {}

  @override
  Uint8List subset(int start, [int? end]) => throw UnsupportedError('Gone');

  @override
  void writeByte(int value) => writeBytes([value]);

  @override
  void writeBytes(List<int> bytes, {int? length}) {
    final piece = bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
    _write(length == null ? piece : Uint8List.sublistView(piece, 0, length));
  }

  @override
  void writeRange(Uint8List bytes, int start, int end) =>
      _write(Uint8List.sublistView(bytes, start, end));

  @override
  void writeStream(InputStream stream) => writeBytes(stream.toUint8List());

  void _write(Uint8List bytes) {
    length += bytes.length;
    _to.add(bytes);
    // A little can unpack to a lot.
    _pace.now(0);
  }
}
