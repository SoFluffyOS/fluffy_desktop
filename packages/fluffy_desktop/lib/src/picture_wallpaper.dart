import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// Keeps the picture a desktop shows as its wallpaper. The desktop copies a
/// chosen picture here, so the wallpaper stays when the file moves or its
/// folder goes away. A host keeps one picture at a time.
abstract interface class WallpaperStore {
  /// The stored picture, or null when there is none.
  Future<Uint8List?> read();

  /// Replaces the stored picture.
  Future<void> write(Uint8List bytes);

  /// Removes the stored picture.
  Future<void> delete();
}

/// A [WallpaperStore] that forgets its picture when the app ends: for tests,
/// and for hosts without storage of their own.
class MemoryWallpaperStore implements WallpaperStore {
  MemoryWallpaperStore([this._bytes]);

  Uint8List? _bytes;

  @override
  Future<Uint8List?> read() async => _bytes;

  @override
  Future<void> write(Uint8List bytes) async => _bytes = bytes;

  @override
  Future<void> delete() async => _bytes = null;
}

/// How a desktop takes pictures as its wallpaper, for the apps below it:
/// Files offers Set as wallpaper, and Settings shows the picture and asks the
/// host for another.
class WallpaperScope extends InheritedWidget {
  const WallpaperScope({
    super.key,
    required this.store,
    required this.picture,
    required this.use,
    this.choose,
    this.remove,
    required super.child,
  });

  final WallpaperStore store;

  /// The id of the stored picture, which changes with every new one.
  final String? picture;

  /// Takes [bytes] as the wallpaper. False when they are no picture the
  /// desktop can show.
  final Future<bool> Function(Uint8List bytes) use;

  /// Asks the host for a picture and takes it. Null when the host has no
  /// picker. Its future gives null when the person chose none, and false
  /// when the picture can't be shown.
  final Future<bool?> Function()? choose;

  /// Deletes the stored picture and shows the built-in wallpaper again.
  final Future<void> Function()? remove;

  static WallpaperScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<WallpaperScope>();

  @override
  bool updateShouldNotify(WallpaperScope oldWidget) =>
      picture != oldWidget.picture ||
      store != oldWidget.store ||
      (choose == null) != (oldWidget.choose == null) ||
      (remove == null) != (oldWidget.remove == null);
}

/// The largest picture a desktop takes as its wallpaper.
const maxWallpaperBytes = 64 * 1024 * 1024;

/// The pixel size of the picture in [bytes], or null when it is no picture
/// Flutter can show. Reads only the header.
Future<Size?> pictureSize(Uint8List bytes) async {
  if (bytes.isEmpty || bytes.length > maxWallpaperBytes) return null;
  ui.ImmutableBuffer? buffer;
  ui.ImageDescriptor? descriptor;
  try {
    buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    descriptor = await ui.ImageDescriptor.encoded(buffer);
    final size = Size(
      descriptor.width.toDouble(),
      descriptor.height.toDouble(),
    );
    return size.isEmpty ? null : size;
  } on Object {
    return null;
  } finally {
    descriptor?.dispose();
    buffer?.dispose();
  }
}

/// The stored picture across the whole desktop. Shows [fallback] while the
/// picture loads, and when it can't be shown.
class PictureWallpaper extends StatefulWidget {
  const PictureWallpaper({
    super.key,
    required this.store,
    required this.picture,
    required this.fallback,
    this.fit = BoxFit.cover,
    this.backdrop,
  });

  final WallpaperStore store;

  /// The stored picture's id: a new one loads the picture again.
  final String picture;

  final BoxFit fit;

  final Widget fallback;

  /// Behind a picture that doesn't fill the screen.
  final Widget? backdrop;

  @override
  State<PictureWallpaper> createState() => _PictureWallpaperState();
}

class _PictureWallpaperState extends State<PictureWallpaper> {
  ({Uint8List bytes, Size size})? _picture;
  bool _failed = false;
  int _generation = 0;

  /// The longest screen side the picture was decoded for, in pixels. It
  /// grows with the screen, so turning a phone or resizing a window doesn't
  /// decode the picture again.
  double _side = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(PictureWallpaper old) {
    super.didUpdateWidget(old);
    if (old.picture != widget.picture || old.store != widget.store) {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final generation = ++_generation;
    try {
      final bytes = await widget.store.read();
      final size = bytes == null ? null : await pictureSize(bytes);
      if (!mounted || generation != _generation) return;
      setState(() {
        _picture = bytes == null || size == null
            ? null
            : (bytes: bytes, size: size);
        _failed = _picture == null;
      });
    } on Object {
      if (mounted && generation == _generation) {
        setState(() => _failed = true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final picture = _picture;
    if (picture == null || _failed) return widget.fallback;
    return LayoutBuilder(
      builder: (context, box) {
        final ratio = MediaQuery.devicePixelRatioOf(context);
        final side = math.max(box.maxWidth, box.maxHeight) * ratio;
        if (side.isFinite && side > _side) {
          // Steps of 256 pixels, so a window resized by hand decodes
          // a few times rather than at every frame.
          _side = (side / 256).ceil() * 256;
        }
        final size = picture.size;
        // Covers a square of the longest side, so it covers the screen
        // either way up, and never larger than the picture itself.
        final scale = _side == 0
            ? 1.0
            : math.min(1.0, math.max(_side / size.width, _side / size.height));
        final image = Image(
          image: ResizeImage(
            MemoryImage(picture.bytes),
            width: (size.width * scale).round(),
            height: (size.height * scale).round(),
          ),
          fit: widget.fit,
          width: double.infinity,
          height: double.infinity,
          gaplessPlayback: true,
          excludeFromSemantics: true,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, _, _) => widget.fallback,
        );
        final backdrop = widget.backdrop;
        if (backdrop == null || widget.fit == BoxFit.cover) return image;
        return Stack(fit: StackFit.expand, children: [backdrop, image]);
      },
    );
  }
}
