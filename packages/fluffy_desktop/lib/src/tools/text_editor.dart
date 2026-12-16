import 'package:fluffy_design/fluffy_design.dart';
import 'package:material_ui/material_ui.dart';

/// A private, in-memory draft. Give each open window its own editor.
/// [initialText] is only read when the editor first mounts.
class DesktopTextEditor extends StatefulWidget {
  const DesktopTextEditor({
    super.key,
    this.initialText = '',
    this.title = 'Quick note',
    this.onNew,
  });
  final String initialText;
  final String title;
  final VoidCallback? onNew;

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

  void _updateContents() => _contents.value = _text.text;

  @override
  void dispose() {
    _text.dispose();
    _contents.dispose();
    _undo.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  Widget _toolbar(ColorScheme colors, double width) {
    Widget action(String label, IconData icon, VoidCallback? callback) =>
        IconButton(
          tooltip: label,
          onPressed: callback,
          icon: Icon(icon, size: 19),
          style: IconButton.styleFrom(
            padding: const EdgeInsets.all(8),
            minimumSize: const Size.square(38),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        );

    return TextFieldTapRegion(
      child: Container(
        height: 51,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          border: Border(bottom: BorderSide(color: colors.hairline)),
        ),
        child: Row(
          children: [
            if (width >= 350) ...[
              const SizedBox(width: 6),
              Icon(Icons.edit_note_rounded, color: colors.primary, size: 20),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Text(
                widget.title,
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
                    'Undo',
                    Icons.undo_rounded,
                    state.canUndo ? _undo.undo : null,
                  ),
                  action(
                    'Redo',
                    Icons.redo_rounded,
                    state.canRedo ? _undo.redo : null,
                  ),
                ],
              ),
            ),
            PopupMenuButton<double>(
              tooltip: 'Text size',
              icon: const Icon(Icons.text_fields_rounded, size: 20),
              initialValue: _fontSize,
              onSelected: (size) => setState(() => _fontSize = size),
              itemBuilder: (_) => [
                for (final (size, name) in const [
                  (14.0, 'Small'),
                  (16.0, 'Default'),
                  (19.0, 'Large'),
                  (23.0, 'Extra large'),
                ])
                  PopupMenuItem(
                    value: size,
                    child: Semantics(
                      selected: _fontSize == size,
                      child: Row(
                        children: [
                          Icon(
                            _fontSize == size ? Icons.check_rounded : null,
                            size: 18,
                          ),
                          const SizedBox(width: 9),
                          Flexible(
                            child: Text(name, style: TextStyle(fontSize: size)),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            if (widget.onNew != null)
              action('New note', Icons.add_rounded, widget.onNew),
          ],
        ),
      ),
    );
  }

  Widget _status(ColorScheme colors, double width) => ValueListenableBuilder(
    valueListenable: _contents,
    builder: (context, text, _) {
      final words = RegExp(r'\S+').allMatches(text).length;
      final letters = text.characters.length;
      final stats = [
        '$words ${words == 1 ? 'word' : 'words'}',
        if (width >= 390)
          '$letters ${letters == 1 ? 'character' : 'characters'}',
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
              Icon(
                Icons.info_outline_rounded,
                color: colors.secondaryText,
                size: 15,
              ),
              const SizedBox(width: 5),
              const Tooltip(
                message: 'Closing this window clears the draft.',
                child: Text('In memory'),
              ),
            ],
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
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
                  label: widget.title,
                  child: TextField(
                    controller: _text,
                    focusNode: _focus,
                    undoController: _undo,
                    scrollController: _scroll,
                    textCapitalization: TextCapitalization.sentences,
                    keyboardType: TextInputType.multiline,
                    textAlignVertical: TextAlignVertical.top,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    style: TextStyle(
                      fontSize: _fontSize,
                      height: 1.55,
                      color: colors.onSurface,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Start writing…',
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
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
