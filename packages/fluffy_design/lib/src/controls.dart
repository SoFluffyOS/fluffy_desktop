import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'appearance.dart';

/// Frost only the clipped foreground, leaving the rest of the desktop untouched.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 20,
    this.dock = false,
    this.blur = true,
  });
  final Widget child;
  final double radius;
  final bool dock, blur;
  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).colorScheme;
    final shape = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: palette.isDark ? 0.27 : .15),
            blurRadius: dock ? 28 : 48,
            offset: Offset(0, dock ? 10 : 17),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          enabled: blur,
          filter: ui.ImageFilter.blur(
            sigmaX: dock ? 18 : 22,
            sigmaY: dock ? 18 : 22,
          ),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: shape,
              border: Border.all(
                color: palette.onSurface.withValues(
                  alpha: palette.isDark ? 0.16 : .1,
                ),
              ),
            ),
            child: Material(
              color: blur
                  ? (dock ? palette.glass : palette.panel)
                  : palette.surfaceContainer,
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
        decoration: BoxDecoration(
          borderRadius: shape,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .14),
              offset: Offset(0, size * .04),
              blurRadius: size * .11,
            ),
          ],
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(color, Colors.white, .23)!,
              color,
              Color.lerp(color, Colors.black, .18)!,
            ],
          ),
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: shape,
          border: Border.all(
            color: Colors.white.withValues(alpha: .2),
            width: .7,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: size * .63),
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
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.well,
        border: Border.all(color: colors.hairline),
        borderRadius: BorderRadius.circular(6),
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

class DesktopSearch extends StatelessWidget {
  const DesktopSearch({
    super.key,
    required this.controller,
    required this.hint,
    this.onSubmitted,
    this.autofocus = false,
    this.trailing,
    this.focusNode,
  });
  final TextEditingController controller;
  final String hint;
  final bool autofocus;
  final Widget? trailing;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          autofocus: autofocus,
          style: const TextStyle(fontSize: 15),
          textInputAction: TextInputAction.search,
          onSubmitted: onSubmitted,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: const Icon(Icons.search_rounded, size: 21),
            suffixIcon: value.text.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      controller.clear();
                      focusNode?.requestFocus();
                    },
                    icon: const Icon(Icons.cancel_rounded, size: 18),
                  )
                : trailing,
            filled: true,
            fillColor: colors.well,
            contentPadding: const EdgeInsetsDirectional.fromSTEB(
              12,
              12,
              12,
              12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: BorderSide(color: colors.primary, width: 1.5),
            ),
          ),
        );
      },
    );
  }
}
