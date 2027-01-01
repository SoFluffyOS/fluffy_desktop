import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' show SemanticsAction, Tristate;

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

/// Every button a screen reader meets has a name and can be pressed. A
/// `Semantics(excludeSemantics: true)` around a button loses its press, unless
/// it has an `onTap` of its own. Needs `t.ensureSemantics()`.
void expectButtonsWork(String where) {
  final broken = <String>[];
  var buttons = 0;
  for (final node in find.semantics.byPredicate((node) => true).evaluate()) {
    final data = node.getSemanticsData();
    final flags = data.flagsCollection;
    if (!flags.isButton || flags.isHidden) continue;
    buttons++;
    final name = '${data.label}${data.tooltip}'.trim();
    if (name.isEmpty) broken.add('no name: ${node.rect}');
    if (flags.isEnabled != Tristate.isFalse &&
        !data.hasAction(SemanticsAction.tap)) {
      broken.add('no press: "$name"');
    }
  }
  expect(buttons, isPositive, reason: where);
  expect(broken, isEmpty, reason: where);
}
