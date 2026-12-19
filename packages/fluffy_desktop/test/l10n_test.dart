import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

const notes = AppId('notes');
const settings = AppId('settings');

class Apps implements ApplicationProvider {
  @override
  Iterable<Application> applications = const [
    Application(notes, 'Notes'),
    Application(settings, 'Settings'),
  ];
  late DesktopController controller;
  late DesktopPreferences preferences;
  final draft = TextEditingController();
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async =>
      app == settings
      ? WindowSurface(
          DesktopSettings(controller: controller, preferences: preferences),
          islands: true,
        )
      : WindowSurface(
          EditableText(
            controller: draft,
            focusNode: FocusNode(),
            style: const TextStyle(),
            cursorColor: const Color(0xff000000),
            backgroundCursorColor: const Color(0xff000000),
          ),
        );
}

void main() {
  late DesktopPreferences prefs;
  late DesktopController controller;
  late Apps apps;
  setUp(() {
    apps = Apps();
    controller = DesktopController(apps);
    prefs = DesktopPreferences();
    apps
      ..controller = controller
      ..preferences = prefs;
  });
  tearDown(() {
    controller.dispose();
    prefs.dispose();
    apps.draft.dispose();
  });

  Future<void> start(WidgetTester t) async {
    await t.pumpWidget(
      ListenableBuilder(
        listenable: prefs,
        builder: (context, _) => DesktopApp(
          language: prefs.language,
          home: FluffyDesktop(controller: controller, preferences: prefs),
        ),
      ),
    );
    await settleDock(t);
  }

  testWidgets('a new language shows at once, and every window stays', (
    t,
  ) async {
    final draft = controller.open(notes)!;
    controller.open(settings);
    await start(t);
    apps.draft.text = 'Half a thought';
    expect(find.text('Language'), findsOneWidget);
    expect(findTooltip('Launcher'), findsOneWidget);

    prefs.language = 'vi';
    await t.pumpAndSettle();

    expect(find.text('Ngôn ngữ'), findsOneWidget, reason: 'Settings');
    expect(findTooltip('Trình khởi chạy'), findsOneWidget, reason: 'the dock');
    expect(DesktopAccent.mint.label, 'Xanh bạc hà', reason: 'enum labels');
    expect(find.text('Language'), findsNothing);
    expect(controller.getWindow(draft), isNotNull);
    expect(apps.draft.text, 'Half a thought');

    prefs.language = 'system';
    await t.pumpAndSettle();
    expect(
      find.text('Language'),
      findsOneWidget,
      reason: 'tests run in English',
    );
  });

  testWidgets('Settings picks the language among those shipped', (t) async {
    controller.open(settings);
    await start(t);
    expect(find.text('System'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    await t.tap(find.text('Tiếng Việt'));
    await t.pumpAndSettle();
    expect(prefs.language, 'vi');
    expect(find.text('Theo hệ thống'), findsOneWidget);
  });

  testWidgets(
    'Settings keeps its page and finds English words in any language',
    (t) async {
      controller.open(settings);
      await start(t);
      await t.tap(find.text('Dock & windows'));
      await t.pumpAndSettle();
      expect(find.text('Dock edge'), findsOneWidget);

      prefs.language = 'vi';
      await t.pumpAndSettle();
      expect(find.text('Cạnh đặt dock'), findsOneWidget, reason: 'same page');
      expect(find.text('Dock và cửa sổ'), findsWidgets);

      await t.enterText(find.byType(EditableText).last, 'dark');
      await t.pumpAndSettle();
      expect(find.text('Chủ đề'), findsOneWidget);
      await t.enterText(find.byType(EditableText).last, 'tối');
      await t.pumpAndSettle();
      expect(find.text('Chủ đề'), findsOneWidget);
      prefs.language = 'system';
      await t.pumpAndSettle();
    },
  );

  testWidgets('labels of data from the lower packages follow the language', (
    t,
  ) async {
    await start(t);
    expect(DesktopCommand.close.label, 'Close window');
    expect(ShortcutProfile.navigation.label, 'Navigation');
    expect(DockEdge.left.label, 'Left');
    expect(
      (level: 80, power: PowerSource.usb).description,
      'Charging over USB',
    );
    expect(notificationAgeLabel((unit: AgeUnit.minutes, amount: 4)), '4 min');
    expect(FileShortcuts.newTab.label, 'New tab');
    expect(FileShortcuts.all.title, 'Files');
    expect(
      const TakenChord(AppOwner(FileShortcuts.all, FileShortcuts.filter))
          .message(),
      'Already used by Files: Filter this folder',
    );
    expect(
      const TakenChord(AppOwner(FileShortcuts.all, FileShortcuts.filter))
          .message(within: FileShortcuts.all),
      'Already used by Filter this folder',
    );

    prefs.language = 'vi';
    await t.pumpAndSettle();
    expect(DesktopCommand.close.label, 'Đóng cửa sổ');
    expect(ShortcutProfile.navigation.label, 'Điều hướng');
    expect(DockEdge.left.label, 'Trái');
    expect((level: 80, power: PowerSource.usb).description, 'Đang sạc qua USB');
    expect(notificationAgeLabel((unit: AgeUnit.minutes, amount: 4)), '4 phút');
    expect(FileShortcuts.newTab.label, 'Thẻ mới');
    expect(FileShortcuts.all.title, 'Tệp');
    expect(const ReservedChord().message(), contains('Phím tắt'));
    prefs.language = 'system';
    await t.pumpAndSettle();
  });

  testWidgets('in a host whose language the desktop has but doesn\'t offer, '
      'such as Ferret in German, labels outside widgets speak it too', (
    t,
  ) async {
    await t.pumpWidget(
      DesktopApp(
        home: Builder(
          builder: (context) => Localizations.override(
            context: context,
            locale: const Locale('de'),
            child: FluffyDesktop(controller: controller, preferences: prefs),
          ),
        ),
      ),
    );
    await settleDock(t);
    expect(desktopL10n().settingsAppearance, 'Darstellung');
    expect(
      DockBehavior.hide.label,
      'Ausblenden, bis der Zeiger den Rand erreicht',
    );
    expect(
      desktopL10n().settingsResetPage(desktopL10n().settingsAppearance),
      'Darstellung zurücksetzen',
    );
  });
}
