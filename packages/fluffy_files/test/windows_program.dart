import 'dart:typed_data';

/// A Windows program with [icons], by their width, and nothing else.
Uint8List windowsProgram(Map<int, Uint8List> icons, {bool wide = true}) {
  const headers = 0x1400, address = 0x5000, start = 0x200000;
  final resources = BytesBuilder();
  final widths = icons.keys.toList();
  // Folders first: the kinds, the items of each, and their one language.
  final count = widths.length;
  final icon = 32, group = icon + 16 + 8 * count;
  final languages = group + 24;
  final entries = languages + 24 * (count + 1);
  final data = entries + 16 * (count + 1);

  void u16(int value) => resources.add([value & 255, value >> 8]);
  void u32(int value) {
    u16(value & 0xffff);
    u16(value >> 16 & 0xffff);
  }

  void folder(List<(int, int)> items) {
    for (var i = 0; i < 6; i++) {
      u16(0);
    }
    u16(0);
    u16(items.length);
    for (final (id, to) in items) {
      u32(id);
      u32(to);
    }
  }

  const deeper = 0x80000000;
  folder([(3, deeper + icon), (14, deeper + group)]);
  folder([
    for (var i = 0; i < count; i++) (i + 1, deeper + languages + 24 * i),
  ]);
  folder([(7, deeper + languages + 24 * count)]);
  for (var i = 0; i <= count; i++) {
    folder([(1033, entries + 16 * i)]);
  }
  final list = BytesBuilder()..add([0, 0, 1, 0, count, 0]);
  for (final (i, width) in widths.indexed) {
    final size = icons[width]!.length;
    list
      ..add([width & 255, width & 255, 0, 0, 1, 0, 32, 0])
      ..add([size & 255, size >> 8 & 255, size >> 16, 0, i + 1, 0]);
  }
  final parts = [...icons.values, list.takeBytes()];
  var at = data;
  for (final part in parts) {
    u32(address + at);
    u32(part.length);
    u32(0);
    u32(0);
    at += part.length;
  }
  parts.forEach(resources.add);

  final file = Uint8List(start + resources.length);
  final view = ByteData.sublistView(file);
  file.setAll(0, [0x4d, 0x5a]);
  view.setUint32(60, headers, Endian.little);
  file.setAll(headers, [0x50, 0x45]);
  final optional = wide ? 240 : 224;
  view
    ..setUint16(headers + 6, 1, Endian.little)
    ..setUint16(headers + 20, optional, Endian.little)
    ..setUint16(headers + 24, wide ? 0x20b : 0x10b, Endian.little)
    ..setUint32(headers + (wide ? 152 : 136), address, Endian.little);
  final section = headers + 24 + optional;
  view
    ..setUint32(section + 12, address, Endian.little)
    ..setUint32(section + 16, resources.length, Endian.little)
    ..setUint32(section + 20, start, Endian.little);
  file.setAll(start, resources.takeBytes());
  return file;
}

/// Two pixels across and down in red, with the top right one see-through.
Uint8List iconBitmap(int depth) {
  final data = ByteData(40);
  data
    ..setUint32(0, 40, Endian.little)
    ..setInt32(4, 2, Endian.little)
    ..setInt32(8, 4, Endian.little)
    ..setUint16(12, 1, Endian.little)
    ..setUint16(14, depth, Endian.little)
    ..setUint32(32, depth == 8 ? 2 : 0, Endian.little);
  return Uint8List.fromList([
    ...data.buffer.asUint8List(),
    ...switch (depth) {
      8 => [
        ...[0, 255, 0, 0, 0, 0, 255, 0],
        ...[1, 1, 0, 0, 1, 1, 0, 0],
      ],
      24 => [
        ...[0, 0, 255, 0, 0, 255, 0, 0],
        ...[0, 0, 255, 0, 0, 255, 0, 0],
      ],
      _ => [
        ...[0, 0, 255, 255, 0, 0, 255, 255],
        ...[0, 0, 255, 255, 0, 0, 0, 0],
      ],
    },
    // The mask, from the bottom row up.
    ...[0, 0, 0, 0],
    ...[0x40, 0, 0, 0],
  ]);
}
