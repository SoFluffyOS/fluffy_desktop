import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import 'file_browser.dart';

/// Adds **Set as wallpaper** to pictures in the [DesktopFileBrowser]s below.
/// Without it, Files doesn't offer the action.
class FileWallpaperScope extends InheritedWidget {
  const FileWallpaperScope({
    super.key,
    required this.use,
    required this.maxBytes,
    required super.child,
  });

  /// Takes a picture's bytes as the wallpaper. False when the host can't
  /// show them.
  final Future<bool> Function(Uint8List bytes) use;

  /// The largest picture the host takes. Files never reads more than this.
  final int maxBytes;

  /// The scope for the browser at [context], without rebuilding with it.
  static FileWallpaperScope? of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<FileWallpaperScope>();

  @override
  bool updateShouldNotify(FileWallpaperScope oldWidget) =>
      maxBytes != oldWidget.maxBytes;
}
