import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Like find.byTooltip, for the kit's tooltips.
/// A control's tooltip may add its keys after its name, as in "Launcher
/// (Ctrl+Shift+L)": [message] finds it either way.
Finder findTooltip(String message) => find.byWidgetPredicate(
  (widget) =>
      widget is FluffyTooltip &&
      (widget.message == message || widget.message.startsWith('$message (')),
  description: 'FluffyTooltip "$message"',
);

/// A file or folder in a Files window, by its name.
/// Matches the widget, since background windows leave the semantics tree.
Finder fileItem(String name) => find.byWidgetPredicate(
  (widget) =>
      widget is Semantics &&
      (widget.properties.label?.startsWith('$name, ') ?? false),
  description: 'file item "$name"',
);
