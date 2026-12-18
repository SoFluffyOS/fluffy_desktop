import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'appearance.dart';
import 'corners.dart';
import 'l10n.dart';
import 'buttons.dart';

/// Frost only the clipped foreground, leaving the rest of the desktop untouched.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 20,
    this.borderRadius,
    this.dock = false,
    this.blur = true,
  });
  final Widget child;
  final double radius;

  /// Corners of their own, in place of [radius] on every corner.
  final BorderRadius? borderRadius;
  final bool dock, blur;
  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final shape = borderRadius ?? BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: roundedDecoration(
        shape,
        shadows: [
          BoxShadow(
            color: FluffyColors.black.withValues(
              alpha: palette.isDark ? 0.27 : .15,
            ),
            blurRadius: dock ? 28 : 48,
            offset: Offset(0, dock ? 10 : 17),
          ),
        ],
      ),
      child: ClipRSuperellipse(
        borderRadius: shape,
        child: BackdropFilter(
          enabled: blur,
          filter: ui.ImageFilter.blur(
            sigmaX: dock ? 18 : 22,
            sigmaY: dock ? 18 : 22,
          ),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: roundedDecoration(
              shape,
              side: BorderSide(
                color: palette.onSurface.withValues(
                  alpha: palette.isDark ? 0.16 : .1,
                ),
              ),
            ),
            child: ColoredBox(
              color: blur
                  ? (dock ? palette.glass : palette.panel)
                  : palette.solidPanel,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// An icon matched to the same visual size across launcher, dock and caption.
class AppTile extends StatelessWidget {
  const AppTile(this.icon, this.color, {super.key, this.size = 36});
  final IconData icon;
  final Color color;
  final double size;
  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(size * .27);
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: roundedDecoration(
          shape,
          shadows: [
            BoxShadow(
              color: FluffyColors.black.withValues(alpha: .14),
              offset: Offset(0, size * .04),
              blurRadius: size * .11,
            ),
          ],
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(color, FluffyColors.white, .23)!,
              color,
              Color.lerp(color, FluffyColors.black, .18)!,
            ],
          ),
        ),
        foregroundDecoration: roundedDecoration(
          shape,
          side: BorderSide(
            color: FluffyColors.white.withValues(alpha: .2),
            width: .7,
          ),
        ),
        child: Icon(icon, color: FluffyColors.white, size: size * .63),
      ),
    );
  }
}

/// A single accessible key label. The caller owns the surrounding shortcut.
class KeyCap extends StatelessWidget {
  const KeyCap(this.label, {super.key});
  final String label;
  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return DecoratedBox(
      decoration: roundedDecoration(
        BorderRadius.circular(6),
        color: colors.well,
        side: BorderSide(color: colors.hairline),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
            color: colors.secondaryText,
          ),
        ),
      ),
    );
  }
}

class ShortcutCaps extends StatelessWidget {
  const ShortcutCaps(this.label, {super.key});
  final String label;
  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    excludeSemantics: true,
    child: Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [for (final part in label.split(' + ')) KeyCap(part)],
    ),
  );
}

/// The kit's text field with a search icon, and a clear button once filled.
class DesktopSearch extends StatelessWidget {
  const DesktopSearch({
    super.key,
    required this.controller,
    required this.hint,
    this.onSubmitted,
    this.trailing,
    this.focusNode,
    this.radius,
  });
  final TextEditingController controller;
  final String hint;

  /// The corner radius, for a field nested in a rounded surface: the
  /// surface's radius minus the gap around the field. Null keeps the
  /// kit's.
  final double? radius;
  final Widget? trailing;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: controller,
    // Web accessibility uses the enabled flag to decide whether the
    // platform text field can take focus. Keep its name after typing.
    builder: (context, value, _) => Semantics(
      container: true,
      enabled: true,
      label: value.text.isEmpty ? null : hint,
      child: InputText(
        controller: controller,
        focusNode: focusNode,
        hintText: hint,
        kind: InputKind.search,
        borderRadius: radius,
        textStyle: context.fluffyTheme.typography.base2,
        onSubmitted: onSubmitted,
        prefix: Icon(
          LucideIcons.search,
          size: 18,
          color: context.palette.secondaryText,
        ),
        suffix: value.text.isNotEmpty
            // Keep the clear action separate so it can't take the field's
            // semantics node when the query becomes nonempty.
            ? Semantics(
                container: true,
                child: DesktopIconButton(
                  label: context.designL10n.searchClear,
                  icon: LucideIcons.circleX,
                  size: 28,
                  iconSize: 16,
                  onPressed: () {
                    controller.clear();
                    focusNode?.requestFocus();
                  },
                ),
              )
            : trailing,
      ),
    ),
  );
}
