import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';

/// A draft. Give each open window its own editor. The text is in memory
/// only, unless the host keeps it with [onChanged].
/// [initialText] is only read when the editor first mounts.
class DesktopTextEditor extends StatefulWidget {
  const DesktopTextEditor({
    super.key,
    this.initialText = '',
    this.title,
    this.onNew,
    this.onChanged,
    this.actions,
    this.status,
  });
  final String initialText;

  /// Names the draft in its toolbar. Defaults to Quick note, in the
  /// language on screen.
  final String? title;
  final VoidCallback? onNew;

  /// Receives the text each time it changes, to keep it.
  final ValueChanged<String>? onChanged;

  /// Buttons for the toolbar, before the one for a new note.
  final List<Widget> Function(BuildContext context)? actions;

  /// Says where the text is, at the end of the bottom line. Defaults to
  /// saying that it's in memory only.
  final WidgetBuilder? status;

  @override
  State<DesktopTextEditor> createState() => _DesktopTextEditorState();
}

class _DesktopTextEditorState extends State<DesktopTextEditor> {
  final _focus = FocusNode(debugLabel: 'Draft');
  final _undo = UndoHistoryController();
  final _scroll = ScrollController();
  late final _text = _DraftController(text: widget.initialText);
  late final _contents = ValueNotifier(widget.initialText);
  double _fontSize = 16;

  @override
  void initState() {
    super.initState();
    _text.addListener(_updateContents);
  }

  void _updateContents() {
    // Moving the cursor notifies too.
    if (_contents.value != _text.text) {
      _contents.value = _text.text;
      widget.onChanged?.call(_text.text);
    }
    _publishTitle();
  }

  WindowSurface? _surface;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _surface = WindowSurface.maybeOf(context);
    // Listeners may rebuild. Never notify them while this tree builds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _publishTitle();
    });
  }

  /// The first nonblank line names the window in the switcher.
  void _publishTitle() {
    final surface = _surface;
    if (surface == null) return;
    final heading = _text.text
        .split('\n')
        .map((line) => line.trim())
        .firstWhere((line) => line.isNotEmpty, orElse: () => '');
    surface.title.value = heading.length > 60
        ? '${heading.substring(0, 59)}…'
        : heading;
  }

  @override
  void dispose() {
    _text.dispose();
    _contents.dispose();
    _undo.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  String get _title => widget.title ?? context.desktopL10n.editorQuickNote;

  Widget _toolbar(DesktopPalette colors, double width) {
    final l10n = context.desktopL10n;
    Widget action(String label, IconData icon, VoidCallback? callback) =>
        DesktopIconButton(label: label, icon: icon, onPressed: callback);

    return TextFieldTapRegion(
      child: Container(
        height: 51,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: DesktopLook.of(context).sidebarFill(colors.sidebar),
          border: Border(bottom: BorderSide(color: colors.hairline)),
        ),
        child: Row(
          children: [
            if (width >= 350) ...[
              const SizedBox(width: 6),
              Icon(LucideIcons.notebookPen, color: colors.primary, size: 20),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Text(
                _title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ValueListenableBuilder(
              valueListenable: _undo,
              builder: (context, state, _) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  action(
                    l10n.editorUndo,
                    LucideIcons.undo2,
                    state.canUndo ? _undo.undo : null,
                  ),
                  action(
                    l10n.editorRedo,
                    LucideIcons.redo2,
                    state.canRedo ? _undo.redo : null,
                  ),
                ],
              ),
            ),
            DesktopMenuButton(
              label: l10n.editorTextSize,
              icon: LucideIcons.aLargeSmall,
              entries: () => [
                for (final (size, name) in [
                  (14.0, l10n.editorSizeSmall),
                  (16.0, l10n.editorSizeDefault),
                  (19.0, l10n.editorSizeLarge),
                  (23.0, l10n.editorSizeExtraLarge),
                ])
                  MenuEntry(
                    label: name,
                    icon: _fontSize == size ? LucideIcons.check : null,
                    onSelected: () => setState(() => _fontSize = size),
                  ),
              ],
            ),
            ...?widget.actions?.call(context),
            if (widget.onNew != null)
              action(l10n.editorNewNote, LucideIcons.plus, widget.onNew),
          ],
        ),
      ),
    );
  }

  Widget _status(DesktopPalette colors, double width) => ValueListenableBuilder(
    valueListenable: _contents,
    builder: (context, text, _) {
      final words = RegExp(r'\S+').allMatches(text).length;
      final letters = text.characters.length;
      final l10n = context.desktopL10n;
      final stats = [
        l10n.editorWords(words),
        if (width >= 390) l10n.editorCharacters(letters),
      ];
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.hairline)),
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            color: colors.secondaryText,
            fontSize: 12,
            fontFamily: DesktopStyle.font,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  stats.join('   ·   '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.status case final status?)
                status(context)
              else ...[
                Icon(LucideIcons.info, color: colors.secondaryText, size: 15),
                const SizedBox(width: 5),
                FluffyTooltip(
                  message: l10n.editorInMemoryHint,
                  child: Text(l10n.editorInMemory),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return LayoutBuilder(
      builder: (context, box) {
        final wide = box.maxWidth >= 480;
        final padding = wide ? 28.0 : 16.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (box.maxWidth >= 240 && box.maxHeight >= 145)
              _toolbar(colors, box.maxWidth),
            Expanded(
              key: const ValueKey('draft'),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: padding,
                  vertical: box.maxHeight < 145 ? 0 : 14,
                ),
                child: Semantics(
                  label: _title,
                  child: DesktopTextArea(
                    controller: _text,
                    focusNode: _focus,
                    undoController: _undo,
                    scrollController: _scroll,
                    expands: true,
                    hint: context.desktopL10n.editorHint,
                    style: TextStyle(fontSize: _fontSize, height: 1.55),
                  ),
                ),
              ),
            ),
            if (box.maxHeight >= 198 &&
                box.maxWidth >= 245 &&
                MediaQuery.textScalerOf(context).scale(12) < 26)
              _status(colors, box.maxWidth),
          ],
        );
      },
    );
  }
}

/// Display the first line as a heading while keeping one continuous plain-text
/// selection, including in-progress IME composition across a line break.
class _DraftController extends TextEditingController {
  _DraftController({super.text});
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final firstLine = text.indexOf('\n');
    final end = firstLine < 0 ? text.length : firstLine;
    final composing = value.composing;
    final composingValid =
        withComposing && value.isComposingRangeValid && !composing.isCollapsed;
    final stops = <int>{
      0,
      end,
      text.length,
      if (composingValid) ...[composing.start, composing.end],
    }.toList()..sort();
    final spans = <TextSpan>[];
    for (int i = 1; i < stops.length; i++) {
      final start = stops[i - 1];
      final title = start < end;
      final active =
          composingValid && start >= composing.start && start < composing.end;
      spans.add(
        TextSpan(
          text: text.substring(start, stops[i]),
          style: TextStyle(
            fontSize: title ? (style?.fontSize ?? 16) * 1.48 : null,
            fontWeight: title ? FontWeight.w700 : null,
            decoration: active ? TextDecoration.underline : null,
          ),
        ),
      );
    }
    return TextSpan(style: style, children: spans);
  }
}
