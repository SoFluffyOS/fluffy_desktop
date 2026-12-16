import 'package:material_ui/material_ui.dart';

class DesktopStyle {
  const DesktopStyle({this.accent = const Color(0xff9384ff), this.dark = true});
  final Color accent;
  final bool dark;
  static const radius = 12.0;
  static const motion = Duration(milliseconds: 160);
  ThemeData get theme {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          surface: dark ? const Color(0xff1b1c25) : const Color(0xfffdfdff),
        );
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      focusColor: scheme.primary.withValues(alpha: .32),
      tooltipTheme: const TooltipThemeData(
        waitDuration: Duration(milliseconds: 450),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
      ),
    );
  }
}

class Aurora extends StatelessWidget {
  const Aurora({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = Theme.of(context).colorScheme.primary;
    Widget glow(double x, double y, Color color) => DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(x, y),
          radius: .93,
          colors: [color, color.withValues(alpha: 0)],
        ),
      ),
    );
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(
              color: dark ? const Color(0xff080a1c) : const Color(0xffe9efff),
            ),
            glow(-.85, .72, Color(dark ? 0xff3437a2 : 0xffa3bcff)),
            glow(.87, -.54, Color(dark ? 0xff4d2178 : 0xffe8b9ff)),
            glow(.58, 1.21, Color(dark ? 0xff105675 : 0xff94e6ee)),
            glow(-.18, .06, accent.withValues(alpha: .3)),
          ],
        ),
      ),
    );
  }
}

class AppTile extends StatelessWidget {
  const AppTile(this.icon, this.color, {super.key, this.size = 36});
  final IconData icon;
  final Color color;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(size * .28),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(color, Colors.white, .22)!,
          color,
          Color.lerp(color, Colors.black, .16)!,
        ],
      ),
    ),
    child: Icon(icon, color: Colors.white, size: size * .62),
  );
}
