import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/base_components/menu_overlay.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'buttons.dart';

/// Opens the kit's menu card at [position], a global offset, as a route.
/// The route holds the keyboard until the menu closes, then gives it back,
/// and answers the system back button. [label] names it for screen readers.
///
/// The picked entry runs after the menu has closed. It is dropped when
/// [canRun] no longer holds, such as after the window it is about closed.
Future<void> showDesktopMenu(
  BuildContext context, {
  required Offset position,
  required String label,
  required List<MenuEntry> entries,
  bool Function()? canRun,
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
      entries: [
        for (final entry in entries)
          MenuEntry(
            label: entry.label,
            icon: entry.icon,
            shortcut: entry.shortcut,
            startsGroup: entry.startsGroup,
            onSelected: () => picked = entry.onSelected,
          ),
      ],
    ),
  );
  if (context.mounted && (canRun?.call() ?? true)) picked?.call();
}

class _MenuRoute extends PopupRoute<void> {
  _MenuRoute({
    required this.theme,
    required this.label,
    required this.position,
    required this.entries,
  });

  final FluffyThemeData theme;
  final String label;
  final Offset position;
  final List<MenuEntry> entries;

  @override
  Color? get barrierColor => null;
  @override
  bool get barrierDismissible => true;
  @override
  String get barrierLabel => 'Close menu';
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
        placement: (menu) => Positioned.fill(
          child: CustomSingleChildLayout(
            delegate: _MenuLayout(position),
            // Long menus scroll. Large print shrinks to the screen's width.
            child: SingleChildScrollView(
              primary: false,
              clipBehavior: Clip.none,
              child: FittedBox(fit: BoxFit.scaleDown, child: menu),
            ),
          ),
        ),
      ),
    ),
  );
}

class _MenuLayout extends SingleChildLayoutDelegate {
  const _MenuLayout(this.position);
  final Offset position;
  static const _margin = 8.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(const EdgeInsets.all(_margin)).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double fit(double start, double room, double extent) =>
        math.max(_margin, math.min(start, room - extent - _margin));
    return Offset(
      fit(position.dx, size.width, childSize.width),
      fit(position.dy, size.height, childSize.height),
    );
  }

  @override
  bool shouldRelayout(_MenuLayout oldDelegate) =>
      position != oldDelegate.position;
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
          scales: false,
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
