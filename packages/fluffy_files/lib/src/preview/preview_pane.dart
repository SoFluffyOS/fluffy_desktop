import 'dart:async';
import 'dart:typed_data';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../common/formatting.dart';
import '../common/item_icon.dart';
import '../common/message.dart';
import '../l10n.dart';
import '../workspace/file_ref.dart';

/// Shows the selected file: text, an image, or its details. Every byte is
/// read through the source, so a remote source previews the same way.
class PreviewPane extends StatefulWidget {
  const PreviewPane({
    super.key,
    required this.item,
    required this.onClose,
    required this.onOpen,
    this.onEditCopy,
  });

  final FileRef item;
  final VoidCallback onClose;
  final Future<void> Function(FileRef) onOpen;
  final ValueChanged<String>? onEditCopy;

  @override
  State<PreviewPane> createState() => _PreviewPaneState();
}

enum _PreviewKind { text, image, made, none }

class _PreviewPaneState extends State<PreviewPane> {
  static const _textLimit = 512 * 1024;
  static const _imageLimit = 24 * 1024 * 1024;

  /// How large a picture of a video or a page is asked for.
  static const _madeSide = 720;

  String? _text;
  Uint8List? _image;
  bool _truncated = false;
  FileProblem? _problem;
  bool _loading = false;
  int _generation = 0;

  FileEntry get entry => widget.item.entry;

  _PreviewKind get operationKindLabel {
    if (entry.folder || !widget.item.source.can(FileCapability.read)) {
      return _PreviewKind.none;
    }
    if (widget.item.source.pictures?.has(entry) ?? false) {
      return _PreviewKind.made;
    }
    return switch (entry.kind) {
      FileKind.text || FileKind.code => _PreviewKind.text,
      FileKind.image
          when entry.extension != 'svg' && (entry.size ?? 0) <= _imageLimit =>
        _PreviewKind.image,
      _ => _PreviewKind.none,
    };
  }

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(PreviewPane old) {
    super.didUpdateWidget(old);
    if (old.item.id != widget.item.id ||
        old.item.entry.modified != entry.modified) {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final generation = ++_generation;
    setState(() {
      _text = null;
      _image = null;
      _problem = null;
      _truncated = false;
      _loading = operationKindLabel != _PreviewKind.none;
    });
    try {
      switch (operationKindLabel) {
        case _PreviewKind.text:
          final text = await widget.item.source.readText(
            widget.item.id,
            maxBytes: _textLimit,
          );
          if (generation != _generation || !mounted) return;
          setState(() {
            _text = text;
            _truncated = (entry.size ?? 0) > _textLimit;
          });
        case _PreviewKind.image:
          final builder = BytesBuilder(copy: false);
          await for (final chunk in widget.item.source.openRead(
            widget.item.id,
          )) {
            if (generation != _generation) return;
            builder.add(chunk);
          }
          if (generation != _generation || !mounted) return;
          setState(() => _image = builder.takeBytes());
        case _PreviewKind.made:
          final made = await widget.item.source.pictures!.picture(
            widget.item.id,
            _madeSide,
          );
          if (generation != _generation || !mounted) return;
          setState(() => _image = made);
        case _PreviewKind.none:
          break;
      }
    } on Object catch (error) {
      if (generation == _generation && mounted) {
        setState(() => _problem = FileProblem.from(error, widget.item.id));
      }
    } finally {
      if (generation == _generation && mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    final text = _text;
    final edit = widget.onEditCopy;
    final l10n = context.filesL10n;
    return Semantics(
      container: true,
      label: l10n.filesPreviewOf(entry.name),
      // Over glass the island behind shows through; a second fill would
      // make the preview more solid than the folder beside it.
      child: ColoredBox(
        color: DesktopLook.of(context).glass
            ? FluffyColors.transparent
            : palette.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
              child: Row(
                children: [
                  ItemIcon(entry: entry, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      entry.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DesktopIconButton(
                    label: l10n.filesClosePreview,
                    icon: LucideIcons.x,
                    color: palette.secondaryText,
                    size: 30,
                    onPressed: widget.onClose,
                  ),
                ],
              ),
            ),
            Container(height: 1, color: palette.hairline),
            Expanded(child: _body(palette, text)),
            Container(height: 1, color: palette.hairline),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    [
                      kindLabel(entry),
                      if (entry.size != null) formatSize(entry.size!),
                    ].join(' · '),
                    style: secondary,
                  ),
                  if (entry.modified != null)
                    Text(
                      l10n.filesModifiedAt(formatDate(entry.modified)),
                      style: secondary,
                    ),
                  if (_truncated)
                    Text(
                      l10n.filesShowingFirst(formatSize(_textLimit)),
                      style: secondary,
                    ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Button(
                        variant: ButtonVariant.secondary,
                        label: l10n.filesOpen,
                        icon: const Icon(LucideIcons.externalLink, size: 16),
                        mainAxisSize: MainAxisSize.min,
                        onPressed: () => unawaited(widget.onOpen(widget.item)),
                      ),
                      if (edit != null && text != null && !_truncated)
                        Button(
                          variant: ButtonVariant.secondary,
                          label: l10n.filesEditCopy,
                          icon: const Icon(LucideIcons.pencil, size: 16),
                          mainAxisSize: MainAxisSize.min,
                          onPressed: () => edit(text),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(DesktopPalette palette, String? text) {
    if (_loading) return const Center(child: FluffySpinner(size: 22));
    final problem = _problem;
    if (problem != null) {
      return FilesMessage(
        icon: LucideIcons.circleAlert,
        title: filesL10n().filesCantPreview,
        body: problemText(problem, name: entry.name),
      );
    }
    if (text != null) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: SelectableRegion(
          selectionControls: EmptyTextSelectionControls(),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              height: 1.45,
              fontFamily: entry.kind == FileKind.code ? 'monospace' : null,
              fontFamilyFallback: const [
                'Cascadia Mono',
                'Consolas',
                'DejaVu Sans Mono',
                'Menlo',
              ],
              color: palette.onSurface,
            ),
          ),
        ),
      );
    }
    final image = _image;
    if (image != null) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: Image.memory(
          image,
          fit: BoxFit.contain,
          errorBuilder: (context, _, _) => FilesMessage(
            icon: LucideIcons.image,
            title: context.filesL10n.filesCantShowImage,
          ),
        ),
      );
    }
    return Center(child: ItemIcon(entry: entry, size: 96));
  }
}
