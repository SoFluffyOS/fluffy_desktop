import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/fluffy_files.dart';
import 'package:fluffy_files/src/common/item_icon.dart';
import 'package:fluffy_files/src/common/thumbnail.dart';
import 'package:fluffy_files/src/preview/preview_pane.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'memory_source.dart';
import 'windows_program.dart';

/// A picture of this size, as a PNG file.
Future<Uint8List> _png(int width, int height) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawPaint(Paint()..color = const Color(0xff2266aa));
  final image = await recorder.endRecording().toImage(width, height);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}

/// Gives every video and APK the same picture, and songs none.
class _Pictures implements FilePictures {
  _Pictures(this.sample);

  final Uint8List sample;
  final asked = <String>[];

  @override
  bool has(FileEntry entry) =>
      const {'mp4', 'apk', 'mp3'}.contains(entry.extension);

  @override
  Future<Uint8List?> picture(ResourceId id, int side) async {
    asked.add(id.value);
    return id.value.endsWith('mp3') ? null : sample;
  }
}

void main() {
  test('only small pictures are kept, and not too many', () async {
    final photo = await _png(800, 400);
    final thumbnails = Thumbnails(budget: 3 * 100 * 50 * 4);
    for (var i = 0; i < 6; i++) {
      final got = Completer<ui.Image>();
      thumbnails.request(
        'photo $i',
        load: (wanted) => smallPicture(
          Stream.value(photo),
          50,
          limit: 1 << 20,
          wanted: wanted,
        ),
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
          load: (wanted) => smallPicture(
            (files[i] = StreamController()).stream,
            20,
            limit: 1 << 20,
            wanted: wanted,
          ),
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

  testWidgets('photos show their picture, programs their icon', (t) async {
    final photo = await t.runAsync(() => _png(400, 300));
    final source = MemorySource(
      'Phone',
      tree: {
        'Shore.png': photo!,
        'Broken.png': Uint8List.fromList([1, 2, 3]),
        'Setup.exe': windowsProgram({32: iconBitmap(32)}),
        'tool.exe': windowsProgram({}),
        'Beach.mp4': 'video',
        'App.apk': 'app',
        'Song.mp3': 'song',
      },
    );
    final entries = await t.runAsync(() => source.list(source.root));
    FileRef named(String name) =>
        FileRef(source, entries!.firstWhere((e) => e.name == name));
    final pictures = source.pictures = _Pictures(photo);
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
      // Pictures are made outside the test's clock, in a few steps.
      for (var i = 0; i < 10; i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await t.pump();
      }
    }

    await show('Shore.png');
    expect(find.byType(ItemIcon), findsNothing);
    final image = t.widget<RawImage>(find.byType(RawImage)).image!;
    expect(image.height, 40 * t.view.devicePixelRatio);
    expect(t.getSize(find.byType(Thumbnail)), const Size.square(40));

    // A program's own icon, not larger than it looks well: this one has two
    // pixels.
    await show('Setup.exe');
    expect(find.byType(ItemIcon), findsNothing);
    expect(t.getSize(find.byType(Thumbnail)), const Size.square(40));
    expect(
      t.getSize(find.byType(RawImage)).width,
      2 * 3 / t.view.devicePixelRatio,
    );
    await show('tool.exe');
    expect(find.byType(ItemIcon), findsOneWidget);

    // What the source makes pictures of. A video can be told from a photo.
    await show('Beach.mp4');
    expect(find.byType(RawImage), findsOneWidget);
    expect(find.byIcon(LucideIcons.play), findsOneWidget);
    await show('App.apk');
    expect(find.byType(RawImage), findsOneWidget);
    expect(
      t.widget<ClipRSuperellipse>(find.byType(ClipRSuperellipse)).borderRadius,
      BorderRadius.circular(10),
    );

    // A song without a cover isn't asked again.
    for (var i = 0; i < 2; i++) {
      await show('Song.mp3');
      expect(find.byType(ItemIcon), findsOneWidget);
      await show('Shore.png');
    }
    expect(pictures.asked, ['/Beach.mp4', '/App.apk', '/Song.mp3']);

    // The preview has it too, larger.
    await t.pumpWidget(
      WidgetsApp(
        color: const Color(0xff000000),
        localizationsDelegates: filesLocalizationsDelegates,
        builder: (context, _) => FluffyTheme(
          data: const DesktopStyle().theme,
          child: PreviewPane(
            item: named('Beach.mp4'),
            onClose: () {},
            onOpen: (_) async {},
          ),
        ),
      ),
    );
    await t.pump();
    expect(t.widget<Image>(find.byType(Image)).image, MemoryImage(photo));
    expect(pictures.asked.last, '/Beach.mp4');

    await show('Broken.png');
    expect(find.byType(RawImage), findsNothing);
    expect(find.byType(ItemIcon), findsOneWidget);
  });
}
