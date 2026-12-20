import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'appearance.dart';
import 'corners.dart';

/// A [Tappable] for content the kit's [Button] has no shape for, such as a
/// dock icon, a launcher tile or a file row. It keeps the size its caller
/// gives it. Use [Button] for an ordinary labelled action.
class DesktopButton extends StatelessWidget {
  const DesktopButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.tooltip,
    this.semanticLabel,
    this.isButton = true,
    this.color,
    this.background,
    this.hoverColor,
    this.side = BorderSide.none,
    this.radius = 10,
    this.width,
    this.height,
    this.padding = EdgeInsets.zero,
    this.scales = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final String? tooltip;

  /// What a screen reader says. Defaults to [tooltip].
  final String? semanticLabel;

  /// Pass false under a Semantics that already announces a button.
  final bool isButton;

  /// The text and icon color.
  final Color? color;
  final Color? background, hoverColor;
  final BorderSide side;
  final double radius;
  final double? width, height;
  final EdgeInsets padding;

  /// Whether it grows and shrinks a little under the pointer. Off by
  /// default: desktop controls keep still, so nothing near them moves.
  final bool scales;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final enabled = onPressed != null;
    final density = context.fluffyDensity;
    final base = color ?? palette.onSurface;
    final foreground = enabled ? base : base.withValues(alpha: base.a * .38);

    Widget surface(BuildContext context, TappableState state) {
      final fill = background ?? FluffyColors.transparent;
      final active =
          enabled &&
          (state == TappableState.hover || state == TappableState.pressed);
      final face = Container(
        width: width,
        height: height,
        padding: padding,
        alignment: width == null && height == null ? null : Alignment.center,
        decoration: roundedDecoration(
          BorderRadius.circular(radius),
          color: active
              ? Color.alphaBlend(hoverColor ?? palette.well, fill)
              : fill,
        ),
        // Drawn over the face, so a border or the focus ring never moves
        // what is inside or around the button.
        foregroundDecoration: state == TappableState.focus
            ? roundedDecoration(
                BorderRadius.circular(radius),
                side: BorderSide(color: palette.primary, width: 2),
              )
            : side == BorderSide.none
            ? null
            : roundedDecoration(BorderRadius.circular(radius), side: side),
        child: DefaultTextStyle.merge(
          style: TextStyle(color: foreground),
          child: IconTheme.merge(
            data: IconThemeData(color: foreground),
            child: child,
          ),
        ),
      );
      final message = tooltip;
      if (message == null) return face;
      // Tappable already names this control. Keep the visual tooltip from
      // repeating that name and preserve long-press help on touch screens.
      return ExcludeSemantics(
        child: FluffyDensityScope(
          density: density,
          child: FluffyTooltip(message: message, child: face),
        ),
      );
    }

    return FluffyDensityScope(
      density: FluffyDensity.pointer,
      child: Semantics(
        enabled: isButton ? enabled : null,
        child: Tappable(
          onTap: onPressed,
          semanticLabel: semanticLabel ?? tooltip,
          semanticButton: isButton,
          enableHover: enabled,
          enableAnimation: scales,
          enableFocusBorder: false,
          builder: surface,
        ),
      ),
    );
  }
}

/// A square icon-only button. [label] names it and is its tooltip, unless
/// [tooltip] says more, such as the keys that press it.
class DesktopIconButton extends StatelessWidget {
  const DesktopIconButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 38,
    this.iconSize = 19,
    this.color,
    this.background,
    this.hoverColor,
    this.radius = 10,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  /// What shows on hover, when it's more than [label]. A screen reader
  /// says [label] either way.
  final String? tooltip;
  final double size, iconSize, radius;
  final Color? color, background, hoverColor;

  @override
  Widget build(BuildContext context) => DesktopButton(
    tooltip: tooltip ?? label,
    semanticLabel: label,
    onPressed: onPressed,
    width: size,
    height: size,
    radius: radius,
    color: color,
    background: background,
    hoverColor: hoverColor,
    child: Icon(icon, size: iconSize),
  );
}

/// One of several options that can be on at once or exclude each other.
class ChoicePill extends StatelessWidget {
  const ChoicePill({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: Button(
      variant: selected ? ButtonVariant.primary : ButtonVariant.ghost,
      icon: selected ? const Icon(LucideIcons.check, size: 14) : null,
      label: label,
      onPressed: onPressed,
    ),
  );
}
