import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const apps = [
    Application(AppId('maps'), 'Maps'),
    Application(AppId('mail'), 'Mail'),
    Application(AppId('chat'), 'Chat'),
    Application(AppId('setup'), 'Setup', listed: false),
  ];

  /// A host without a window manager, as Ferret lists a phone's apps and
  /// its open tasks.
  Future<(List<AppId>, List<int>)> show(WidgetTester t) async {
    final launched = <AppId>[];
    final selected = <int>[];
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: LauncherPanel(
          child: AppLauncher<int>(
            apps: apps,
            windows: [
              LauncherWindow(id: 7, app: apps.first, label: 'Maps — Hanoi'),
            ],
            recent: const [AppId('maps'), AppId('chat')],
            appIcon: (app, size) => SizedBox.square(dimension: size),
            onLaunch: launched.add,
            onSelectWindow: selected.add,
            isPinned: (app) => app.id == const AppId('mail'),
            shortcut: 'Alt + Space',
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    return (launched, selected);
  }

  testWidgets('lists open windows, recent apps that aren\'t open and every '
      'listed app, by name', (t) async {
    final (launched, selected) = await show(t);
    expect(find.text('Open windows'), findsOneWidget);
    expect(find.text('Maps — Hanoi'), findsOneWidget);
    expect(find.text('Recent'), findsOneWidget);
    expect(find.text('Setup'), findsNothing, reason: 'not listed');
    expect(find.text('3 apps'), findsOneWidget);
    expect(
      t.widget<ShortcutCaps>(find.byType(ShortcutCaps)).label,
      'Alt + Space',
    );

    await t.tap(find.text('Maps — Hanoi'));
    expect(selected, [7]);
    // Chat shows under Recent and All apps; Mail only under All apps.
    await t.tap(find.text('Mail'));
    expect(launched, [const AppId('mail')]);
  });

  testWidgets('typing filters, and Enter opens the first match', (t) async {
    final (launched, _) = await show(t);
    await t.enterText(find.byType(EditableText), 'ma');
    await t.pump();
    expect(find.text('Search results'), findsOneWidget);
    expect(find.text('2 apps'), findsOneWidget);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(launched, [const AppId('mail')], reason: 'Mail sorts before Maps');
  });
}
