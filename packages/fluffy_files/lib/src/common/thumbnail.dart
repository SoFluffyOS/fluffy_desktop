import 'dart:async';
import 'dart:typed_data';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

import '../workspace/file_ref.dart';

import 'item_icon.dart';

/// Image thumbnails, read through the source and kept for a while.
class Thumbnail extends StatefulWidget {
  const Thumbnail({super.key, required this.item, required this.size});

  final FileRef item;
  final double size;

  static final _cache = <String, Uint8List>{};
  static const _limit = 16 * 1024 * 1024;

  static bool supports(FileRef item) =>
      item.entry.kind == FileKind.image &&
      item.entry.extension != 'svg' &&
      item.entry.extension != 'heic' &&
      item.entry.extension != 'heif' &&
      (item.entry.size ?? _limit + 1) <= _limit &&
      item.source.can(FileCapability.read);

  @override
  State<Thumbnail> createState() => _ThumbnailState();
}

class _ThumbnailState extends State<Thumbnail> {
  Uint8List? _bytes;
  bool _failed = false;

  String get _key =>
      '${widget.item.source.id.value}|${widget.item.id.value}|${widget.item.entry.modified?.millisecondsSinceEpoch}';

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(Thumbnail old) {
    super.didUpdateWidget(old);
    if (old.item.id != widget.item.id ||
        old.item.entry.modified != widget.item.entry.modified) {
      _bytes = null;
      _failed = false;
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final cached = Thumbnail._cache[_key];
    if (cached != null) {
      setState(() => _bytes = cached);
      return;
    }
    try {
      final builder = BytesBuilder(copy: false);
      await for (final chunk in widget.item.source.openRead(widget.item.id)) {
        builder.add(chunk);
        if (builder.length > Thumbnail._limit) throw StateError('Too large');
      }
      final bytes = builder.takeBytes();
      if (Thumbnail._cache.length > 200) {
        Thumbnail._cache.remove(Thumbnail._cache.keys.first);
      }
      Thumbnail._cache[_key] = bytes;
      if (mounted) setState(() => _bytes = bytes);
    } on Object {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    if (bytes == null || _failed) {
      return ItemIcon(entry: widget.item.entry, size: widget.size);
    }
    final ratio = MediaQuery.devicePixelRatioOf(context);
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(6),
      child: Image.memory(
        bytes,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        cacheWidth: (widget.size * ratio).round(),
        gaplessPlayback: true,
        errorBuilder: (_, _, _) =>
            ItemIcon(entry: widget.item.entry, size: widget.size),
      ),
    );
  }
}
