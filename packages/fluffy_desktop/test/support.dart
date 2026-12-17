import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Like find.byTooltip, for the kit's tooltips.
Finder findTooltip(String message) => find.byWidgetPredicate(
  (widget) => widget is FluffyTooltip && widget.message == message,
  description: 'FluffyTooltip "$message"',
);

/// Lets the dock settle: it checks for covering windows after a frame, and
/// floats back a moment after nothing covers it.
Future<void> settleDock(WidgetTester t) async {
  await t.pump();
  await t.pump(const Duration(milliseconds: 200));
  await t.pumpAndSettle();
}
