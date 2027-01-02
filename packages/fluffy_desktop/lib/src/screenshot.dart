part of '../fluffy_desktop.dart';

/// The desktop in one layer, for a picture of it, with a short flash over it
/// when one was taken. The flash isn't in the picture.
class _Pictured extends StatelessWidget {
  const _Pictured({required this.shell, required this.child});

  final _DesktopState shell;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (shell.widget.onScreenshot == null) return child;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(key: shell._whole, child: child),
        if (!MediaQuery.disableAnimationsOf(context))
          IgnorePointer(
            child: ValueListenableBuilder(
              valueListenable: shell._flashes,
              builder: (context, taken, _) => taken == 0
                  ? const SizedBox.shrink()
                  : TweenAnimationBuilder(
                      key: ValueKey(taken),
                      tween: Tween(begin: .6, end: .0),
                      duration: const Duration(milliseconds: 200),
                      builder: (context, light, _) => ColoredBox(
                        color: FluffyColors.white.withValues(alpha: light),
                      ),
                    ),
            ),
          ),
      ],
    );
  }
}
