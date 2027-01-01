import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

/// Reads a part of a file. Shorter at its end.
typedef ReadPart = Future<Uint8List> Function(int start, int length);

/// The icon a Windows program has in its file, for a place [side] pixels
/// wide, or null when it has none. Reads that and little else: an installer
/// can be hundreds of megabytes.
Future<ui.Image?> programIcon(ReadPart read, int side) async {
  final resources = await _Resources.open(read);
  if (resources == null) return null;
  // A program shows the first of its icons. Each comes in several sizes.
  final group = await resources.first(_groupIcon);
  if (group == null || group.lengthInBytes < 6) return null;
  final count = group.getUint16(4, Endian.little);
  ({int width, int depth, int id})? best;
  for (var i = 0; i < count && 6 + (i + 1) * 14 <= group.lengthInBytes; i++) {
    final at = 6 + i * 14;
    final width = group.getUint8(at);
    final found = (
      width: width == 0 ? 256 : width,
      depth: group.getUint16(at + 6, Endian.little),
      id: group.getUint16(at + 12, Endian.little),
    );
    if (best == null || _better(found, best, side)) best = found;
  }
  if (best == null) return null;
  final data = await resources.numbered(_icon, best.id);
  if (data == null || data.lengthInBytes < 40) return null;
  return data.getUint32(0) == 0x89504e47 ? _fromPng(data) : _fromBitmap(data);
}

const _icon = 3, _groupIcon = 14;

/// The smallest that fills the place, or the largest there is.
bool _better(
  ({int width, int depth, int id}) a,
  ({int width, int depth, int id}) b,
  int side,
) {
  if (a.width == b.width) return a.depth > b.depth;
  if (a.width >= side && b.width >= side) return a.width < b.width;
  return a.width > b.width;
}

Future<ui.Image> _fromPng(ByteData data) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(
    Uint8List.sublistView(data),
  );
  final codec = await ui.instantiateImageCodecFromBuffer(buffer);
  try {
    return (await codec.getNextFrame()).image;
  } finally {
    codec.dispose();
  }
}

/// An icon as a bitmap: its colors, then a mask of what is see-through,
/// both from the bottom row up.
Future<ui.Image?> _fromBitmap(ByteData data) async {
  final header = data.getUint32(0, Endian.little);
  final width = data.getInt32(4, Endian.little);
  final height = data.getInt32(8, Endian.little) ~/ 2;
  final depth = data.getUint16(14, Endian.little);
  final packed = data.getUint32(16, Endian.little) != 0;
  if (header < 40 || packed) return null;
  if (width <= 0 || height <= 0 || width > 1024 || height > 1024) return null;
  if (!const {1, 4, 8, 24, 32}.contains(depth)) return null;
  final named = data.getUint32(32, Endian.little);
  final colors = depth > 8
      ? 0
      : named == 0
      ? 1 << depth
      : named.clamp(1, 1 << depth);
  final pixels = header + colors * 4;
  int row(int bits) => (width * bits + 31) ~/ 32 * 4;
  final mask = pixels + row(depth) * height;
  if (mask > data.lengthInBytes) return null;
  final masked = mask + row(1) * height <= data.lengthInBytes;

  final out = Uint8List(width * height * 4);
  var clear = true; // whether no pixel says how solid it is
  for (var y = 0; y < height; y++) {
    final line = pixels + (height - 1 - y) * row(depth);
    for (var x = 0; x < width; x++) {
      final int at;
      if (depth > 8) {
        at = line + x * depth ~/ 8;
      } else {
        final byte = data.getUint8(line + x * depth ~/ 8);
        final shift = 8 - depth - x * depth % 8;
        final color = byte >> shift & (1 << depth) - 1;
        if (color >= colors) continue;
        at = header + color * 4;
      }
      final to = (y * width + x) * 4;
      final alpha = depth == 32 ? data.getUint8(at + 3) : 0;
      if (alpha != 0) clear = false;
      out[to] = data.getUint8(at);
      out[to + 1] = data.getUint8(at + 1);
      out[to + 2] = data.getUint8(at + 2);
      out[to + 3] = alpha;
    }
  }
  for (var y = 0; y < height; y++) {
    final line = mask + (height - 1 - y) * row(1);
    for (var x = 0; x < width; x++) {
      final to = (y * width + x) * 4;
      if (clear) {
        final hidden =
            masked && data.getUint8(line + x ~/ 8) >> 7 - x % 8 & 1 == 1;
        out[to + 3] = hidden ? 0 : 255;
      }
      // Flutter takes the colors already dimmed by the alpha.
      final alpha = out[to + 3];
      for (var i = 0; i < 3; i++) {
        out[to + i] = out[to + i] * alpha ~/ 255;
      }
    }
  }
  final done = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    out,
    width,
    height,
    ui.PixelFormat.bgra8888,
    done.complete,
  );
  return done.future;
}

/// What a Windows program carries beside its code: icons, texts, pictures.
class _Resources {
  _Resources._(this._read, this._start, this._address, this._size);

  final ReadPart _read;

  /// Where they start in the file and in the program's memory, and how long
  /// the part of the file is that has them.
  final int _start, _address, _size;

  static const _most = 4 * 1024 * 1024;

  static Future<_Resources?> open(ReadPart read) async {
    final head = ByteData.sublistView(await read(0, 4096));
    if (head.lengthInBytes < 64 || head.getUint16(0) != 0x4d5a) return null;
    final at = head.getUint32(60, Endian.little);
    final pe = at + 2048 <= head.lengthInBytes
        ? ByteData.sublistView(head, at)
        : ByteData.sublistView(await read(at, 4096));
    if (pe.lengthInBytes < 24 || pe.getUint32(0) != 0x50450000) return null;
    final sections = pe.getUint16(6, Endian.little);
    final table = 24 + pe.getUint16(20, Endian.little);
    if (pe.lengthInBytes < table + 40) return null;
    final wide = pe.getUint16(24, Endian.little) == 0x20b;
    final address = pe.getUint32(wide ? 152 : 136, Endian.little);
    if (address == 0) return null;
    for (var i = 0; i < sections; i++) {
      final section = table + i * 40;
      if (section + 40 > pe.lengthInBytes) return null;
      final from = pe.getUint32(section + 12, Endian.little);
      final size = pe.getUint32(section + 16, Endian.little);
      if (address < from || address >= from + size) continue;
      final skip = address - from;
      final start = pe.getUint32(section + 20, Endian.little) + skip;
      return _Resources._(read, start, address, size - skip);
    }
    return null;
  }

  Future<ByteData?> _part(int offset, int length) async {
    if (offset < 0 || length <= 0 || length > _most) return null;
    if (offset + length > _size) return null;
    final bytes = await _read(_start + offset, length);
    return bytes.length < length ? null : ByteData.sublistView(bytes);
  }

  /// What a folder of them has: each one's id, or null where it has a name,
  /// and where it leads.
  Future<List<({int? id, int to, bool folder})>> _list(int offset) async {
    final head = await _part(offset, 16);
    if (head == null) return const [];
    final count =
        head.getUint16(12, Endian.little) + head.getUint16(14, Endian.little);
    if (count == 0 || count > 8192) return const [];
    final entries = await _part(offset + 16, count * 8);
    if (entries == null) return const [];
    return [
      for (var i = 0; i < count; i++)
        (
          id: switch (entries.getUint32(i * 8, Endian.little)) {
            final id when id < 0x80000000 => id,
            _ => null,
          },
          to: entries.getUint32(i * 8 + 4, Endian.little) & 0x7fffffff,
          folder: entries.getUint8(i * 8 + 7) & 0x80 != 0,
        ),
    ];
  }

  Future<ByteData?> first(int type) => _find(type, null);

  Future<ByteData?> numbered(int type, int id) => _find(type, id);

  /// Kinds hold items, and those one of each language: the first will do.
  Future<ByteData?> _find(int type, int? id) async {
    for (final kind in await _list(0)) {
      if (kind.id != type || !kind.folder) continue;
      for (final item in await _list(kind.to)) {
        if (id != null && item.id != id) continue;
        var at = item;
        if (at.folder) {
          final languages = await _list(at.to);
          if (languages.isEmpty) return null;
          at = languages.first;
        }
        if (at.folder) return null;
        final entry = await _part(at.to, 16);
        if (entry == null) return null;
        return _part(
          entry.getUint32(0, Endian.little) - _address,
          entry.getUint32(4, Endian.little),
        );
      }
    }
    return null;
  }
}
