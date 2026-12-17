import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'files.dart';
import 'viewer.dart';

const notes = AppId('notes');
const files = AppId('files');
const viewer = AppId('viewer');
const settings = AppId('settings');

/// Everything mutable belongs to a single host. The two desktops deliberately
/// share some catalog IDs and start numbering their windows at one.
sealed class DemoSession implements ApplicationProvider {
  DemoSession(this.preferences, this.fileSystem);

  final DesktopPreferences preferences;
  final SampleFiles fileSystem;
  late final desktop = DesktopController(this, store: MemoryLayoutStore());

  String get name;
  void start();

  void dispose() {
    desktop.dispose();
    preferences.dispose();
  }

  Widget icon(AppId id, double size) {
    final (glyph, color) = switch (id) {
      files => (LucideIcons.folder, 0xffe49325),
      notes => (LucideIcons.notebookPen, 0xff118d83),
      viewer => (LucideIcons.smartphone, 0xff7955de),
      _ => (LucideIcons.settings, 0xff59657d),
    };
    return AppTile(glyph, Color(color), size: size);
  }

  WindowSurface settingsWindow() => WindowSurface(
    DesktopSettings(controller: desktop, preferences: preferences),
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
          DesktopFileBrowser(
            provider: fileSystem,
            rootLabel: 'On this device',
            sourceLabel: 'Local demo files',
            onCopyToEditor: _editCopy,
          ),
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

  @override
  String get name => 'Ferret';

  @override
  Iterable<Application> get applications => const [
    Application(files, 'Paired files'),
    Application(viewer, 'Phone viewer'),
    Application(settings, 'Settings'),
  ];

  @override
  void start() => desktop.openWorkspace(viewer, companion: files);

  void toggleConnection() {
    if (desktop.access == Access.available) {
      desktop.saveLayout(to: _connectionLayout);
      desktop.setAccess(Access.disconnected);
    } else {
      desktop.setAccess(Access.available);
      desktop.restoreLayout(from: _connectionLayout);
    }
  }

  void simulate(DemoScenario scenario) {
    if (desktop.access != Access.available) return;
    final app = scenario == DemoScenario.failedLaunch ? viewer : files;
    final existing = desktop.windows.where((w) => w.app.id == app).firstOrNull;
    final previous = existing?.record.withVisibility(true);
    if (existing != null) desktop.close(existing.id);
    switch (scenario) {
      case DemoScenario.denied:
        fileSystem.failNext = const ResourceUnavailable.denied();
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
          DesktopFileBrowser(
            provider: fileSystem,
            rootLabel: 'Pixel 9',
            sourceLabel: 'Simulated paired files',
            sourceIcon: LucideIcons.smartphone,
          ),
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
