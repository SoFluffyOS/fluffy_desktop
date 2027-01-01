import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/base_components/menu_overlay.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'buttons.dart';
import 'l10n.dart';

/// Opens the kit's menu card at [position], a global offset, as a route.
/// The route holds the keyboard until the menu closes, then gives it back,
/// and answers the system back button. [label] names it for screen readers.
///
/// The picked entry runs after the menu has closed. It is dropped when
/// [canRun] no longer holds, such as after the window it is about closed.
///
/// With [above], the global top of what opened the menu, a menu with no
/// room below [position] opens above that instead, such as from a dock at
/// the bottom of the screen, rather than over it.
///
/// Opened [byKeyboard], it starts on its first entry, which Enter then picks.
Future<void> showDesktopMenu(
  BuildContext context, {
  required Offset position,
  required String label,
  required List<MenuEntry> entries,
  bool Function()? canRun,
  double? above,
  bool byKeyboard = false,
}) async {
  final navigator = Navigator.of(context);
  final overlay = navigator.overlay?.context.findRenderObject();
  if (overlay is! RenderBox || entries.isEmpty) return;

  VoidCallback? picked;
  await navigator.push(
    _MenuRoute(
      theme: context.fluffyTheme,
      label: label,
      position: overlay.globalToLocal(position),
      above: switch (above) {
        final top? => overlay.globalToLocal(Offset(0, top)).dy,
        null => null,
      },
      entries: _picking(entries, (run) => picked = run),
      byKeyboard: byKeyboard,
    ),
  );
  if (context.mounted && (canRun?.call() ?? true)) picked?.call();
}

/// [entries], and their submenus', each telling [pick] what it runs
/// rather than running it while the menu is still open.
List<MenuEntry> _picking(
  List<MenuEntry> entries,
  void Function(VoidCallback run) pick,
) => [
  for (final entry in entries)
    MenuEntry(
      label: entry.label,
      icon: entry.icon,
      shortcut: entry.shortcut,
      startsGroup: entry.startsGroup,
      checked: entry.checked,
      children: _picking(entry.children, pick),
      onSelected: () => pick(entry.onSelected),
    ),
];

class _MenuRoute extends PopupRoute<void> {
  _MenuRoute({
    required this.theme,
    required this.label,
    required this.position,
    required this.entries,
    required this.byKeyboard,
    this.above,
  });

  final FluffyThemeData theme;
  final String label;
  final Offset position;
  final double? above;
  final List<MenuEntry> entries;
  final bool byKeyboard;
  late bool _startsOnFirst = byKeyboard;
  final _scroll = ScrollController();

  @override
  void install() {
    super.install();
    FocusManager.instance.addListener(_revealFocusedEntry);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_revealFocusedEntry);
    _scroll.dispose();
    super.dispose();
  }

  // MenuOverlay moves focus directly for arrows, Home and End. Only scroll
  // this menu, and only enough to bring the newly focused row into view.
  void _revealFocusedEntry() {
    if (!isCurrent || !_scroll.hasClients) return;
    final focus = FocusManager.instance.primaryFocus;
    // The card itself takes the keys as it opens: only its rows scroll.
    if (focus == null) return;
    if (focus.skipTraversal) {
      if (!_startsOnFirst) return;
      final first = focus.descendants
          .where((node) => !node.skipTraversal)
          .firstOrNull;
      if (first == null) return;
      _startsOnFirst = false;
      return first.requestFocus();
    }
    final entry = focus.context;
    if (entry == null || !entry.mounted) return;
    final scroll = _scroll.position;
    if (Scrollable.maybeOf(entry)?.position != scroll) return;
    final row = entry.findRenderObject();
    if (row == null || !row.attached || !scroll.hasContentDimensions) return;
    for (final policy in const [
      ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    ]) {
      scroll.ensureVisible(row, alignmentPolicy: policy);
    }
  }

  @override
  Color? get barrierColor => null;
  @override
  bool get barrierDismissible => true;
  @override
  String get barrierLabel => designL10n().menuClose;
  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => FluffyTheme(
    data: theme,
    child: Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: label,
      child: MenuOverlay(
        entries: entries,
        onClose: () {
          if (isCurrent) navigator?.pop();
        },
        placement: (menu) {
          // A route's overlay spans the system bars and keyboard, even when
          // the desktop that opened the menu lives inside a SafeArea.
          final inset =
              MediaQuery.paddingOf(context) + MediaQuery.viewInsetsOf(context);
          return Positioned.fill(
            left: inset.left,
            top: inset.top,
            right: inset.right,
            bottom: inset.bottom,
            child: CustomSingleChildLayout(
              delegate: _MenuLayout(
                position - inset.topLeft,
                above: switch (above) {
                  final top? => top - inset.top,
                  null => null,
                },
              ),
              child: SingleChildScrollView(
                controller: _scroll,
                child: FittedBox(fit: BoxFit.scaleDown, child: menu),
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _MenuLayout extends SingleChildLayoutDelegate {
  const _MenuLayout(this.position, {this.above});
  final Offset position;
  final double? above;
  static const _margin = 8.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(const EdgeInsets.all(_margin)).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double fit(double start, double room, double extent) =>
        math.max(_margin, math.min(start, room - extent - _margin));
    final top = above;
    final fitsBelow = position.dy + childSize.height <= size.height - _margin;
    final y = top != null && !fitsBelow && top - childSize.height >= _margin
        ? top - childSize.height
        : fit(position.dy, size.height, childSize.height);
    return Offset(fit(position.dx, size.width, childSize.width), y);
  }

  @override
  bool shouldRelayout(_MenuLayout oldDelegate) =>
      position != oldDelegate.position || above != oldDelegate.above;
}

/// A button that opens [entries] right under itself. It shows [icon] alone,
/// or [child] across the width it is given.
class DesktopMenuButton extends StatelessWidget {
  const DesktopMenuButton({
    super.key,
    required this.label,
    required this.entries,
    this.icon,
    this.child,
    this.size = 38,
    this.iconSize = 19,
    this.color,
    this.hoverColor,
    this.radius = 10,
  }) : assert((icon == null) != (child == null));

  final String label;

  /// Called each time the menu opens.
  final List<MenuEntry> Function() entries;
  final IconData? icon;
  final Widget? child;
  final double size, iconSize, radius;
  final Color? color, hoverColor;

  void _open(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox) return;
    showDesktopMenu(
      context,
      position: box.localToGlobal(Offset(0, box.size.height)),
      above: box.localToGlobal(Offset.zero).dy,
      label: label,
      entries: entries(),
    );
  }

  @override
  Widget build(BuildContext context) => icon == null
      ? DesktopButton(
          onPressed: () => _open(context),
          color: color,
          radius: radius,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: child!,
        )
      : DesktopIconButton(
          label: label,
          icon: icon!,
          onPressed: () => _open(context),
          size: size,
          iconSize: iconSize,
          color: color,
          hoverColor: hoverColor,
          radius: radius,
        );
}
