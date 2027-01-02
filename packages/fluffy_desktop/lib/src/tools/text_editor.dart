import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';
import 'find_bar.dart';

/// A draft. Give each open window its own editor. The text is in memory
/// only, unless the host keeps it with [onChanged].
/// [initialText] is only read when the editor first mounts.
class DesktopTextEditor extends StatefulWidget {
  const DesktopTextEditor({
    super.key,
    this.initialText = '',
    this.title,
    this.code = false,
    this.onNew,
    this.onChanged,
    this.actions,
    this.status,
    this.replacements,
  });
  final String initialText;

  /// The name of the file the text is in, for the toolbar and the window.
  /// Without one it's a quick note: its first line is a heading, which names
  /// the window.
  final String? title;

  /// Whether the text is code: in letters of one width, and typed as it is.
  final bool code;
  final VoidCallback? onNew;

  /// Receives the text each time it changes, to keep it.
  final ValueChanged<String>? onChanged;

  /// Buttons for the toolbar, before the one for a new note.
  final List<Widget> Function(BuildContext context)? actions;

  /// Says where the text is, at the end of the bottom line. Defaults to
  /// saying that it's in memory only.
  final WidgetBuilder? status;

  /// Texts that take the place of the one it shows, as when another program
  /// changed the file. Undo brings back the one before.
  final Stream<String>? replacements;

  @override
  State<DesktopTextEditor> createState() => _DesktopTextEditorState();
}

class _DesktopTextEditorState extends State<DesktopTextEditor> {
  final _focus = FocusNode(debugLabel: 'Draft');
  final _undo = UndoHistoryController();
  final _scroll = ScrollController();
  late final _text = _DraftController(
    text: widget.initialText,
    heading: widget.title == null,
  );
  late final _contents = ValueNotifier(widget.initialText);
  double _fontSize = 16;

  final _area = GlobalKey<EditableTextState>();
  final _query = TextEditingController();
  final _queryFocus = FocusNode(debugLabel: 'Find');
  final _replacement = TextEditingController();
  final _replacementFocus = FocusNode(debugLabel: 'Replace');
  bool _finding = false, _replacing = false;

  /// Opens the search, for the selected word if there is one. With [replace],
  /// the field for other words comes too.
  void _find({bool replace = false}) {
    final selection = _text.selection;
    if (selection.isValid && !selection.isCollapsed) {
      final selected = selection.textInside(_text.text);
      if (!selected.contains('\n')) _query.text = selected;
    }
    _query.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _query.text.length,
    );
    setState(() {
      _finding = true;
      if (replace) _replacing = true;
    });
    (replace && _query.text.isNotEmpty ? _replacementFocus : _queryFocus)
        .requestFocus();
  }

  void _switchReplacing() {
    setState(() => _replacing = !_replacing);
    (_replacing ? _replacementFocus : _queryFocus).requestFocus();
  }

  void _closeFind() {
    setState(() => _finding = _replacing = false);
    _focus.requestFocus();
  }

  @override
  void initState() {
    super.initState();
    _text.addListener(_updateContents);
    _replacements = widget.replacements?.listen(_replace);
  }

  StreamSubscription<String>? _replacements;

  /// Shows [text] instead, with the cursor by the same words if they are
  /// still there.
  void _replace(String text) {
    final old = _text.text;
    if (text == old) return;
    final shorter = math.min(old.length, text.length);
    var start = 0;
    while (start < shorter && old.codeUnitAt(start) == text.codeUnitAt(start)) {
      start++;
    }
    var end = 0;
    while (end < shorter - start &&
        old.codeUnitAt(old.length - 1 - end) ==
            text.codeUnitAt(text.length - 1 - end)) {
      end++;
    }
    int moved(int offset) => switch (offset) {
      _ when offset <= start => offset,
      _ when offset >= old.length - end => offset + text.length - old.length,
      _ => start,
    };
    final selection = _text.selection;
    _text.value = TextEditingValue(
      text: text,
      selection: selection.isValid
          ? TextSelection(
              baseOffset: moved(selection.baseOffset),
              extentOffset: moved(selection.extentOffset),
            )
          : const TextSelection.collapsed(offset: -1),
    );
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

  @override
  void didUpdateWidget(DesktopTextEditor old) {
    super.didUpdateWidget(old);
    if (old.replacements != widget.replacements) {
      unawaited(_replacements?.cancel());
      _replacements = widget.replacements?.listen(_replace);
    }
    if (old.title == widget.title) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _publishTitle();
    });
  }

  KeyEventResult _onEditorKey(FocusNode node, KeyEvent event) {
    final keys = HardwareKeyboard.instance;
    if (event is! KeyDownEvent ||
        !(event.logicalKey == LogicalKeyboardKey.keyF ||
            // On a Mac, Command + H hides the program.
            event.logicalKey == LogicalKeyboardKey.keyH &&
                keys.isControlPressed) ||
        !(keys.isControlPressed || keys.isMetaPressed) ||
        keys.isShiftPressed ||
        keys.isAltPressed) {
      return KeyEventResult.ignored;
    }
    _find(replace: event.logicalKey == LogicalKeyboardKey.keyH);
    return KeyEventResult.handled;
  }

  /// In a file, Tab indents as its other lines do. In a note it goes to the
  /// next control.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final keys = HardwareKeyboard.instance;
    if (widget.title == null ||
        event is KeyUpEvent ||
        event.logicalKey != LogicalKeyboardKey.tab ||
        keys.isShiftPressed ||
        keys.isControlPressed ||
        keys.isAltPressed ||
        keys.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final value = _text.value;
    if (!value.selection.isValid) return KeyEventResult.ignored;
    final indent = RegExp(
      r'^(?:\t| {2,8}(?=\S))',
      multiLine: true,
    ).firstMatch(value.text)?.group(0);
    _text.value = value
        .replaced(value.selection, indent ?? '\t')
        .copyWith(
          selection: TextSelection.collapsed(
            offset: value.selection.start + (indent ?? '\t').length,
          ),
        );
    return KeyEventResult.handled;
  }

  /// The file's name, or the first nonblank line, names the window in the
  /// switcher.
  void _publishTitle() {
    final surface = _surface;
    if (surface == null) return;
    if (widget.title case final title?) {
      surface.title.value = title;
      return;
    }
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
    unawaited(_replacements?.cancel());
    _text.dispose();
    _contents.dispose();
    _undo.dispose();
    _scroll.dispose();
    _focus.dispose();
    _query.dispose();
    _queryFocus.dispose();
    _replacement.dispose();
    _replacementFocus.dispose();
    super.dispose();
  }

  String get _title => widget.title ?? context.desktopL10n.editorQuickNote;

  Widget _toolbar(DesktopPalette colors, Size size) {
    final l10n = context.desktopL10n;
    final width = size.width;
    final canReplace = width >= 340 && size.height >= 120;
    final replacing = _finding && _replacing && canReplace;
    Widget action(String label, IconData icon, VoidCallback? callback) =>
        DesktopIconButton(label: label, icon: icon, onPressed: callback);

    return TextFieldTapRegion(
      child: Container(
        height: FindBar.height + (replacing ? FindBar.rowHeight : 0),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: DesktopLook.of(context).sidebarFill(colors.sidebar),
          border: Border(bottom: BorderSide(color: colors.hairline)),
        ),
        child: _finding
            ? FindBar(
                text: _text,
                query: _query,
                focus: _queryFocus,
                compact: width < 360,
                onShow: () =>
                    _area.currentState?.bringIntoView(_text.selection.extent),
                onClose: _closeFind,
                replacement: _replacement,
                replacementFocus: _replacementFocus,
                replacing: replacing,
                onReplacing: canReplace ? _switchReplacing : null,
              )
            : Row(
                children: [
                  if (width >= 350) ...[
                    const SizedBox(width: 6),
                    Icon(
                      widget.title == null
                          ? LucideIcons.notebookPen
                          : LucideIcons.filePen,
                      color: colors.primary,
                      size: 20,
                    ),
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
                  if (width >= 300)
                    action(l10n.editorFind, LucideIcons.search, _find),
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
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onEditorKey,
      child: LayoutBuilder(
        builder: (context, box) {
          final wide = box.maxWidth >= 480;
          final padding = wide ? 28.0 : 16.0;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_finding || box.maxWidth >= 240 && box.maxHeight >= 145)
                _toolbar(colors, box.biggest),
              Expanded(
                key: const ValueKey('draft'),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: padding,
                    vertical: box.maxHeight < 145 ? 0 : 14,
                  ),
                  child: Semantics(
                    label: _title,
                    child: Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      onKeyEvent: _onKey,
                      child: DesktopTextArea(
                        textKey: _area,
                        controller: _text,
                        focusNode: _focus,
                        undoController: _undo,
                        scrollController: _scroll,
                        expands: true,
                        code: widget.code,
                        hint: context.desktopL10n.editorHint,
                        style: TextStyle(
                          // Letters of one width look larger than others.
                          fontSize: widget.code ? _fontSize - 2 : _fontSize,
                          height: 1.55,
                          fontFamily: widget.code
                              ? DesktopStyle.codeFont
                              : null,
                          fontFamilyFallback: widget.code
                              ? DesktopStyle.codeFontFallback
                              : null,
                        ),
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
      ),
    );
  }
}

/// Display a note's first line as a heading while keeping one continuous plain-text
/// selection, including in-progress IME composition across a line break.
class _DraftController extends TextEditingController {
  _DraftController({super.text, required this.heading});

  final bool heading;

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (!heading) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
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
