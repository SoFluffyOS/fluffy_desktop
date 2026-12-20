import 'dart:convert';
import 'dart:typed_data';

import 'package:fluffy_desktop/fluffy_desktop.dart' show WindowSwitcher;
import 'package:flutter_test/flutter_test.dart';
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

/// Lets the dock settle: it checks for covering windows after a frame, and
/// floats back a moment after nothing covers it.
Future<void> settleDock(WidgetTester t) async {
  await t.pump();
  await t.pump(const Duration(milliseconds: 200));
  await t.pumpAndSettle();
}

/// A picture one pixel across, as a PNG file holds it.
final onePixelPng = Uint8List.fromList(
  base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
  ),
);

/// Lets work that waits on the engine, such as reading a picture's size,
/// finish.
Future<void> settleEngine(WidgetTester t) async {
  await t.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await t.pumpAndSettle();
}

/// Opens the submenu [label] of an open menu, as a tap does.
Future<void> openSubmenu(WidgetTester t, String label) async {
  await t.tap(find.text(label).last);
  await t.pumpAndSettle();
}

/// The window switcher, while it shows.
final switcher = find.byWidgetPredicate(
  (widget) => widget is WindowSwitcher,
  description: 'the window switcher',
);
