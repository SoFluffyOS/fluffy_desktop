import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'appearance.dart';
import 'buttons.dart';
import 'corners.dart';
import 'l10n.dart';

/// Undecorated, multi-line text for an editor or a selectable preview.
///
/// The kit's InputText is a form field. It has no undo history, scroll
/// controller or fill-the-window layout, which a document needs.
class DesktopTextArea extends StatefulWidget {
  const DesktopTextArea({
    super.key,
    required this.controller,
    required this.style,
    this.focusNode,
    this.undoController,
    this.scrollController,
    this.hint,
    this.expands = false,
    this.readOnly = false,
    this.code = false,
    this.textKey,
  });

  final TextEditingController controller;

  /// Merged over the theme's body text.
  final TextStyle style;
  final FocusNode? focusNode;
  final UndoHistoryController? undoController;
  final ScrollController? scrollController;
  final String? hint;

  /// Fill the parent's height. Otherwise it is as tall as its text.
  final bool expands, readOnly;

  /// Typed as it is: keyboards don't correct it or start it with a capital.
  final bool code;

  /// Gives the text itself, to bring a place in it into view.
  final GlobalKey<EditableTextState>? textKey;

  @override
  State<DesktopTextArea> createState() => _DesktopTextAreaState();
}

class _DesktopTextAreaState extends State<DesktopTextArea>
    implements TextSelectionGestureDetectorBuilderDelegate {
  @override
  late final editableTextKey = widget.textKey ?? GlobalKey<EditableTextState>();
  @override
  bool get forcePressEnabled => defaultTargetPlatform == TargetPlatform.iOS;
  @override
  bool get selectionEnabled => true;

  late final _gestures = TextSelectionGestureDetectorBuilder(delegate: this);
  FocusNode? _ownFocus;
  FocusNode get _focus =>
      widget.focusNode ?? (_ownFocus ??= FocusNode(debugLabel: 'Text'));
  bool _handles = false;

  @override
  void dispose() {
    _ownFocus?.dispose();
    super.dispose();
  }

  void _selectionChanged(TextSelection _, SelectionChangedCause? cause) {
    final show =
        _gestures.shouldShowSelectionToolbar &&
        cause != SelectionChangedCause.keyboard &&
        widget.controller.text.isNotEmpty;
    if (show != _handles) setState(() => _handles = show);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final style = context.fluffyTheme.typography.body2
        .copyWith(color: palette.onSurface)
        .merge(widget.style);
    final text = EditableText(
      key: editableTextKey,
      controller: widget.controller,
      focusNode: _focus,
      undoController: widget.undoController,
      scrollController: widget.scrollController,
      readOnly: widget.readOnly,
      showCursor: !widget.readOnly,
      style: style,
      cursorColor: palette.primary,
      backgroundCursorColor: palette.secondaryText,
      selectionColor: palette.primary.withValues(alpha: .3),
      selectionControls: _SelectionHandles(palette.primary),
      showSelectionHandles: _handles,
      onSelectionChanged: _selectionChanged,
      contextMenuBuilder: (_, editable) =>
          _buildMenu(context.fluffyTheme, editable),
      keyboardAppearance: palette.isDark ? Brightness.dark : Brightness.light,
      keyboardType: TextInputType.multiline,
      textCapitalization: widget.code
          ? TextCapitalization.none
          : TextCapitalization.sentences,
      autocorrect: !widget.code,
      enableSuggestions: !widget.code,
      smartDashesType: widget.code ? SmartDashesType.disabled : null,
      smartQuotesType: widget.code ? SmartQuotesType.disabled : null,
      rendererIgnoresPointer: true,
      enableInteractiveSelection: true,
      maxLines: null,
      expands: widget.expands,
    );
    return Semantics(
      enabled: true,
      // The selection detector handles pointer gestures only. A screen
      // reader activates the field without sending pointer coordinates.
      onTap: widget.readOnly
          ? null
          : () => editableTextKey.currentState?.requestKeyboard(),
      child: MouseRegion(
        cursor: SystemMouseCursors.text,
        child: _gestures.buildGestureDetector(
          behavior: HitTestBehavior.translucent,
          child: widget.hint == null
              ? text
              : Stack(
                  fit: widget.expands ? StackFit.expand : StackFit.loose,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: widget.controller,
                      builder: (_, value, _) => value.text.isEmpty
                          ? IgnorePointer(
                              child: Text(
                                widget.hint!,
                                style: style.copyWith(
                                  color: palette.secondaryText,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    text,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildMenu(FluffyThemeData theme, EditableTextState editable) {
    if (SystemContextMenu.isSupported(context)) {
      return SystemContextMenu.editableText(editableTextState: editable);
    }
    return FluffyTheme(
      data: theme,
      child: _TextMenu(
        anchors: editable.contextMenuAnchors,
        items: editable.contextMenuButtonItems,
      ),
    );
  }
}

/// Copy, paste and the other actions for a selection: a row over the text
/// for a finger, a column at the pointer for a mouse.
class _TextMenu extends StatelessWidget {
  const _TextMenu({required this.anchors, required this.items});
  final TextSelectionToolbarAnchors anchors;
  final List<ContextMenuButtonItem> items;

  static String _label(ContextMenuButtonItem item) =>
      item.label ??
      switch (item.type) {
        ContextMenuButtonType.cut => designL10n().textCut,
        ContextMenuButtonType.copy => designL10n().textCopy,
        ContextMenuButtonType.paste => designL10n().textPaste,
        ContextMenuButtonType.selectAll => designL10n().textSelectAll,
        ContextMenuButtonType.delete => designL10n().textDelete,
        ContextMenuButtonType.lookUp => designL10n().textLookUp,
        ContextMenuButtonType.searchWeb => designL10n().textSearchWeb,
        ContextMenuButtonType.share => designL10n().textShare,
        ContextMenuButtonType.liveTextInput => designL10n().textScan,
        ContextMenuButtonType.custom => designL10n().textAction,
      };

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final palette = context.palette;
    final touch =
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
    final buttons = [
      for (final item in items)
        DesktopButton(
          onPressed: item.onPressed,
          height: touch ? 44 : null,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: touch
              ? Center(widthFactor: 1, child: Text(_label(item)))
              : Text(_label(item)),
        ),
    ];
    final card = TextFieldTapRegion(
      child: DecoratedBox(
        decoration: roundedDecoration(
          Spacing.r12,
          color: palette.raised,
          side: BorderSide(color: palette.hairline),
          shadows: const [
            BoxShadow(
              color: FluffyColors.shadow,
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: touch
              ? SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(mainAxisSize: MainAxisSize.min, children: buttons),
                )
              : IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: buttons,
                  ),
                ),
        ),
      ),
    );

    const margin = 8.0;
    final insets =
        MediaQuery.paddingOf(context) +
        MediaQuery.viewInsetsOf(context) +
        const EdgeInsets.all(margin);
    final origin = insets.topLeft;
    final above = anchors.primaryAnchor - const Offset(0, margin);
    final below = anchors.secondaryAnchor ?? anchors.primaryAnchor;
    return Padding(
      padding: insets,
      child: CustomSingleChildLayout(
        delegate: touch
            ? TextSelectionToolbarLayoutDelegate(
                anchorAbove: above - origin,
                anchorBelow: below + const Offset(0, 24) - origin,
                fitsAbove: above.dy - insets.top >= 54,
              )
            : DesktopTextSelectionToolbarLayoutDelegate(
                anchor: anchors.primaryAnchor - origin,
              ),
        child: card,
      ),
    );
  }
}

/// Teardrops that point at either end of a selection made by touch.
class _SelectionHandles extends TextSelectionControls
    with TextSelectionHandleControls {
  _SelectionHandles(this.color);
  final Color color;
  static const _size = 22.0;

  @override
  Size getHandleSize(double textLineHeight) => const Size.square(_size);

  @override
  Offset getHandleAnchor(TextSelectionHandleType type, double textLineHeight) =>
      switch (type) {
        TextSelectionHandleType.left => const Offset(_size, 0),
        TextSelectionHandleType.right => Offset.zero,
        TextSelectionHandleType.collapsed => const Offset(_size / 2, -4),
      };

  @override
  Widget buildHandle(
    BuildContext context,
    TextSelectionHandleType type,
    double textLineHeight, [
    VoidCallback? onTap,
  ]) {
    const round = Radius.circular(_size / 2);
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Transform.rotate(
        angle: switch (type) {
          TextSelectionHandleType.left => math.pi / 2,
          TextSelectionHandleType.right => 0,
          TextSelectionHandleType.collapsed => math.pi / 4,
        },
        child: SizedBox.square(
          dimension: _size,
          child: DecoratedBox(
            decoration: roundedDecoration(
              const BorderRadius.only(
                topRight: round,
                bottomLeft: round,
                bottomRight: round,
              ),
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
