part of 'file_browser.dart';

class _FileListing extends StatelessWidget {
  const _FileListing({
    super.key,
    required this.entries,
    required this.grid,
    required this.canPreview,
    required this.onOpen,
  });
  final List<Entry> entries;
  final bool grid, canPreview;
  final ValueChanged<Entry> onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final scale = MediaQuery.textScalerOf(context).scale(14);
    final folders = entries.where((e) => e.folder).toList();
    final files = entries.where((e) => !e.folder).toList();
    Widget group(String title, List<Entry> items) {
      final children = SliverChildBuilderDelegate((_, index) {
        final entry = items[index];
        return _FileButton(
          item: entry,
          grid: grid,
          onTap: entry.folder || canPreview ? () => onOpen(entry) : null,
        );
      }, childCount: items.length);
      return SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(8, grid ? 22 : 12, 8, 8),
              child: Semantics(
                header: true,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: grid ? colors.onSurface : colors.secondaryText,
                          fontSize: grid ? 16 : 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '${items.length}',
                      style: TextStyle(
                        color: colors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (grid)
            SliverGrid(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: (scale * 12).clamp(150.0, 250.0),
                mainAxisExtent: 104 + scale * 2.8,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              delegate: children,
            )
          else
            SliverList(delegate: children),
        ],
      );
    }

    return CustomScrollView(
      primary: false,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(grid ? 14 : 8, 0, grid ? 14 : 8, 16),
          sliver: SliverMainAxisGroup(
            slivers: [
              if (folders.isNotEmpty) group('Folders', folders),
              if (files.isNotEmpty) group('Documents and text', files),
            ],
          ),
        ),
      ],
    );
  }
}

class _FileButton extends StatelessWidget {
  const _FileButton({
    required this.item,
    required this.grid,
    required this.onTap,
  });
  final Entry item;
  final bool grid;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(11);
    final symbol = SizedBox.square(
      dimension: grid ? 66 : 32,
      child: CustomPaint(
        painter: _DocumentIcon(folder: item.folder, accent: colors.primary),
      ),
    );
    final name = Text(
      item.name,
      maxLines: grid ? 2 : 1,
      overflow: TextOverflow.ellipsis,
      textAlign: grid ? TextAlign.center : TextAlign.start,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: onTap == null ? colors.secondaryText : colors.onSurface,
      ),
    );
    return Semantics(
      button: onTap != null,
      enabled: onTap != null,
      child: Material(
        color: grid ? colors.surfaceContainerLow : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: grid ? BorderSide(color: colors.hairline) : BorderSide.none,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: grid ? 6 : 8,
              vertical: 10,
            ),
            child: grid
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      symbol,
                      const SizedBox(height: 10),
                      Flexible(child: name),
                    ],
                  )
                : Row(
                    children: [
                      symbol,
                      const SizedBox(width: 12),
                      Expanded(child: name),
                      if (item.folder)
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 19,
                          color: colors.secondaryText,
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// Resolution-independent document art. The provider never needs to disclose
/// extra metadata or deliver thumbnails to render an entry.
class _DocumentIcon extends CustomPainter {
  const _DocumentIcon({required this.folder, required this.accent});
  final bool folder;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 64, size.height / 64);
    final paint = Paint();
    final bounds = const Rect.fromLTWH(0, 6, 64, 52);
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
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(7, 22, 50, 22),
          const Radius.circular(3),
        ),
        paint..color = const Color(0xffffedc8),
      );
      final front = RRect.fromRectAndRadius(
        const Rect.fromLTWH(2, 25, 60, 30),
        const Radius.circular(5),
      );
      paint.shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xffffdf93), Color(0xfff5a13b)],
      ).createShader(bounds);
      canvas.drawRRect(front, paint);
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
      final ink = Color.lerp(accent, const Color(0xff35558c), .52)!;
      canvas.drawPath(
        paper,
        paint..color = Color.lerp(ink, Colors.white, .83)!,
      );
      canvas.drawPath(
        Path()
          ..moveTo(40, 5)
          ..lineTo(40, 17)
          ..lineTo(52, 17)
          ..close(),
        paint..color = Color.lerp(ink, Colors.white, .40)!,
      );
      paint
        ..color = ink
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      for (final y in const [26.0, 32.0, 38.0, 44.0]) {
        canvas.drawLine(Offset(21, y), Offset(y == 44 ? 35 : 43, y), paint);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DocumentIcon oldDelegate) =>
      folder != oldDelegate.folder || accent != oldDelegate.accent;
}
