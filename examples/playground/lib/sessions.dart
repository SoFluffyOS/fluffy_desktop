import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'files.dart';
import 'viewer.dart';

const notes = AppId('notes');
const files = AppId('files');
const viewer = AppId('viewer');
const settings = AppId('settings');

// Apps on the simulated phone. They have no desktop window of their own.
const messages = AppId('messages');
const mail = AppId('mail');
const bank = AppId('bank');

/// Everything mutable belongs to a single host. The two desktops deliberately
/// share some catalog IDs and start numbering their windows at one.
sealed class DemoSession implements ApplicationProvider {
  DemoSession(this.preferences, this.fileSystem);

  final DesktopPreferences preferences;
  final SampleFiles fileSystem;
  late final fileWorkspace = FileWorkspace(sources: [fileSystem]);
  late final desktop = DesktopController(this, store: MemoryLayoutStore());

  String get name;
  void start();

  /// Each host raises its own notifications.
  MemoryNotifications get notifications;

  /// Null for a host without a battery to report.
  SystemStatus? get system => null;

  void dispose() {
    desktop.dispose();
    preferences.dispose();
    notifications.dispose();
    fileWorkspace.dispose();
  }

  Widget icon(AppId id, double size) {
    final (glyph, color) = switch (id) {
      files => (LucideIcons.folder, 0xffe49325),
      notes => (LucideIcons.notebookPen, 0xff118d83),
      viewer => (LucideIcons.smartphone, 0xff7955de),
      messages => (LucideIcons.messageCircle, 0xff1f9d55),
      mail => (LucideIcons.mail, 0xffd9483b),
      bank => (LucideIcons.landmark, 0xff1f6d9c),
      _ => (LucideIcons.settings, 0xff59657d),
    };
    return AppTile(glyph, Color(color), size: size);
  }

  WindowSurface settingsWindow() => WindowSurface(
    DesktopSettings(
      controller: desktop,
      preferences: preferences,
      allowNotifications: true,
      // Two sessions share one app root, which follows the system's
      // language.
      allowLanguage: false,
    ),
    islands: true,
  );
}

final class LocalSession extends DemoSession {
  LocalSession()
    : super(
        DesktopPreferences(accent: DesktopAccent.mint),
        SampleFiles.local(),
      );
  @override
  String get name => 'Otter';

  /// A local notification. This host has no Do Not Disturb or battery, so the
  /// panel leaves them out.
  @override
  late final notifications = MemoryNotifications()
    ..post(
      DesktopNotification(
        id: const NotificationId('drafts'),
        app: notes,
        time: DateTime.now(),
        lines: const [
          (
            title: 'Drafts stay on this desktop',
            body: 'Notes keeps them in memory until you close the window.',
          ),
        ],
      ),
    );

  @override
  Iterable<Application> get applications => const [
    Application(files, 'Files'),
    Application(notes, 'Notes', multiple: true),
    Application(settings, 'Settings'),
  ];

  String _nextText = '';
  @override
  void start() {
    if (desktop.workArea.width >= 840) {
      _nextText = 'A weekend by the sea\n\nSaturday\nMeet at the station café before the 08:40 train. Take the footpath along the shore and stop at the old market for lunch.\n\nSunday\nWalk to the lighthouse at low tide. Bring the camera and a warm layer for the ferry back.\n\nStill to do\n• Check the tide table\n• Pick up film for the camera\n• Share the packing list';
    }
    desktop.openWorkspace(notes, companion: files);
  }

  void _editCopy(String text) {
    _nextText = text;
    desktop.open(notes);
  }

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async {
    switch (app) {
      case files:
        return WindowSurface(
          DesktopFileBrowser(workspace: fileWorkspace, onEditCopy: _editCopy),
          islands: true,
        );
      case notes:
        final initial = _nextText;
        _nextText = '';
        return WindowSurface(
          DesktopTextEditor(
            initialText: initial,
            onNew: () => desktop.open(notes),
          ),
        );
      case settings:
        return settingsWindow();
      default:
        throw UnsupportedError(app.value);
    }
  }
}

enum DemoScenario { denied, failedList, failedLaunch }

final class PairedSession extends DemoSession {
  PairedSession()
    : super(
        DesktopPreferences(accent: DesktopAccent.violet),
        SampleFiles.paired(),
      );
  final _connectionLayout = MemoryLayoutStore();
  bool _failViewer = false;
  int _sent = 0;
  Timer? _setup;

  /// True while a reconnection is setting up the desktop.
  final connecting = ValueNotifier(false);

  static const _battery = (level: 82, power: PowerSource.usb);

  @override
  String get name => 'Ferret';

  @override
  final MemorySystemStatus system = MemorySystemStatus(battery: _battery);

  /// Simulated phone notifications. Opening one shows the phone viewer.
  @override
  late final notifications = _phoneNotifications();

  MemoryNotifications _phoneNotifications() {
    final inbox = MemoryNotifications(
      source: 'Pixel 9',
      doNotDisturb: false,
      onOpen: (_) => desktop.open(viewer),
      onAction: (item, action) {
        if (action == 'reply') desktop.open(viewer);
        notifications.dismiss(item.id);
      },
      onReply: (item, _) async => notifications.dismiss(item.id),
    );
    _samples(DateTime.now()).forEach(inbox.post);
    return inbox;
  }

  static List<DesktopNotification> _samples(DateTime now) => [
    DesktopNotification(
      id: const NotificationId('bank'),
      app: bank,
      appName: 'Bank',
      summary: 'simulated',
      time: now.subtract(const Duration(hours: 1)),
      lines: const [
        (title: 'Card payment approved', body: '12.40 at the station café'),
      ],
    ),
    DesktopNotification(
      id: const NotificationId('invoice'),
      app: mail,
      appName: 'Mail',
      summary: 'simulated',
      time: now.subtract(const Duration(minutes: 14)),
      lines: const [
        (title: 'Accounts payable', body: 'Invoice 2291 is ready to download.'),
      ],
      actions: const [
        NotificationAction('archive', 'Archive'),
        NotificationAction('reply', 'Reply'),
      ],
    ),
    DesktopNotification(
      id: const NotificationId('mai'),
      app: messages,
      appName: 'Messages',
      summary: '2 messages · simulated',
      time: now.subtract(const Duration(minutes: 2)),
      lines: const [
        (title: 'Mai', body: 'Still on for 7? I booked the table.'),
        (title: 'Mai', body: 'Send me the address when you can.'),
      ],
      replyHint: 'Reply to Mai',
    ),
  ];

  /// Post one more simulated message, as if the phone had just received it.
  void sendNotification() {
    _sent++;
    notifications.post(
      DesktopNotification(
        id: NotificationId('sam-$_sent'),
        app: messages,
        appName: 'Messages',
        summary: 'simulated',
        time: DateTime.now(),
        lines: const [(title: 'Sam', body: 'The ferry leaves at 18:10.')],
        replyHint: 'Reply to Sam',
      ),
    );
  }

  @override
  void dispose() {
    _setup?.cancel();
    connecting.dispose();
    system.dispose();
    super.dispose();
  }

  @override
  Iterable<Application> get applications => const [
    Application(files, 'Paired files'),
    Application(viewer, 'Phone viewer'),
    Application(settings, 'Settings'),
  ];

  @override
  void start() => desktop.openWorkspace(viewer, companion: files);

  /// Disconnect at once. Reconnect after a short simulated setup.
  void toggleConnection() {
    if (connecting.value) return;
    if (desktop.access == Access.available) {
      desktop.saveLayout(to: _connectionLayout);
      desktop.setAccess(Access.disconnected);
      system.battery = null;
      return;
    }
    connecting.value = true;
    _setup = Timer(setupTime, () {
      connecting.value = false;
      desktop.setAccess(Access.available);
      desktop.restoreLayout(from: _connectionLayout);
      system.battery = _battery;
    });
  }

  static const setupTime = Duration(milliseconds: 600);

  void simulate(DemoScenario scenario) {
    if (desktop.access != Access.available) return;
    final app = scenario == DemoScenario.failedLaunch ? viewer : files;
    final existing = desktop.windows.where((w) => w.app.id == app).firstOrNull;
    final previous = existing?.record.withVisibility(true);
    if (existing != null) desktop.close(existing.id);
    switch (scenario) {
      case DemoScenario.denied:
        fileSystem.failNext = const FileProblem(FileProblemKind.denied);
      case DemoScenario.failedList:
        fileSystem.failNext = StateError('Simulated list failure');
      case DemoScenario.failedLaunch:
        _failViewer = true;
    }
    desktop.open(app, layout: previous);
  }

  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async {
    switch (app) {
      case files:
        return WindowSurface(
          DesktopFileBrowser(workspace: fileWorkspace),
          islands: true,
        );
      case viewer:
        if (_failViewer) {
          _failViewer = false;
          throw StateError('Simulated viewer failure');
        }
        return WindowSurface(
          SimulatedPhone(onFiles: () => desktop.open(files)),
        );
      case settings:
        return settingsWindow();
      default:
        throw UnsupportedError(app.value);
    }
  }
}
