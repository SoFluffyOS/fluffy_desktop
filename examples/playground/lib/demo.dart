import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
part 'files.dart';
part 'settings.dart';

const notes = AppId('notes'),
    files = AppId('files'),
    viewer = AppId('viewer'),
    settings = AppId('settings');

class MemoryLayout implements LayoutStore {
  String? data;
  @override
  String? read() => data;
  @override
  void write(String layout) => data = layout;
}

class DemoApp extends StatefulWidget {
  const DemoApp({super.key, this.switchable = false});
  final bool switchable;
  @override
  State<DemoApp> createState() => _DemoAppState();
}

class _DemoAppState extends State<DemoApp> {
  bool remote = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: remote ? 'Ferret playground' : 'Otter',
    theme: const DesktopStyle().theme,
    home: Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: remote ? 1 : 0,
          children: [
            ExcludeFocus(
              excluding: remote,
              child: DemoHost(
                remote: false,
                onSwitch: widget.switchable
                    ? () => setState(() => remote = true)
                    : null,
              ),
            ),
            if (widget.switchable)
              ExcludeFocus(
                excluding: !remote,
                child: DemoHost(
                  remote: true,
                  onSwitch: () => setState(() => remote = false),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class DemoProvider implements ApplicationProvider {
  DemoProvider(this.remote, this.fileSystem, this.preferences);
  final bool remote;
  final FileProvider fileSystem;
  final WidgetBuilder preferences;
  @override
  Iterable<Application> get applications => [
    if (fileSystem.capabilities.contains(Capability.browse))
      Application(files, remote ? 'Paired files' : 'Files'),
    if (remote)
      const Application(viewer, 'Phone viewer')
    else
      const Application(notes, 'Notes', multiple: true),
    const Application(settings, 'Settings'),
  ];
  @override
  Future<WindowSurface> launch(AppId app, WindowId window) async {
    if (app == files) {
      return WindowSurface(_Browser(provider: fileSystem, remote: remote));
    }
    if (app == notes && !remote) return WindowSurface(const _Notes());
    if (app == viewer && remote) return WindowSurface(const _Viewer());
    if (app == settings) return WindowSurface(Builder(builder: preferences));
    throw UnsupportedError(app.value);
  }
}

class DemoHost extends StatefulWidget {
  const DemoHost({super.key, required this.remote, this.onSwitch});
  final bool remote;
  final VoidCallback? onSwitch;
  @override
  State<DemoHost> createState() => _DemoHostState();
}

class _DemoHostState extends State<DemoHost> {
  final keys = DesktopKeymap();
  final dark = ValueNotifier(true);
  final store = MemoryLayout();
  late final DesktopController c;
  bool started = false;
  @override
  void initState() {
    super.initState();
    c = DesktopController(
      DemoProvider(
        widget.remote,
        SampleFiles(widget.remote),
        (_) => _Settings(keys: keys, dark: dark, desktop: c, store: store),
      ),
      store: store,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    final size = MediaQuery.sizeOf(context);
    final primary = widget.remote ? viewer : notes;
    if (size.width < 840) {
      c.open(primary);
      return;
    }
    final width = size.width / 2 - 24;
    final height = size.height - 108;
    void start(AppId app, double x) {
      c.open(
        app,
        layout: LayoutRecord(
          app,
          Bounds(x, 16, width, height),
          Placement.floating,
          false,
        ),
      );
    }

    start(files, 16);
    start(primary, size.width / 2 + 8);
  }

  @override
  void dispose() {
    c.dispose();
    keys.dispose();
    dark.dispose();
    super.dispose();
  }

  Widget icon(AppId id, double size) {
    final (glyph, color) = switch (id.value) {
      'files' => (Icons.folder_rounded, 0xffdf9022),
      'notes' => (Icons.edit_note_rounded, 0xff118d83),
      'viewer' => (Icons.phone_android, 0xff7955de),
      _ => (Icons.settings_rounded, 0xff59657d),
    };
    return AppTile(glyph, Color(color), size: size);
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: dark,
    builder: (context, value, _) => FluffyDesktop(
      controller: c,
      keymap: keys,
      settingsId: settings,
      style: DesktopStyle(
        dark: value,
        accent: Color(widget.remote ? 0xffac8aff : 0xff50cdbb),
      ),
      iconBuilder: icon,
      systemTrayBuilder: (context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.remote)
            IconButton(
              tooltip: c.access == Access.available
                  ? 'Disconnect'
                  : 'Reconnect',
              onPressed: () {
                if (c.access == Access.available) {
                  c.saveLayout();
                  c.setAccess(Access.disconnected);
                } else {
                  c.setAccess(Access.available);
                  c.restoreLayout();
                }
              },
              icon: Icon(
                c.access == Access.available ? Icons.link : Icons.link_off,
              ),
            ),
          if (widget.onSwitch != null)
            TextButton(
              onPressed: widget.onSwitch,
              child: Text(widget.remote ? 'Ferret ⇄' : 'Otter ⇄'),
            )
          else
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                'Otter',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    ),
  );
}

class _Notes extends StatelessWidget {
  const _Notes();
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => Column(
      children: [
        if (box.maxHeight > 180 && box.maxWidth >= 260)
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 20, 22, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Quick note',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                ),
                Text('In memory'),
              ],
            ),
          ),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 8),
            child: TextField(
              expands: true,
              maxLines: null,
              minLines: null,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(hintText: 'Start writing…'),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Viewer extends StatelessWidget {
  const _Viewer();
  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: Color(0xff10121f),
    child: Center(
      child: FittedBox(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              Text(
                'Pixel 9  ·  Simulated remote screen',
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 14),
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(28)),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xff8973ee),
                      Color(0xff342970),
                      Color(0xff268686),
                    ],
                  ),
                ),
                child: SizedBox(
                  width: 176,
                  height: 322,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.lock_outline, color: Colors.white),
                      Text(
                        '09\n41',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                          fontSize: 75,
                          height: 1,
                        ),
                      ),
                      Icon(Icons.fingerprint, color: Colors.white, size: 34),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
