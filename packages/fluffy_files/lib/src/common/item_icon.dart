import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

IconData? _kindGlyph(FileKind kind) => switch (kind) {
  FileKind.image => LucideIcons.image,
  FileKind.audio => LucideIcons.music,
  FileKind.video => LucideIcons.film,
  FileKind.archive => LucideIcons.fileArchive,
  FileKind.code => LucideIcons.fileCode,
  FileKind.document => LucideIcons.sheet,
  _ => null,
};

Color _kindInk(FileKind kind, Color accent) => switch (kind) {
  FileKind.image => const Color(0xff2e8b57),
  FileKind.audio => const Color(0xffc2477a),
  FileKind.video => const Color(0xff7a4fc4),
  FileKind.archive => const Color(0xff8a6a3c),
  FileKind.code => const Color(0xff2f6fb3),
  FileKind.document => const Color(0xffc0453a),
  _ => Color.lerp(accent, const Color(0xff35558c), .52)!,
};

/// Folder and paper art, so a source never has to supply icons.
class ItemIcon extends StatelessWidget {
  const ItemIcon({super.key, required this.entry, required this.size});

  final FileEntry entry;
  final double size;

  @override
  Widget build(BuildContext context) {
    final accent = context.palette.primary;
    final glyph = _kindGlyph(entry.kind);
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _ItemArt(
                folder: entry.folder,
                ink: _kindInk(entry.kind, accent),
                lines: glyph == null,
              ),
            ),
          ),
          if (!entry.folder && glyph != null && size >= 28)
            Padding(
              padding: EdgeInsets.only(top: size * .18),
              child: Icon(
                glyph,
                size: size * .34,
                color: _kindInk(entry.kind, accent),
              ),
            ),
        ],
      ),
    );
  }
}

class _ItemArt extends CustomPainter {
  const _ItemArt({
    required this.folder,
    required this.ink,
    required this.lines,
  });

  final bool folder;
  final Color ink;
  final bool lines;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 64, size.height / 64);
    final paint = Paint();
    if (folder) {
      final back = Path()
        ..moveTo(3, 17)
        ..quadraticBezierTo(3, 11, 9, 11)
        ..lineTo(23, 11)
        ..cubicTo(28, 11, 28, 18, 34, 18)
        ..lineTo(55, 18)
        ..quadraticBezierTo(61, 18, 61, 24)
        ..lineTo(61, 47)
        ..lineTo(3, 47)
        ..close();
      canvas.drawPath(back, paint..color = const Color(0xffd77920));
      canvas.drawRSuperellipse(
        RSuperellipse.fromRectAndRadius(
          const Rect.fromLTWH(7, 22, 50, 22),
          const Radius.circular(3),
        ),
        paint..color = const Color(0xffffedc8),
      );
      paint.shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xffffdf93), Color(0xfff5a13b)],
      ).createShader(const Rect.fromLTWH(0, 6, 64, 52));
      canvas.drawRSuperellipse(
        RSuperellipse.fromRectAndRadius(
          const Rect.fromLTWH(2, 25, 60, 30),
          const Radius.circular(5),
        ),
        paint,
      );
    } else {
      final paper = Path()
        ..moveTo(17, 5)
        ..lineTo(40, 5)
        ..lineTo(52, 17)
        ..lineTo(52, 54)
        ..quadraticBezierTo(52, 59, 47, 59)
        ..lineTo(17, 59)
        ..quadraticBezierTo(12, 59, 12, 54)
        ..lineTo(12, 10)
        ..quadraticBezierTo(12, 5, 17, 5);
      canvas.drawPath(
        paper,
        paint..color = Color.lerp(ink, FluffyColors.white, .85)!,
      );
      canvas.drawPath(
        Path()
          ..moveTo(40, 5)
          ..lineTo(40, 17)
          ..lineTo(52, 17)
          ..close(),
        paint..color = Color.lerp(ink, FluffyColors.white, .40)!,
      );
      if (lines) {
        paint
          ..color = ink
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round;
        for (final y in const [26.0, 32.0, 38.0, 44.0]) {
          canvas.drawLine(Offset(21, y), Offset(y == 44 ? 35 : 43, y), paint);
        }
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ItemArt old) =>
      folder != old.folder || ink != old.ink || lines != old.lines;
}
