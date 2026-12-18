import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'l10n.dart';

enum DesktopWallpaper {
  aurora(Color(0xff090e28), Color(0xff344ba6), Color(0xff633e9e)),
  shore(Color(0xff061526), Color(0xff097f82), Color(0xff356597)),
  dusk(Color(0xff211724), Color(0xffac5a26), Color(0xff5e3255));

  const DesktopWallpaper(this.base, this.glow, this.tint);
  final Color base, glow, tint;

  /// The wallpaper's name in the language on screen.
  String get label => switch (this) {
    aurora => designL10n().wallpaperAurora,
    shore => designL10n().wallpaperShore,
    dusk => designL10n().wallpaperDusk,
  };

  /// Lightweight preview, also used while compiling the fragment program.
  Gradient preview(bool dark) {
    Color shade(Color color) =>
        dark ? color : Color.lerp(const Color(0xfffafafe), color, .20)!;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [shade(base), shade(tint), shade(glow), shade(base)],
    );
  }
}

/// Procedural wallpaper. Only pointer movement starts an animation. Idle and
/// reduced-motion desktops don't run a background animation loop.
class Aurora extends StatefulWidget {
  const Aurora({
    super.key,
    this.wallpaper = DesktopWallpaper.aurora,
    this.interactive = true,
  });
  final DesktopWallpaper wallpaper;
  final bool interactive;
  static const asset = 'packages/fluffy_design/shaders/desktop.frag';

  @override
  State<Aurora> createState() => _AuroraState();
}

class _AuroraState extends State<Aurora> {
  ui.FragmentShader? _shader;
  Offset _cursor = const Offset(.5, .55);

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final program = await ui.FragmentProgram.fromAsset(Aurora.asset);
      if (!mounted) return;
      setState(() {
        _shader = program.fragmentShader();
      });
    } on Exception {
      // Software embedders can opt out of runtime shader support.
    }
  }

  @override
  void dispose() {
    _shader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final shader = _shader;
    final interactive =
        widget.interactive && !MediaQuery.disableAnimationsOf(context);
    if (shader == null) {
      // Keep the fallback gradient in a small coordinate space. Some GL
      // renderers use half precision for squared gradient distances.
      return FittedBox(
        fit: BoxFit.fill,
        child: SizedBox.square(
          dimension: 120,
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: widget.wallpaper.preview(dark)),
          ),
        ),
      );
    }
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, box) {
            return MouseRegion(
              onHover: !interactive
                  ? null
                  : (event) {
                      if (box.maxWidth <= 0 || box.maxHeight <= 0) return;
                      final point = Offset(
                        event.localPosition.dx / box.maxWidth,
                        event.localPosition.dy / box.maxHeight,
                      );
                      if ((point - _cursor).distance > .018) {
                        setState(() => _cursor = point);
                      }
                    },
              onExit: !interactive
                  ? null
                  : (_) => setState(() => _cursor = const Offset(.5, .55)),
              child: TweenAnimationBuilder<Offset>(
                tween: Tween(end: _cursor),
                duration: interactive
                    ? const Duration(milliseconds: 300)
                    : Duration.zero,
                curve: Curves.easeOut,
                builder: (context, offset, _) => CustomPaint(
                  painter: _SkyPainter(shader, offset, widget.wallpaper, dark),
                  child: const SizedBox.expand(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SkyPainter extends CustomPainter {
  const _SkyPainter(this.shader, this.cursor, this.wallpaper, this.dark);
  final ui.FragmentShader shader;
  final Offset cursor;
  final DesktopWallpaper wallpaper;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, cursor.dx)
      ..setFloat(3, cursor.dy)
      ..setFloat(4, wallpaper.index.toDouble())
      ..setFloat(5, dark ? 0 : 1);
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(_SkyPainter oldDelegate) =>
      oldDelegate.wallpaper != wallpaper ||
      oldDelegate.dark != dark ||
      oldDelegate.cursor != cursor ||
      oldDelegate.shader != shader;
}
