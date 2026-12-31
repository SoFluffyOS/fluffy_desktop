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
  Future<(List<AppId>, List<int>)> show(
    WidgetTester t, {
    List<Application> apps = apps,
    void Function(Application app)? onMenu,
    LauncherSection? section,
  }) async {
    final launched = <AppId>[];
    final selected = <int>[];
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: LauncherPanel(
          child: AppLauncher<int>(
            apps: apps,
            windows: [
              if (apps.first.id == const AppId('maps'))
                LauncherWindow(id: 7, app: apps.first, label: 'Maps — Hanoi'),
            ],
            recent: const [AppId('maps'), AppId('chat')],
            appIcon: (app, size) => SizedBox.square(dimension: size),
            onLaunch: launched.add,
            onSelectWindow: selected.add,
            isPinned: (app) => app.id == const AppId('mail'),
            onAppMenu: switch (onMenu) {
              final onMenu? => (_, app, _) => onMenu(app),
              null => null,
            },
            shortcut: 'Alt + Space',
            section: section,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    return (launched, selected);
  }

  testWidgets('a name is found without its accents, and one that has them as '
      'typed comes first', (t) async {
    const sandals = AppId('sandals'), depot = AppId('depot');
    final (launched, _) = await show(
      t,
      apps: const [
        Application(depot, 'Dep Depot'),
        Application(sandals, 'Dép Lào'),
        Application(AppId('chat'), 'Chat'),
      ],
    );
    final field = find.byType(EditableText);
    await t.enterText(field, 'dep lao');
    await t.pump();
    expect(find.text('Dép Lào'), findsOneWidget);
    expect(find.text('Dep Depot'), findsNothing);

    await t.enterText(field, 'dép');
    await t.pump();
    expect(find.text('Dep Depot'), findsOneWidget);
    await t.testTextInput.receiveAction(TextInputAction.search);
    await t.enterText(field, 'dep');
    await t.testTextInput.receiveAction(TextInputAction.search);
    expect(launched, [sandals, depot]);
  });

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

  testWidgets('a screen reader meets each app once, with its name, whether '
      'it is pinned and its menu on the one control', (t) async {
    final handle = t.ensureSemantics();
    final menus = <String>[];
    final (launched, _) = await show(t, onMenu: (app) => menus.add(app.title));

    // What a screen reader stops on: the nodes not folded into another.
    final mail = find.semantics.byPredicate(
      (node) =>
          !node.isMergedIntoParent && node.getSemanticsData().label == 'Mail',
    );
    expect(mail, findsOne);
    expect(
      t.getSemantics(find.text('Mail')),
      isSemantics(
        label: 'Mail',
        hint: 'Pinned to dock',
        isButton: true,
        hasTapAction: true,
        hasLongPressAction: true,
        hasFocusAction: true,
      ),
    );

    t.semantics.longPress(mail);
    expect(menus, ['Mail']);
    t.semantics.tap(mail);
    await t.pumpAndSettle();
    expect(launched, [const AppId('mail')]);
    handle.dispose();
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

  testWidgets('while searching, Left and Right move through the results; '
      'with Shift they edit the search', (t) async {
    final (launched, _) = await show(t);
    await t.enterText(find.byType(EditableText), 'ma');
    await t.pump();
    await t.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await t.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await t.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await t.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await t.pump();
    final search = t.widget<EditableText>(find.byType(EditableText));
    expect(
      search.controller.selection,
      const TextSelection(baseOffset: 2, extentOffset: 1),
    );
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(launched, [const AppId('maps')]);
  });

  testWidgets('a name that starts with the search comes before one that '
      'only holds it', (t) async {
    final (launched, _) = await show(
      t,
      apps: const [
        Application(AppId('settings'), 'Desktop settings'),
        Application(AppId('gmail'), 'Gmail'),
        Application(AppId('maps'), 'Google Maps'),
        Application(AppId('messages'), 'Messages'),
      ],
    );
    double left(String name) => t.getTopLeft(find.text(name).last).dx;
    await t.enterText(find.byType(EditableText), 'g');
    await t.pump();
    expect(left('Gmail'), lessThan(left('Google Maps')));
    expect(left('Google Maps'), lessThan(left('Desktop settings')));
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(launched, [const AppId('gmail')]);

    await t.enterText(find.byType(EditableText), 'm');
    await t.pump();
    expect(
      left('Messages'),
      lessThan(left('Google Maps')),
      reason: 'a word of Google Maps starts with m, after a whole name',
    );
    expect(left('Google Maps'), lessThan(left('Gmail')));
  });

  testWidgets('another name for an app finds it too, after the apps whose '
      'names match', (t) async {
    final (launched, _) = await show(
      t,
      apps: [
        Application(
          const AppId('gimp'),
          'GNU Image Manipulation Program',
          keywordsOf: () => const ['gimp-3.0', 'Photo Editor'],
        ),
        Application(
          const AppId('paint'),
          'Paint',
          keywordsOf: () => const ['mspaint.exe'],
        ),
        const Application(AppId('edit'), 'Text Editor'),
        Application(
          const AppId('hidden'),
          'Helper',
          listed: false,
          keywordsOf: () => const ['gimp-helper'],
        ),
      ],
    );
    Future<void> search(String text) async {
      await t.enterText(find.byType(EditableText), text);
      await t.pump();
    }

    await search('GIMP');
    expect(find.text('1 app'), findsOne);
    await t.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(launched, [const AppId('gimp')]);

    await search('editor');
    expect(
      t.getTopLeft(find.text('Text Editor')).dx,
      lessThan(t.getTopLeft(find.text('GNU Image Manipulation Program')).dx),
    );
    await search('mspaint.exe');
    expect(find.text('Paint'), findsOne);
    for (final part in ['exe', 'hoto']) {
      await search(part);
      expect(
        find.text('No matching apps'),
        findsOne,
        reason: '"$part" starts no word of theirs',
      );
    }
  });

  testWidgets('apps with one name say where each comes from, and the icons '
      'stay level', (t) async {
    final launched = await show(
      t,
      apps: const [
        Application(AppId('phone'), 'Lumide', source: 'Android'),
        Application(AppId('windows'), 'lumide', source: 'Windows'),
        Application(AppId('chat'), 'Chat', source: 'Android'),
        // Two of one place: its name wouldn't tell them apart.
        Application(AppId('a'), 'Twin', source: 'Linux'),
        Application(AppId('b'), 'Twin', source: 'Linux'),
      ],
    );
    expect(launched.$1, isEmpty);
    expect(find.text('Android'), findsOne);
    expect(find.text('Windows'), findsOne);
    expect(find.text('Linux'), findsNothing);
    expect(
      t.getTopLeft(find.text('Windows')).dy,
      greaterThan(t.getBottomLeft(find.text('lumide')).dy - 1),
    );
    double icon(String id) => t
        .getTopLeft(
          find
              .descendant(
                of: find.byWidgetPredicate(
                  (w) => w is MergeSemantics && w.key == ValueKey(id),
                ),
                matching: find.byWidgetPredicate(
                  (w) => w is SizedBox && w.width == 44 && w.height == 44,
                ),
              )
              .first,
        )
        .dy;
    expect(icon('windows'), icon('phone'));
    expect(icon('windows'), icon('a'));

    // Searching leaves one of them, which still says where it's from.
    await t.enterText(find.byType(EditableText), 'lumide');
    await t.pump();
    expect(find.text('Windows'), findsOne);
  });

  testWidgets('the host\'s own row sits on top, each app with its ✕, and '
      'goes while searching', (t) async {
    final log = <String>[];
    await show(
      t,
      section: LauncherSection(
        title: 'On Pixel 7',
        items: [
          LauncherItem(
            app: const AppId('maps'),
            label: 'Maps',
            onPressed: () => log.add('move maps'),
            onClose: () => log.add('close maps'),
            closeLabel: 'Close Maps',
          ),
        ],
      ),
    );

    expect(find.text('On Pixel 7'), findsOne);
    expect(
      t.getTopLeft(find.text('On Pixel 7')).dy,
      lessThan(t.getTopLeft(find.text('Open windows')).dy),
    );
    await t.tap(find.bySemanticsLabel('Close Maps'));
    await t.tap(find.text('Maps').first);
    expect(log, ['close maps', 'move maps']);

    await t.enterText(find.byType(EditableText), 'ma');
    await t.pumpAndSettle();
    expect(find.text('On Pixel 7'), findsNothing);
  });
}
