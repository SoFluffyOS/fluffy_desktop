import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The kit's [DialogCard] for a desktop that can be very small. The title
/// and [actions] scroll with the content, so each stays reachable in a short
/// window or with large print. Open it with [DialogCard.show].
class DesktopDialog extends StatelessWidget {
  const DesktopDialog({
    super.key,
    this.title,
    required this.child,
    required this.actions,
    this.maxWidth,
  });

  final String? title;
  final Widget child;
  final Widget actions;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) => DialogCard(
    maxWidth: maxWidth,
    content: SingleChildScrollView(
      primary: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Semantics(
              header: true,
              child: Text(
                title!,
                style: context.fluffyTheme.typography.headline6,
              ),
            ),
            const SizedBox(height: 12),
          ],
          child,
          const SizedBox(height: 16),
          actions,
        ],
      ),
    ),
  );
}
