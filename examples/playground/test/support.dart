import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Like find.byTooltip, for the kit's tooltips.
Finder findTooltip(String message) => find.byWidgetPredicate(
  (widget) => widget is FluffyTooltip && widget.message == message,
  description: 'FluffyTooltip "$message"',
);
