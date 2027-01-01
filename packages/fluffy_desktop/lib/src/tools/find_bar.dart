import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../l10n.dart';

/// Finds words in the text of [text], and selects the match it shows. It
/// takes the toolbar's place.
class FindBar extends StatefulWidget {
  const FindBar({
    super.key,
    required this.text,
    required this.query,
    required this.focus,
    required this.compact,
    required this.onShow,
    required this.onClose,
  });

  final TextEditingController text;

  /// What to look for. The editor keeps it for the next time.
  final TextEditingController query;
  final FocusNode focus;

  /// Whether the window is narrow.
  final bool compact;

  /// Brings the selected match into view.
  final VoidCallback onShow;
  final VoidCallback onClose;

  @override
  State<FindBar> createState() => _FindBarState();
}

class _FindBarState extends State<FindBar> {
  List<Match> _matches = const [];
  late String _query, _text;

  /// Where the search began, so that a longer word starts from there and not
  /// from the match of a shorter one.
  late int _from = _start;

  int get _start =>
      widget.text.selection.isValid ? widget.text.selection.start : 0;

  @override
  void initState() {
    super.initState();
    _look();
    widget.query.addListener(_queryChanged);
    widget.text.addListener(_textChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _show(_next(_from));
    });
  }

  @override
  void dispose() {
    widget.query.removeListener(_queryChanged);
    widget.text.removeListener(_textChanged);
    super.dispose();
  }

  void _look() {
    _query = widget.query.text;
    _text = widget.text.text;
    _matches = _query.isEmpty
        ? const []
        : RegExp(
            RegExp.escape(_query),
            caseSensitive: false,
            unicode: true,
          ).allMatches(_text).toList();
  }

  void _queryChanged() {
    if (widget.query.text == _query) return;
    setState(_look);
    _show(_next(_from));
  }

  void _textChanged() {
    // The selection tells which match is the current one.
    setState(() {
      if (widget.text.text != _text) _look();
    });
  }

  int get _current {
    final selection = widget.text.selection;
    return _matches.indexWhere(
      (match) => match.start == selection.start && match.end == selection.end,
    );
  }

  /// The first match at or after [from], or the first of all.
  Match? _next(int from) =>
      _matches.where((match) => match.start >= from).firstOrNull ??
      _matches.firstOrNull;

  void _show(Match? match) {
    if (match == null) return;
    widget.text.selection = TextSelection(
      baseOffset: match.start,
      extentOffset: match.end,
    );
    widget.onShow();
  }

  void _step({required bool back}) {
    final selection = widget.text.selection;
    _show(
      back
          ? _matches.where((match) => match.end <= _start).lastOrNull ??
                _matches.lastOrNull
          : _next(selection.isValid ? selection.end : 0),
    );
    _from = _start;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.escape:
        widget.onClose();
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter:
        _step(back: HardwareKeyboard.instance.isShiftPressed);
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.desktopL10n;
    final colors = context.palette;
    Widget button(String label, IconData icon, VoidCallback? onPressed) =>
        DesktopIconButton(
          label: label,
          icon: icon,
          size: widget.compact ? 32 : 38,
          onPressed: onPressed,
        );
    return Row(
      children: [
        Expanded(
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: _onKey,
            child: SizedBox(
              height: 36,
              child: DesktopSearch(
                controller: widget.query,
                focusNode: widget.focus,
                hint: l10n.editorFind,
                radius: 9,
                // A keyboard on the screen has Enter only this way, and
                // leaves the field with it.
                onSubmitted: (_) {
                  _step(back: false);
                  widget.focus.requestFocus();
                },
              ),
            ),
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: widget.compact ? 0 : 76),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Semantics(
              liveRegion: true,
              child: Text(
                _query.isEmpty
                    ? ''
                    : _matches.isEmpty
                    ? l10n.editorFindNone
                    : l10n.editorFindCount(_current + 1, _matches.length),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: colors.secondaryText,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ),
        button(
          l10n.editorFindPrevious,
          LucideIcons.chevronUp,
          _matches.isEmpty ? null : () => _step(back: true),
        ),
        button(
          l10n.editorFindNext,
          LucideIcons.chevronDown,
          _matches.isEmpty ? null : () => _step(back: false),
        ),
        button(l10n.editorFindClose, LucideIcons.x, widget.onClose),
      ],
    );
  }
}
