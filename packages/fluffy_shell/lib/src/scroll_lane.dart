import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A row or column of icons that scrolls on its own, as the dock's.
/// Across a horizontal lane a mouse wheel scrolls too; horizontal trackpad
/// gestures stay the scrollable's.
class ScrollLane extends StatefulWidget {
  const ScrollLane({super.key, required this.axis, required this.child});
  final Axis axis;
  final Widget child;

  /// How far the fade at a clipped end reaches.
  static const fade = 20.0;

  @override
  State<ScrollLane> createState() => _ScrollLaneState();
}

/// Fades an end of the lane while icons are hidden past it, so a cut icon
/// reads as more to scroll to.
class _ScrollLaneState extends State<ScrollLane> {
  bool _before = false, _after = false;

  bool _measure(ScrollMetrics metrics) {
    final before = metrics.extentBefore > .5;
    final after = metrics.extentAfter > .5;
    if (before != _before || after != _after) {
      // Metrics arrive during layout; show the change on the next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _before = before;
            _after = after;
          });
        }
      });
    }
    return false;
  }

  Widget _scrolls(BuildContext context) => SingleChildScrollView(
    scrollDirection: widget.axis,
    child: widget.axis == Axis.vertical
        ? widget.child
        : Builder(
            builder: (context) => Listener(
              behavior: HitTestBehavior.translucent,
              onPointerSignal: (event) {
                if (event is! PointerScrollEvent ||
                    event.scrollDelta.dx != 0 ||
                    event.scrollDelta.dy == 0) {
                  return;
                }
                final position = Scrollable.of(context).position;
                final delta = event.scrollDelta.dy;
                if (delta > 0
                    ? position.extentAfter > 0
                    : position.extentBefore > 0) {
                  GestureBinding.instance.pointerSignalResolver.register(
                    event,
                    (_) => position.pointerScroll(delta),
                  );
                }
              },
              child: widget.child,
            ),
          ),
  );

  @override
  Widget build(BuildContext context) {
    final lane = NotificationListener<ScrollMetricsNotification>(
      onNotification: (note) => _measure(note.metrics),
      child: NotificationListener<ScrollNotification>(
        onNotification: (note) => _measure(note.metrics),
        child: _scrolls(context),
      ),
    );
    // One shape of tree in every state, so the lane keeps its place.
    final vertical = widget.axis == Axis.vertical;
    final direction = Directionality.of(context);
    return ShaderMask(
      blendMode: _before || _after ? BlendMode.dstIn : BlendMode.dst,
      shaderCallback: (rect) {
        final length = vertical ? rect.height : rect.width;
        final edge = length <= 0 ? 0.0 : math.min(.4, ScrollLane.fade / length);
        return LinearGradient(
          begin: vertical
              ? Alignment.topCenter
              : AlignmentDirectional.centerStart.resolve(direction),
          end: vertical
              ? Alignment.bottomCenter
              : AlignmentDirectional.centerEnd.resolve(direction),
          colors: [
            _before ? FluffyColors.transparent : FluffyColors.white,
            FluffyColors.white,
            FluffyColors.white,
            _after ? FluffyColors.transparent : FluffyColors.white,
          ],
          stops: [0, edge, 1 - edge, 1],
        ).createShader(rect);
      },
      // Names the faded ends, for tests.
      child: MetaData(metaData: (_before, _after), child: lane),
    );
  }
}
