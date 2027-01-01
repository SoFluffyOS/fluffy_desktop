import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../workspace/file_ref.dart';

/// Items being dragged. Holding Ctrl when dropping copies within a source.
///
/// A host can take them outside the file manager too, with a
/// `DragTarget<DraggedFiles>`: the pointer is at the details' offset.
class DraggedFiles {
  const DraggedFiles(this.items);

  final List<FileRef> items;

  /// Each item's path on this device, or null when one of them has none, as
  /// a file on another device.
  List<String>? get paths {
    final paths = [for (final item in items) ?item.source.pathOf(item.id)];
    return paths.length == items.length ? paths : null;
  }

  bool get copy =>
      HardwareKeyboard.instance.isControlPressed ||
      HardwareKeyboard.instance.isMetaPressed;
}

/// A [Draggable] that starts only once the pointer has moved a little, so a
/// click stays a click.
class SlopDraggable<T extends Object> extends Draggable<T> {
  const SlopDraggable({
    super.key,
    required super.child,
    required super.feedback,
    super.data,
    super.axis,
    super.childWhenDragging,
    super.dragAnchorStrategy,
    super.onDragStarted,
  });

  @override
  MultiDragGestureRecognizer createRecognizer(
    GestureMultiDragStartCallback onStart,
  ) =>
      _SlopDragRecognizer(allowedButtonsFilter: allowedButtonsFilter)
        ..onStart = onStart;
}

class _SlopDragRecognizer extends MultiDragGestureRecognizer {
  _SlopDragRecognizer({super.allowedButtonsFilter})
    : super(
        debugOwner: null,
        supportedDevices: const {PointerDeviceKind.mouse},
      );

  @override
  MultiDragPointerState createNewPointerState(PointerDownEvent event) =>
      _SlopPointerState(event.position, event.kind, gestureSettings);

  @override
  String get debugDescription => 'drag after slop';
}

class _SlopPointerState extends MultiDragPointerState {
  _SlopPointerState(super.initialPosition, super.kind, super.gestureSettings);

  @override
  void checkForResolutionAfterMove() {
    final slop = math.max(computeHitSlop(kind, gestureSettings), 6.0);
    if (pendingDelta!.distance > slop) resolve(GestureDisposition.accepted);
  }

  @override
  void accepted(GestureMultiDragStartCallback starter) =>
      starter(initialPosition);
}

class DragFeedback extends StatelessWidget {
  const DragFeedback({super.key, required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: roundedDecoration(
        BorderRadius.circular(8),
        color: palette.raised,
        shadows: const [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Icon(icon, size: 16, color: palette.primary),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: palette.onSurface,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
