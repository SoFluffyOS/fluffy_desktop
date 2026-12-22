import 'package:flutter/widgets.dart';

/// A details column value, inset to line up with its header label.
class DetailsCell extends StatelessWidget {
  const DetailsCell(
    this.text, {
    super.key,
    required this.style,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  final String text;
  final TextStyle style;
  final int maxLines;
  final TextOverflow overflow;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 13),
    child: Text(text, style: style, maxLines: maxLines, overflow: overflow),
  );
}
