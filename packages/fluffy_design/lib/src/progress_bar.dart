import 'package:flutter/widgets.dart';

import 'appearance.dart';
import 'corners.dart';

/// A thin bar of how far something has come: filled to [value], from 0 to
/// 1, or a short piece sliding along it when [value] is null and the end
/// isn't known. With Reduce motion on, that piece stays still.
class DesktopProgressBar extends StatefulWidget {
  const DesktopProgressBar({
    super.key,
    required this.value,
    this.height = 4,
    this.semanticLabel,
    this.semanticValue,
  });

  final double? value;
  final double height;

  /// What a screen reader calls the bar, and how far it says it is.
  final String? semanticLabel, semanticValue;

  /// How long the sliding piece takes to cross the bar.
  static const sweep = Duration(milliseconds: 1400);

  /// How much of the bar the sliding piece covers.
  static const pieceFraction = .3;

  @override
  State<DesktopProgressBar> createState() => _DesktopProgressBarState();
}

class _DesktopProgressBarState extends State<DesktopProgressBar>
    with SingleTickerProviderStateMixin {
  late final _sweep = AnimationController(
    vsync: this,
    duration: DesktopProgressBar.sweep,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animate();
  }

  @override
  void didUpdateWidget(DesktopProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _animate();
  }

  void _animate() {
    final moving =
        widget.value == null && !MediaQuery.disableAnimationsOf(context);
    if (moving && !_sweep.isAnimating) {
      _sweep.repeat();
    } else if (!moving && _sweep.isAnimating) {
      _sweep.stop();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final radius = BorderRadius.circular(widget.height / 2);
    final value = widget.value;
    return Semantics(
      label: widget.semanticLabel,
      value: widget.semanticValue,
      child: SizedBox(
        height: widget.height,
        child: DecoratedBox(
          decoration: roundedDecoration(radius, color: colors.hairline),
          child: LayoutBuilder(
            builder: (context, box) {
              Widget piece(double width) => SizedBox(
                key: const ValueKey('progress fill'),
                width: width,
                height: widget.height,
                child: DecoratedBox(
                  decoration: roundedDecoration(radius, color: colors.primary),
                ),
              );
              if (value != null) {
                return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: piece(box.maxWidth * value.clamp(0, 1)),
                );
              }
              final width = box.maxWidth * DesktopProgressBar.pieceFraction;
              final still = MediaQuery.disableAnimationsOf(context);
              return ClipRSuperellipse(
                borderRadius: radius,
                child: AnimatedBuilder(
                  animation: _sweep,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(
                      still ? 0 : (box.maxWidth + width) * _sweep.value - width,
                      0,
                    ),
                    child: child,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: piece(width),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
