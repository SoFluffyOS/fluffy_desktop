import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

import '../workspace/file_ref.dart';

import 'item_icon.dart';
import 'program_icon.dart';

/// An image's own picture in place of its icon, made small as it is read, or
/// the icon that a Windows program has in its file.
class Thumbnail extends StatefulWidget {
  const Thumbnail({super.key, required this.item, required this.size});

  final FileRef item;
  final double size;

  static const _limit = 16 * 1024 * 1024;

  static bool supports(FileRef item) =>
      item.source.can(FileCapability.read) &&
      (_isProgram(item) ||
          item.entry.kind == FileKind.image &&
              item.entry.extension != 'svg' &&
              item.entry.extension != 'heic' &&
              item.entry.extension != 'heif' &&
              (item.entry.size ?? _limit + 1) <= _limit);

  static bool _isProgram(FileRef item) =>
      !item.entry.folder && item.entry.extension == 'exe';

  @override
  State<Thumbnail> createState() => _ThumbnailState();
}

class _ThumbnailState extends State<Thumbnail> {
  ui.Image? _image;
  ThumbnailRequest? _request;
  String? _key;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  @override
  void didUpdateWidget(Thumbnail old) {
    super.didUpdateWidget(old);
    _load();
  }

  void _load() {
    final item = widget.item;
    final side = (widget.size * MediaQuery.devicePixelRatioOf(context)).round();
    final key =
        '${item.source.id.value}|${item.id.value}'
        '|${item.entry.modified?.millisecondsSinceEpoch}|$side';
    if (key == _key) return;
    _key = key;
    _request?.cancel();
    _image?.dispose();
    _image = Thumbnails.instance.cached(key);
    _request = _image != null
        ? null
        : Thumbnails.instance.request(
            key,
            load: (wanted) => Thumbnail._isProgram(item)
                ? programIcon(
                    (start, length) =>
                        item.source.readPart(item.id, start, length),
                    side,
                  )
                : smallPicture(
                    item.source.openRead(item.id),
                    side,
                    limit: Thumbnail._limit,
                    wanted: wanted,
                  ),
            onImage: (image) => setState(() => _image = image),
          );
  }

  @override
  void dispose() {
    _request?.cancel();
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = _image;
    if (image == null) {
      return ItemIcon(entry: widget.item.entry, size: widget.size);
    }
    if (Thumbnail._isProgram(widget.item)) {
      // An icon has a shape of its own, and old ones are tiny: larger than
      // this they are a blur.
      final most = image.width * 3 / MediaQuery.devicePixelRatioOf(context);
      return SizedBox.square(
        dimension: widget.size,
        child: Center(
          child: RawImage(
            image: image,
            width: math.min(widget.size, most),
            height: math.min(widget.size, most),
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
          ),
        ),
      );
    }
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(6),
      child: RawImage(
        image: image,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
      ),
    );
  }
}

/// Makes a picture, or null where there is none. May stop once it isn't
/// wanted any more.
typedef LoadPicture = Future<ui.Image?> Function(bool Function() wanted);

/// One tile's wish for a picture.
class ThumbnailRequest {
  ThumbnailRequest._(this._key, this._load, this._onImage);

  final String _key;
  final LoadPicture _load;
  final void Function(ui.Image image) _onImage;
  bool _cancelled = false;

  /// Nobody waits for it any more, as when its tile was scrolled past.
  void cancel() => _cancelled = true;
}

/// Reads images a few at a time and keeps the small pictures made of them,
/// never the files: a folder of photos is larger than what an app may use.
class Thumbnails {
  Thumbnails({this.atOnce = 3, this.budget = 24 * 1024 * 1024});

  static final instance = Thumbnails();

  /// How many files are read at the same time.
  final int atOnce;

  /// How many bytes of pictures are kept.
  final int budget;

  final _waiting = Queue<ThumbnailRequest>();
  final _kept = <String, ui.Image>{};
  int _reading = 0;

  /// The bytes of the pictures kept now.
  int get bytes => _bytes;
  int _bytes = 0;

  static int _sizeOf(ui.Image image) => image.width * image.height * 4;

  /// The picture kept under [key], which the caller disposes.
  ui.Image? cached(String key) {
    final image = _kept.remove(key);
    if (image == null) return null;
    _kept[key] = image; // used last
    return image.clone();
  }

  /// Gives [onImage] what [load] makes, which it disposes, or nothing when
  /// that fails.
  ThumbnailRequest request(
    String key, {
    required LoadPicture load,
    required void Function(ui.Image image) onImage,
  }) {
    final request = ThumbnailRequest._(key, load, onImage);
    _waiting.add(request);
    _next();
    return request;
  }

  void _next() {
    while (_reading < atOnce && _waiting.isNotEmpty) {
      final request = _waiting.removeFirst();
      if (request._cancelled) continue;
      _reading++;
      unawaited(
        _serve(request).whenComplete(() {
          _reading--;
          _next();
        }),
      );
    }
  }

  Future<void> _serve(ThumbnailRequest request) async {
    try {
      // The same file may be in two windows.
      var image = cached(request._key);
      if (image == null) {
        image = await request._load(() => !request._cancelled);
        if (image == null) return;
        _keep(request._key, image.clone());
      }
      if (request._cancelled) return image.dispose();
      request._onImage(image);
    } on Object {
      // No picture in it, or no reading it: its icon stays.
    }
  }

  void _keep(String key, ui.Image image) {
    if (_kept.remove(key) case final old?) {
      _bytes -= _sizeOf(old);
      old.dispose();
    }
    _kept[key] = image;
    _bytes += _sizeOf(image);
    while (_bytes > budget && _kept.length > 1) {
      final oldest = _kept.remove(_kept.keys.first)!;
      _bytes -= _sizeOf(oldest);
      oldest.dispose();
    }
  }
}

/// The picture in [file], with [side] pixels across its shorter side.
Future<ui.Image?> smallPicture(
  Stream<List<int>> file,
  int side, {
  required int limit,
  required bool Function() wanted,
}) async {
  final builder = BytesBuilder(copy: false);
  await for (final chunk in file) {
    builder.add(chunk);
    if (!wanted() || builder.length > limit) return null;
  }
  final buffer = await ui.ImmutableBuffer.fromUint8List(builder.takeBytes());
  // This disposes the buffer.
  final codec = await ui.instantiateImageCodecWithSize(
    buffer,
    getTargetSize: (width, height) {
      if (math.min(width, height) <= side) return const ui.TargetImageSize();
      return width < height
          ? ui.TargetImageSize(width: side)
          : ui.TargetImageSize(height: side);
    },
  );
  try {
    return (await codec.getNextFrame()).image;
  } finally {
    codec.dispose();
  }
}
