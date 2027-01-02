import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_shell/fluffy_shell.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

void main() {
  late MemoryNotifications notifications;
  late MemorySystemStatus system;

  setUp(() {
    notifications = MemoryNotifications(source: 'Pixel 9', doNotDisturb: false);
    system = MemorySystemStatus(battery: (level: 82, power: PowerSource.usb));
  });
  tearDown(() {
    notifications.dispose();
    system.dispose();
  });

  /// A host without a window manager, as Ferret shows a phone's
  /// notifications.
  Future<List<DesktopNotification>> show(
    WidgetTester t, {
    String language = 'en',
    MediaProvider? media,
    SoundOutput? sound,
    bool settle = true,
  }) async {
    final opened = <DesktopNotification>[];
    await t.pumpWidget(
      DesktopApp(
        language: language,
        localizationsDelegates: shellLocalizationsDelegates,
        home: NotificationPanel(
          notifications: notifications,
          system: system,
          sound: sound,
          media: media,
          appIcon: (app, size) => SizedBox.square(
            key: ValueKey('icon ${app.value}'),
            dimension: size,
          ),
          appTitle: (app) => app.value == 'chat' ? 'Chat' : null,
          onOpen: opened.add,
          onClose: () {},
        ),
      ),
    );
    if (settle) {
      await t.pumpAndSettle();
    } else {
      await t.pump(const Duration(milliseconds: 300));
    }
    return opened;
  }

  DesktopNotification message(
    String id,
    String app, {
    String? appName,
    String body = 'Lunch at noon?',
    String? replyHint,
    bool ongoing = false,
    NotificationProgress? progress,
  }) => DesktopNotification(
    id: NotificationId(id),
    app: AppId(app),
    appName: appName,
    time: DateTime.now(),
    lines: [(title: 'Linh', body: body)],
    replyHint: replyHint,
    ongoing: ongoing,
    progress: progress,
  );

  testWidgets('lists the host\'s notifications with their apps\' names and '
      'icons, and opens one', (t) async {
    notifications
      ..post(message('1', 'chat'))
      ..post(message('2', 'mail', appName: 'Mail'));
    final opened = await show(t);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Mail'), findsOneWidget, reason: 'the name it carries');
    expect(
      t.getSize(find.byKey(const ValueKey('icon chat'))),
      const Size(20, 20),
    );
    expect(find.text('Lunch at noon?'), findsNWidgets(2));
    await t.tap(find.text('Chat'));
    expect(opened.single.id, const NotificationId('1'));
  });

  testWidgets('shows Do Not Disturb for the device and its battery, in the '
      'language on screen', (t) async {
    await show(t, language: 'vi');
    expect(find.text('Không có thông báo'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
    // One row: Do Not Disturb, a square to click, and the battery's.
    final quiet = find.byKey(const ValueKey('do not disturb'));
    final battery = find.byKey(const ValueKey('battery'));
    expect(t.getRect(quiet).top, t.getRect(battery).top);
    expect(t.getSize(quiet).height, 52);
    expect(t.getSize(battery), const Size(52, 52), reason: 'a square');
    await t.tap(quiet);
    await t.pumpAndSettle();
    expect(notifications.doNotDisturb, isTrue);
  });

  testWidgets('an app\'s notifications stack behind its newest, where it '
      'is in the list, and open all and stack again', (t) async {
    notifications
      ..post(message('1', 'chat', body: 'First'))
      ..post(message('2', 'mail', appName: 'Mail', body: 'Invoice'))
      ..post(message('3', 'chat', body: 'Second'))
      ..post(message('4', 'chat', body: 'Third'));
    await show(t);

    expect(find.text('Third'), findsOne);
    expect(find.text('Second'), findsNothing);
    expect(find.text('First'), findsNothing);
    expect(find.text('Invoice'), findsOne);
    final more = find.text('2 more from Chat');
    expect(more, findsOne);
    // Chat's stack where its newest is: above Mail's.
    expect(
      t.getTopLeft(more).dy,
      lessThan(t.getTopLeft(find.text('Invoice')).dy),
    );

    await t.tap(more);
    await t.pumpAndSettle();
    expect(find.text('Second'), findsOne);
    expect(find.text('First'), findsOne);
    expect(more, findsNothing);
    expect(
      t.getTopLeft(find.text('Show less')).dy,
      greaterThan(t.getTopLeft(find.text('First')).dy),
      reason: 'under the last of them',
    );

    await t.tap(find.text('Show less'));
    await t.pumpAndSettle();
    expect(find.text('First'), findsNothing);
    expect(more, findsOne);

    // One left: no stack.
    notifications
      ..dismiss(const NotificationId('4'))
      ..dismiss(const NotificationId('3'));
    await t.pumpAndSettle();
    expect(find.text('First'), findsOne);
    expect(find.textContaining('more from'), findsNothing);
  });

  testWidgets('a reply being typed stays in sight when a newer notification '
      'from its app stacks the others', (t) async {
    notifications.post(message('1', 'chat', body: 'First', replyHint: 'Reply'));
    await show(t);
    await t.enterText(find.byType(EditableText), 'On my way');
    await t.pump();

    notifications.post(message('2', 'chat', body: 'Second'));
    await t.pumpAndSettle();
    expect(find.text('Second'), findsOne);
    expect(find.text('First'), findsOne);
    expect(find.text('On my way'), findsOne);
    expect(find.textContaining('more from'), findsNothing);
  });

  testWidgets('ongoing notifications sit apart at the top, with their '
      'progress, and can\'t be dismissed', (t) async {
    notifications
      ..post(
        message(
          'download',
          'files',
          appName: 'Files',
          body: 'Photos.zip',
          ongoing: true,
          progress: const NotificationProgress(current: 1, max: 4),
        ),
      )
      ..post(message('1', 'chat', body: 'Hi'));
    await show(t);

    final heading = find.text('Ongoing');
    expect(heading, findsOneWidget);
    expect(
      t.getTopLeft(heading).dy,
      lessThan(t.getTopLeft(find.text('Photos.zip')).dy),
    );
    expect(
      t.getTopLeft(find.text('Photos.zip')).dy,
      lessThan(t.getTopLeft(find.text('Hi')).dy),
      reason: 'above the news, though it is older',
    );
    expect(
      find.bySemanticsLabel('Dismiss'),
      findsOneWidget,
      reason: 'only the message has one',
    );

    final bar = find.byKey(const ValueKey('notification progress'));
    final fill = find.descendant(
      of: bar,
      matching: find.byKey(const ValueKey('progress fill')),
    );
    expect(t.getSize(bar).height, 4);
    expect(t.getSize(fill).width, closeTo(t.getSize(bar).width / 4, .5));
    // Even padding: the bar spans the card less its 12 a side.
    final card = find
        .ancestor(of: bar, matching: find.byType(DesktopButton))
        .first;
    expect(t.getTopLeft(bar).dx - t.getTopLeft(card).dx, 12);
    expect(t.getTopRight(card).dx - t.getTopRight(bar).dx, 12);
    expect(find.bySemanticsLabel(RegExp('25% done')), findsOneWidget);
  });

  testWidgets('Clear all leaves the ongoing ones, and shows only when there '
      'is news', (t) async {
    notifications.post(
      message(
        'nav',
        'maps',
        body: 'Turn left',
        ongoing: true,
        progress: const NotificationProgress.indeterminate(),
      ),
    );
    // The bar of work with no known end keeps moving.
    await show(t, settle: false);
    expect(find.text('Clear all'), findsNothing);
    expect(find.text('No notifications'), findsNothing);
    final bar = find.byKey(const ValueKey('notification progress'));
    expect(
      t
          .getSize(
            find.descendant(
              of: bar,
              matching: find.byKey(const ValueKey('progress fill')),
            ),
          )
          .width,
      closeTo(t.getSize(bar).width * DesktopProgressBar.pieceFraction, .5),
    );
    notifications.dismiss(const NotificationId('nav'));
    await t.pump();
    expect(find.text('Turn left'), findsOneWidget, reason: 'not dismissable');

    notifications.post(message('1', 'chat', body: 'Hi'));
    await t.pump();
    await t.tap(find.text('Clear all'));
    await t.pump();
    expect(find.text('Hi'), findsNothing);
    expect(find.text('Turn left'), findsOneWidget);
    expect(find.text('Clear all'), findsNothing);
  });

  testWidgets('what plays shows at the top, from the panel\'s provider or '
      'the desktop\'s scope', (t) async {
    final media = MemoryMedia(
      nowPlaying: DesktopMedia(
        app: const AppId('music'),
        appName: 'Music',
        title: 'Song',
        artist: 'Band',
        playing: false,
      ),
    );
    addTearDown(media.dispose);
    notifications.post(
      message('nav', 'maps', body: 'Turn left', ongoing: true),
    );
    await show(t, media: media);
    expect(
      t.getTopLeft(find.text('Song')).dy,
      lessThan(t.getTopLeft(find.text('Ongoing')).dy),
    );

    media.nowPlaying = null;
    notifications.remove(const NotificationId('nav'));
    await t.pump();
    expect(find.text('Song'), findsNothing);
    expect(find.text('No notifications'), findsOneWidget);

    media.nowPlaying = DesktopMedia(
      app: const AppId('music'),
      title: 'Song',
      playing: false,
    );
    await t.pumpWidget(
      DesktopApp(
        localizationsDelegates: shellLocalizationsDelegates,
        home: DesktopMediaScope(
          media: media,
          child: NotificationPanel(
            notifications: notifications,
            appIcon: (app, size) => SizedBox.square(dimension: size),
            onOpen: (_) {},
            onClose: () {},
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('Song'), findsOneWidget);
    expect(find.text('No notifications'), findsNothing);
  });

  testWidgets('the device\'s sound: the speaker plays it here or leaves it '
      'there, and the slider sets its volume', (t) async {
    await show(t);
    expect(find.byKey(const ValueKey('sound')), findsNothing);

    final sound = MemorySound(volume: .5);
    addTearDown(sound.dispose);
    await show(t, sound: sound);
    final speaker = find.bySemanticsLabel('Play sound here');
    expect(speaker, findsOne);
    await t.tap(speaker);
    await t.pump();
    expect(sound.playsHere, isFalse);
    expect(find.byIcon(LucideIcons.volumeX), findsOne);

    final slider = find.byType(FluffySlider);
    await t.tapAt(t.getTopRight(slider) - const Offset(2, -8));
    await t.pump();
    expect(sound.volume, greaterThan(.9));
  });

  testWidgets('the speaker mutes sound that always plays here', (t) async {
    final sound = _Muted();
    addTearDown(sound.dispose);
    await show(t, sound: sound);
    final speaker = find.bySemanticsLabel('Mute');
    expect(find.byIcon(LucideIcons.volume2), findsOne);
    await t.tap(speaker);
    await t.pump();
    expect(sound.muted, isTrue);
    expect(find.byIcon(LucideIcons.volumeX), findsOne);
    await t.tap(speaker);
    await t.pump();
    expect(sound.volume, .5);
    expect(find.byIcon(LucideIcons.volume2), findsOne);
  });

  testWidgets('a device with a list of outputs opens it while there are some', (
    t,
  ) async {
    final sound = _Routed();
    addTearDown(sound.dispose);
    await show(t, sound: sound);
    final choose = find.bySemanticsLabel('Choose where sound plays');
    expect(choose, findsNothing);
    final row = t.getRect(find.byKey(const ValueKey('sound')));

    sound.plugIn();
    await t.pump();
    await t.tap(choose);
    expect(sound.opened, 1);
    expect(t.getRect(find.byKey(const ValueKey('sound'))), row);
    // As far from its end as the speaker is from its start.
    expect(
      row.right - t.getRect(choose).right,
      t.getRect(find.bySemanticsLabel('Play sound here')).left - row.left,
    );
  });
}

class _Routed extends MemorySound implements RoutedSound {
  int opened = 0;
  bool _choice = false;

  void plugIn() {
    _choice = true;
    notifyListeners();
  }

  @override
  VoidCallback? get chooseOutput => _choice ? () => opened++ : null;
}

class _Muted extends MemorySound implements MutableSound {
  _Muted() : super(volume: .5, playsHere: null);

  @override
  bool get muted => volume == 0;

  @override
  void setMuted(bool muted) => setVolume(muted ? 0 : .5);
}
