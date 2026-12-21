import 'package:flutter/widgets.dart';

import 'l10n.dart';

/// A wallpaper the desktop draws itself, in light and in dark. Preferences
/// keep its [id]. A host can bring its own set in place of [builtIn].
///
/// It is drawn once for its size and theme: nothing runs while it shows.
@immutable
class DesktopWallpaper {
  const DesktopWallpaper({
    required this.id,
    required this._label,
    required this.draw,
    required this.backdrop,
  });

  /// Kept in the preferences; never shown.
  final String id;
  final String Function() _label;

  /// Draws it, filling the space it is given.
  final Widget Function(BuildContext context, bool dark) draw;

  /// The one colour that stands for it: behind a picture that leaves room,
  /// and while the picture loads.
  final Color Function(bool dark) backdrop;

  /// Its name in the language on screen.
  String get label => _label();

  static const aurora = DesktopWallpaper(
    id: 'aurora',
    label: _auroraLabel,
    draw: _auroraDraw,
    backdrop: _auroraBackdrop,
  );
  static const shore = DesktopWallpaper(
    id: 'shore',
    label: _shoreLabel,
    draw: _shoreDraw,
    backdrop: _shoreBackdrop,
  );
  static const dusk = DesktopWallpaper(
    id: 'dusk',
    label: _duskLabel,
    draw: _duskDraw,
    backdrop: _duskBackdrop,
  );

  /// Fluffy's own: soft glows of colour, for a host without its own.
  static const builtIn = [aurora, shore, dusk];

  @override
  bool operator ==(Object other) => other is DesktopWallpaper && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// A wallpaper's colours: the ground, the glow that rises from the bottom
/// left and the tint at the top right.
typedef _Glow = ({Color base, Color glow, Color tint});

const _aurora = (
  base: Color(0xff090e28),
  glow: Color(0xff344ba6),
  tint: Color(0xff633e9e),
);
const _shore = (
  base: Color(0xff061526),
  glow: Color(0xff097f82),
  tint: Color(0xff356597),
);
const _dusk = (
  base: Color(0xff211724),
  glow: Color(0xffac5a26),
  tint: Color(0xff5e3255),
);

String _auroraLabel() => designL10n().wallpaperAurora;
String _shoreLabel() => designL10n().wallpaperShore;
String _duskLabel() => designL10n().wallpaperDusk;

Widget _auroraDraw(BuildContext context, bool dark) =>
    _Glows(colors: _aurora, dark: dark);
Widget _shoreDraw(BuildContext context, bool dark) =>
    _Glows(colors: _shore, dark: dark);
Widget _duskDraw(BuildContext context, bool dark) =>
    _Glows(colors: _dusk, dark: dark);

Color _auroraBackdrop(bool dark) => _shade(_aurora.base, dark);
Color _shoreBackdrop(bool dark) => _shade(_shore.base, dark);
Color _duskBackdrop(bool dark) => _shade(_dusk.base, dark);

/// In light, each colour is a pale wash of itself.
Color _shade(Color color, bool dark) => switch (dark) {
  true => color,
  false => Color.lerp(const Color(0xfffafafe), color, .2) ?? color,
};

class _Glows extends StatelessWidget {
  const _Glows({required this.colors, required this.dark});
  final _Glow colors;
  final bool dark;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: CustomPaint(
        painter: _GlowsPainter(colors, dark),
        child: const SizedBox.expand(),
      ),
    ),
  );
}

class _GlowsPainter extends CustomPainter {
  const _GlowsPainter(this.colors, this.dark);
  final _Glow colors;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = _shade(colors.base, dark));
    // Two soft glows in opposite corners, wide enough to meet in the
    // middle. Gradients stay in a unit space scaled up, so renderers that
    // keep squared distances in half precision draw them smooth.
    void glow(Alignment at, Color color, double strength) {
      final shade = _shade(color, dark);
      final paint = Paint()
        ..shader = RadialGradient(
          center: at,
          radius: 1.1,
          colors: [
            shade.withValues(alpha: strength),
            shade.withValues(alpha: 0),
          ],
        ).createShader(rect);
      canvas.drawRect(rect, paint);
    }

    glow(const Alignment(-.8, 1), colors.glow, .85);
    glow(const Alignment(.9, -.9), colors.tint, .6);
  }

  @override
  bool shouldRepaint(_GlowsPainter oldDelegate) =>
      oldDelegate.colors != colors || oldDelegate.dark != dark;
}
