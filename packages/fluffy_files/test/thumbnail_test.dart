import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/src/common/item_icon.dart';
import 'package:fluffy_files/src/common/thumbnail.dart';
import 'package:fluffy_files/src/workspace/file_ref.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'memory_source.dart';

/// A picture of this size, as a PNG file.
Future<Uint8List> _png(int width, int height) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawPaint(Paint()..color = const Color(0xff2266aa));
  final image = await recorder.endRecording().toImage(width, height);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}

void main() {
  test('only small pictures are kept, and not too many', () async {
    final photo = await _png(800, 400);
    final thumbnails = Thumbnails(budget: 3 * 100 * 50 * 4);
    for (var i = 0; i < 6; i++) {
      final got = Completer<ui.Image>();
      thumbnails.request(
        'photo $i',
        side: 50,
        read: () => Stream.value(photo),
        limit: 1 << 20,
        onImage: got.complete,
      );
      final image = await got.future;
      // Its shorter side fills the tile.
      expect((image.width, image.height), (100, 50));
      image.dispose();
    }
    expect(thumbnails.bytes, 3 * 100 * 50 * 4);
    expect(thumbnails.cached('photo 2'), isNull);
    expect(thumbnails.cached('photo 5')?..dispose(), isNotNull);
  });

  test('a few files are read at a time, and none scrolled past', () async {
    final photo = await _png(80, 80);
    final thumbnails = Thumbnails(atOnce: 2);
    final files = <int, StreamController<List<int>>>{};
    final done = <int>[];
    final requests = [
      for (var i = 0; i < 5; i++)
        thumbnails.request(
          'file $i',
          side: 20,
          read: () => (files[i] = StreamController()).stream,
          limit: 1 << 20,
          onImage: (image) {
            image.dispose();
            done.add(i);
          },
        ),
    ];
    expect(files.keys, [0, 1]);
    requests[1].cancel();
    requests[2].cancel();
    for (final i in [0, 1]) {
      files[i]!.add(photo);
      unawaited(files[i]!.close());
    }
    while (files.length < 4) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(files.keys, [0, 1, 3, 4]);
    for (final i in [3, 4]) {
      files[i]!.add(photo);
      unawaited(files[i]!.close());
    }
    while (done.length < 3) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(done, unorderedEquals([0, 3, 4]));
  });

  testWidgets('a photo shows its picture, and a broken one its icon', (
    t,
  ) async {
    final photo = await t.runAsync(() => _png(400, 300));
    final source = MemorySource(
      'Phone',
      tree: {
        'Shore.png': photo!,
        'Broken.png': Uint8List.fromList([1, 2, 3]),
      },
    );
    final entries = await t.runAsync(() => source.list(source.root));
    FileRef named(String name) =>
        FileRef(source, entries!.firstWhere((e) => e.name == name));
    Future<void> show(String name) async {
      await t.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: FluffyTheme(
            data: const DesktopStyle().theme,
            child: Center(child: Thumbnail(item: named(name), size: 40)),
          ),
        ),
      );
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await t.pump();
    }

    await show('Shore.png');
    expect(find.byType(ItemIcon), findsNothing);
    final image = t.widget<RawImage>(find.byType(RawImage)).image!;
    expect(image.height, 40 * t.view.devicePixelRatio);
    expect(t.getSize(find.byType(Thumbnail)), const Size.square(40));

    await show('Broken.png');
    expect(find.byType(RawImage), findsNothing);
    expect(find.byType(ItemIcon), findsOneWidget);
  });
}
