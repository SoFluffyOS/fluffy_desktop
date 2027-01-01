import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fluffy_files/fluffy_files.dart';
import 'package:fluffy_files/src/common/program_icon.dart';
import 'package:flutter_test/flutter_test.dart';

import 'memory_source.dart';
import 'support.dart';
import 'windows_program.dart';

Future<List<int>> _pixels(ui.Image image) async =>
    (await image.toByteData())!.buffer.asUint8List();

void main() {
  late List<(int, int)> read;
  ReadPart reader(Uint8List file) {
    read = [];
    return (start, length) async {
      read.add((start, length));
      final from = start.clamp(0, file.length);
      return Uint8List.sublistView(
        file,
        from,
        (from + length).clamp(from, file.length),
      );
    };
  }

  const red = [255, 0, 0, 255], clear = [0, 0, 0, 0];

  test('a part of a file, from a source that only reads it whole', () async {
    final source = MemorySource('Phone', tree: {'a.txt': 'Hello'});
    Future<String> part(int start, int length) async => String.fromCharCodes(
      await source.readPart(const ResourceId('/a.txt'), start, length),
    );
    expect(await part(1, 3), 'ell');
    expect(await part(3, 100), 'lo');
    expect(await part(50, 3), isEmpty);
  });

  test('the size that fits is taken, and little else is read', () async {
    final file = windowsProgram({
      16: iconBitmap(8),
      32: iconBitmap(32),
      256: onePixelPng,
    });
    final small = await programIcon(reader(file), 20);
    expect(await _pixels(small!), [...red, ...clear, ...red, ...red]);
    expect(read.fold(0, (sum, part) => sum + part.$2), lessThan(10000));
    final large = await programIcon(reader(file), 168);
    expect((large!.width, large.height), (1, 1));
  });

  test('bitmaps of every kind, in 32-bit programs too', () async {
    for (final depth in [8, 24, 32]) {
      final file = windowsProgram({48: iconBitmap(depth)}, wide: false);
      final icon = await programIcon(reader(file), 56);
      expect(await _pixels(icon!), [
        ...red,
        ...clear,
        ...red,
        ...red,
      ], reason: '$depth');
    }
  });

  test('a file without an icon has none, however broken', () async {
    final whole = windowsProgram({48: iconBitmap(32)});
    expect(await programIcon(reader(Uint8List(0)), 56), isNull);
    expect(await programIcon(reader(windowsProgram({})), 56), isNull);
    expect(
      await programIcon(reader(Uint8List.sublistView(whole, 0, 0x200030)), 56),
      isNull,
    );
    for (var at = 0x200000; at < whole.length; at++) {
      final broken = Uint8List.fromList(whole)..[at] = 0xff;
      await programIcon(reader(broken), 56).then((_) {}, onError: (_) {});
    }
  });
}
