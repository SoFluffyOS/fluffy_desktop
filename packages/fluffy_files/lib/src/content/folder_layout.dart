import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../workspace/view_settings.dart';

/// Layout numbers for the three views. Every view is rows of fixed height,
/// so the selection box can find items without measuring them.
class FolderLayout {
  const FolderLayout({
    required this.columns,
    required this.rowHeight,
    required this.tileWidth,
    required this.top,
  });

  final int columns;
  final double rowHeight;
  final double tileWidth;

  /// Space above the first row.
  final double top;

  static const padding = 8.0;

  factory FolderLayout.of(
    FileView view,
    double width, {
    required bool touch,
    double grow = 0,
  }) {
    final inner = math.max(1.0, width - padding * 2);
    return switch (view) {
      FileView.grid => () {
        final columns = math.max(1, inner ~/ ((touch ? 104 : 112) + grow * 2));
        return FolderLayout(
          columns: columns,
          // The name's two lines are 1.25 of its type high.
          rowHeight: 116 + grow * 2.5,
          tileWidth: inner / columns,
          top: padding,
        );
      }(),
      FileView.list => FolderLayout(
        columns: 1,
        rowHeight: (touch ? 48 : 34) + grow,
        tileWidth: inner,
        top: padding,
      ),
      FileView.details => FolderLayout(
        columns: 1,
        rowHeight: (touch ? 44 : 30) + grow,
        tileWidth: inner,
        top: 0,
      ),
    };
  }

  Rect rectOf(int index) {
    final row = index ~/ columns;
    final column = index % columns;
    return Rect.fromLTWH(
      padding + column * tileWidth,
      top + row * rowHeight,
      tileWidth,
      rowHeight,
    );
  }
}
