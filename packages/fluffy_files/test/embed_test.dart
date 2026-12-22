import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_files/fluffy_files.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'memory_source.dart';

/// Files in an app of its own: no desktop, no windows and none of the
/// optional scopes.
void main() {
  testWidgets('a plain app needs only a theme and a workspace', (t) async {
    final phone = MemorySource(
      'Phone',
      tree: {'Trips': <String, Object>{}, 'notes.txt': 'hello'},
    );
    final workspace = FileWorkspace(sources: [phone]);
    addTearDown(workspace.dispose);
    await t.pumpWidget(
      WidgetsApp(
        color: const Color(0xFF000000),
        builder: (context, child) =>
            FluffyTheme(data: const DesktopStyle().theme, child: child!),
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
        home: DesktopFileBrowser(workspace: workspace),
      ),
    );
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.bySemanticsLabel(RegExp('^Trips,')), findsOneWidget);

    // The item menu opens, without the action only a desktop offers.
    await t.longPress(find.bySemanticsLabel(RegExp('^notes.txt,')));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.text('Set as wallpaper'), findsNothing);
  });
}
