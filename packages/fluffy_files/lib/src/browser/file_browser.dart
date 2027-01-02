import 'dart:async';
import 'dart:math' as math;

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_window_manager/fluffy_window_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:panes/panes.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../common/formatting.dart';
import '../common/message.dart';
import '../content/folder_content.dart';
import '../dialogs/confirm.dart';
import '../l10n.dart';
import '../navigation/navigation_bar.dart';
import '../preview/preview_pane.dart';
import '../sidebar/sidebar.dart';
import '../sidebar/sidebar_tree.dart';
import '../status/status_bar.dart';
import '../tabs/compact_bar.dart';
import '../tabs/tab_strip.dart';
import '../tabs/tab_surface.dart';
import '../toolbar/selection_bar.dart';
import '../toolbar/toolbar.dart';
import '../workspace/file_ref.dart';
import '../workspace/file_workspace.dart';
import '../workspace/view_settings.dart';
import 'browser_session.dart';
import 'files_route.dart';
import 'browser_tab.dart';
import 'file_commands.dart';
import 'file_keys.dart';
import 'file_program.dart';

/// Opens a file outside the browser, such as in another app. Return false
/// to show the built-in preview instead.
typedef FileOpener = Future<bool> Function(FileRef file);

/// A tabbed file manager over every source of a [FileWorkspace]. Actions
/// follow each source's capabilities, so a read-only source shows a
/// read-only browser.
class DesktopFileBrowser extends StatefulWidget {
  const DesktopFileBrowser({
    super.key,
    required this.workspace,
    this.source,
    this.folder,
    this.session,
    this.route,
    this.onOpenFile,
    this.programs,
    this.onShare,
    this.onEditCopy,
  });

  final FileWorkspace workspace;

  /// Where the first tab opens. Defaults to the first source's root.
  final SourceId? source;
  final ResourceId? folder;

  /// The tabs to open with, in place of [source] and [folder], and then the
  /// tabs that are open.
  final FileBrowserSession? session;

  /// Takes this browser to a folder from elsewhere. The host owns it.
  final FilesRoute? route;

  final FileOpener? onOpenFile;

  /// What **Open with** lists for a file. Without it, or when it has none
  /// for a file, Files doesn't offer the action.
  final FilePrograms? programs;

  /// Adds **Share** to the actions of selected files. Folders can't be
  /// shared, so a selection with one doesn't offer it.
  final FileSharer? onShare;

  /// Adds **Edit a copy** to text previews. Receives only the text.
  final ValueChanged<String>? onEditCopy;

  @override
  State<DesktopFileBrowser> createState() => FileBrowserState();
}

class FileBrowserState extends State<DesktopFileBrowser> {
  final tabs = <BrowserTab>[];
  final _recent = <BrowserTab>[];
  final closedTabs = <BrowserPlace>[];
  final _ready = <SourceId, bool>{};
  int activeIndex = 0;
  final focus = FocusNode(debugLabel: 'Files');
  final filterText = TextEditingController();
  final filterFocus = FocusNode(debugLabel: 'Filter folder');
  bool filtering = false;
  bool editingPath = false;

  /// The sidebar beside the folder: dragged narrower than its least width,
  /// it hides, and Show sidebar brings it back at its last width. Both
  /// splits start as the last window left them.
  late final panes = PaneController(
    entries: [
      PaneEntry(
        id: 'sidebar',
        visible: workspace.panes.sidebarShown,
        initialSize: PaneSizePixel(workspace.panes.sidebar),
        minSize: PaneSizePixel(FilePanes.sidebarWidths.min),
        maxSize: PaneSizePixel(FilePanes.sidebarWidths.max),
        autoHide: true,
      ),
      const PaneEntry(id: 'main', initialSize: PaneSizeFraction(1)),
    ],
  )..addListener(_keepPanes);

  /// The folder and its preview.
  late final _previewPanes = PaneController(
    entries: [
      const PaneEntry(id: 'content', initialSize: PaneSizeFraction(1)),
      PaneEntry(
        id: 'preview',
        initialSize: PaneSizePixel(workspace.panes.preview),
        minSize: PaneSizePixel(FilePanes.previewWidths.min),
        maxSize: PaneSizePixel(FilePanes.previewWidths.max),
      ),
    ],
  )..addListener(_keepPanes);

  /// Hands the widths to the workspace once a resize ends, for new windows
  /// and the next start.
  void _keepPanes() {
    if (panes.isResizing || _previewPanes.isResizing) return;
    final kept = workspace.panes;
    workspace.panes = kept.copyWith(
      sidebar: panes.getVisualPixelSize('sidebar') ?? kept.sidebar,
      sidebarShown: panes.isVisible('sidebar'),
      preview: _previewPanes.getVisualPixelSize('preview') ?? kept.preview,
    );
  }

  bool drawer = false;
  bool previewing = false;
  late final _trees = SidebarTrees(workspace);
  final surface = TabSurface();
  final _mainKey = GlobalKey(debugLabel: 'Files main');

  FileWorkspace get workspace => widget.workspace;
  BrowserTab? get tab => tabs.isEmpty ? null : tabs[activeIndex];

  /// For the parts of this library outside the state class.
  void update(VoidCallback change) => setState(change);

  @override
  void initState() {
    super.initState();
    workspace.addListener(_onWorkspace);
    for (final source in workspace.sources) {
      _ready[source.id] = workspace.status(source.id).ready;
    }
    filterText.addListener(() {
      if (filtering) tab?.filter = filterText.text;
    });
    _openSession();
    widget.route?.addListener(_follow);
    _follow();
    final place = tabs.isEmpty ? _initialPlace() : null;
    if (place != null) openTab(place, activate: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Take the keys when nothing has them, or only the scope around us.
      final primary = FocusManager.instance.primaryFocus;
      if (primary == null ||
          primary == FocusManager.instance.rootScope ||
          (primary is FocusScopeNode && focus.ancestors.contains(primary))) {
        focus.requestFocus();
      }
    });
  }

  @override
  void didUpdateWidget(DesktopFileBrowser oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.route == widget.route) return;
    oldWidget.route?.removeListener(_follow);
    widget.route?.addListener(_follow);
    _follow();
  }

  /// Goes where [DesktopFileBrowser.route] asks: to the tab that shows the
  /// folder already, or to a new one.
  void _follow() {
    final asked = widget.route?.take();
    if (asked == null) return;
    final source = workspace.source(asked.source);
    if (source == null) return;
    final place = BrowserPlace(source, asked.folder);
    final open = tabs.indexWhere((tab) => tab.place == place);
    if (open < 0) {
      openTab(place);
    } else {
      setState(() => _activate(open));
      // The file may be newer than what it lists.
      unawaited(tabs[open].refresh());
    }
    if (asked.item case final item?) tab?.reveal(item);
  }

  /// Opens the tabs of the last time whose source is still there.
  void _openSession() {
    final session = widget.session;
    if (session == null) return;
    final active = session.active;
    var front = 0;
    for (final (index, open) in [...session.tabs].indexed) {
      final source = workspace.source(open.source);
      if (source == null) continue;
      if (index <= active) front = tabs.length;
      tabs.add(
        BrowserTab(
          workspace,
          BrowserPlace(source, open.folder, trash: open.trash),
          workspace.settings,
        )..addListener(_onTab),
      );
    }
    if (tabs.isNotEmpty) _activate(front);
  }

  void _keepSession() {
    widget.session
      ?..tabs = [
        for (final tab in tabs)
          (
            source: tab.source.id,
            folder: tab.place.folder,
            trash: tab.place.trash,
          ),
      ]
      ..active = activeIndex;
  }

  BrowserPlace? _initialPlace() {
    final sources = workspace.sources;
    if (sources.isEmpty) return null;
    final source =
        sources.where((s) => s.id == widget.source).firstOrNull ??
        sources.first;
    return BrowserPlace(source, widget.folder ?? source.root);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // When the window itself gets focus, hand it to the browser so its
    // shortcuts work before anything inside is clicked. A newer route,
    // such as a menu, keeps the keys until it is dismissed.
    if (FocusScope.of(context).hasPrimaryFocus &&
        ModalRoute.isCurrentOf(context) != false) {
      focus.requestFocus();
    }
  }

  @override
  void dispose() {
    workspace.removeListener(_onWorkspace);
    widget.route?.removeListener(_follow);
    _trees.dispose();
    surface.dispose();
    panes.dispose();
    _previewPanes.dispose();
    for (final tab in tabs) {
      tab.dispose();
    }
    focus.dispose();
    filterText.dispose();
    filterFocus.dispose();
    super.dispose();
  }

  void _onWorkspace() {
    if (!mounted) return;
    // A source that went away closes its tabs.
    final live = {for (final s in workspace.sources) s.id};
    for (final tab in [...tabs]) {
      if (!live.contains(tab.source.id)) closeTab(tab, remember: false);
    }
    if (tabs.isEmpty) {
      final place = _initialPlace();
      if (place != null) openTab(place, activate: true);
    }
    // A source that just became ready, such as after the user allowed
    // access, reloads its tabs; one that lost access clears them.
    for (final source in workspace.sources) {
      final ready = workspace.status(source.id).ready;
      final was = _ready[source.id];
      if (was != null && was != ready) {
        for (final tab in tabs.where((t) => t.source.id == source.id)) {
          unawaited(tab.refresh());
        }
      }
      _ready[source.id] = ready;
    }
    setState(() {});
  }

  void _onTab() {
    if (!mounted) return;
    setState(_showFilter);
    _publishTitle();
  }

  /// The search field follows the tab, which keeps what was searched for in
  /// each place it goes back to.
  void _showFilter() {
    final filter = tab?.filter ?? '';
    if (filterText.text == filter) return;
    filtering = filter.isNotEmpty;
    filterText.text = filter;
  }

  void _publishTitle() {
    _keepSession();
    final title = tab?.title ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      WindowSurface.maybeOf(context)?.title.value = title;
    });
  }

  // Tabs.

  void openTab(BrowserPlace place, {bool activate = true}) {
    final tab = BrowserTab(
      workspace,
      place,
      this.tab?.settings ?? workspace.settings,
    )..addListener(_onTab);
    setState(() {
      final at = tabs.isEmpty ? 0 : activeIndex + 1;
      tabs.insert(at, tab);
      if (activate) _activate(at);
    });
    _publishTitle();
  }

  void _activate(int index) {
    if (index < 0 || index >= tabs.length) return;
    activeIndex = index;
    final tab = tabs[index];
    _recent
      ..remove(tab)
      ..add(tab);
    filtering = tab.filter.isNotEmpty;
    editingPath = false;
    filterText.text = tab.filter;
    _publishTitle();
  }

  void selectTab(int index) {
    setState(() => _activate(index));
    focus.requestFocus();
  }

  void closeTab(BrowserTab tab, {bool remember = true}) {
    final index = tabs.indexOf(tab);
    if (index < 0) return;
    if (remember) {
      closedTabs.add(tab.place);
      if (closedTabs.length > 20) closedTabs.removeAt(0);
    }
    setState(() {
      tabs.removeAt(index);
      _recent.remove(tab);
      tab
        ..removeListener(_onTab)
        ..dispose();
      if (tabs.isEmpty) {
        activeIndex = 0;
        final place = _initialPlace();
        if (place != null) openTab(place);
        return;
      }
      // The most recently used tab takes over, not the neighbor.
      final next = _recent.lastOrNull ?? tabs[math.min(index, tabs.length - 1)];
      _activate(tabs.indexOf(next));
    });
  }

  void closeOtherTabs(BrowserTab keep) {
    for (final tab in [...tabs]) {
      if (tab != keep) closeTab(tab);
    }
  }

  void closeTabsRight(BrowserTab from) {
    final index = tabs.indexOf(from);
    for (final tab in tabs.sublist(index + 1)) {
      closeTab(tab);
    }
  }

  void closeAllTabs() {
    for (final tab in [...tabs]) {
      closeTab(tab);
    }
  }

  void reopenTab() {
    final place = closedTabs.isEmpty ? null : closedTabs.removeLast();
    if (place == null) return;
    if (workspace.source(place.source.id) == null) return;
    openTab(place);
  }

  void moveTab(int from, int to) {
    if (from == to || from < 0 || from >= tabs.length) return;
    setState(() {
      final current = tabs[activeIndex];
      final moved = tabs.removeAt(from);
      tabs.insert(to.clamp(0, tabs.length), moved);
      activeIndex = tabs.indexOf(current);
    });
    _keepSession();
  }

  void cycleTab(int delta) {
    if (tabs.length < 2) return;
    selectTab((activeIndex + delta) % tabs.length);
  }

  // Navigation.

  void _go(BrowserPlace place) {
    final tab = this.tab;
    if (tab == null) return;
    tab.go(place);
    setState(() {
      filtering = false;
      editingPath = false;
      filterText.clear();
      drawer = false;
    });
    focus.requestFocus();
  }

  void goToFolder(FileSource source, ResourceId folder) =>
      _go(BrowserPlace(source, folder));

  Future<void> openItem(FileRef item) async {
    final tab = this.tab;
    if (tab == null) return;
    if (item.entry.folder) {
      _go(BrowserPlace(item.source, item.id));
      return;
    }
    // Opening an archive unpacks it beside itself.
    if (canExtract([item])) {
      extractFiles([item]);
      return;
    }
    if (await widget.onOpenFile?.call(item) ?? false) return;
    if (!mounted) return;
    tab.reveal(item.id);
    setState(() => previewing = true);
  }

  /// **Open** in the preview. Where opening a file only previews it, as with
  /// text, the first program for it opens it instead.
  Future<void> _openPreviewed(FileRef item) async {
    if (canExtract([item])) return extractFiles([item]);
    if (await widget.onOpenFile?.call(item) ?? false) return;
    final program = widget.programs?.call(item).firstOrNull;
    if (program != null) await openWith(program);
  }

  Future<void> openWith(FileProgram program) async {
    final problem = await program.open();
    if (problem != null && mounted) showNotice(context, problem);
  }

  Future<void> shareSelection() async {
    final files = tab?.selected ?? const [];
    if (files.isEmpty) return;
    final problem = await widget.onShare?.call(files);
    if (problem != null && mounted) showNotice(context, problem);
  }

  /// Goes to the folder that holds [item], which a search found.
  void openItsFolder(FileRef item) {
    goToFolder(item.source, item.folder!);
    tab?.reveal(item.id);
  }

  void openInTab(FileRef folder) =>
      openTab(BrowserPlace(folder.source, folder.id), activate: false);

  // Filter.

  void openFilter() {
    setState(() => filtering = true);
    filterFocus.requestFocus();
    filterText.selection = TextSelection(
      baseOffset: 0,
      extentOffset: filterText.text.length,
    );
  }

  void _closeFilter() {
    setState(() {
      filtering = false;
      filterText.clear();
      tab?.filter = '';
    });
    focus.requestFocus();
  }

  void toggleFilter() => filtering ? _closeFilter() : openFilter();

  /// Items per row in the current view, for arrow-key movement.
  int columns = 1;

  // Location.

  void editPath() {
    final tab = this.tab;
    if (tab == null ||
        tab.place.trash ||
        !tab.source.can(FileCapability.paths)) {
      return;
    }
    setState(() => editingPath = true);
  }

  Future<void> submitPath(String text) async {
    final tab = this.tab;
    if (tab == null) return;
    final id = await tab.source.resolve(text);
    if (!mounted) return;
    if (id == null) {
      showNotice(context, filesL10n().filesNotFound(text));
      return;
    }
    try {
      final entry = await tab.source.stat(id);
      if (!mounted) return;
      setState(() => editingPath = false);
      if (entry.folder) {
        goToFolder(tab.source, id);
      } else {
        final parent = (await tab.source.ancestors(id)).reversed
            .skip(1)
            .firstOrNull;
        if (parent != null) goToFolder(tab.source, parent.id);
        tab.reveal(id);
      }
    } on Object catch (error) {
      if (mounted) showNotice(context, problemText(FileProblem.from(error)));
    }
  }

  // Layout.

  /// The buttons at a mouse's side go back and forward.
  void _sideButton(PointerDownEvent event) {
    if (event.buttons == kBackMouseButton) {
      tab?.back();
    } else if (event.buttons == kForwardMouseButton) {
      tab?.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tab = this.tab;
    final palette = context.palette;
    if (tab == null) {
      return FilesMessage(
        icon: LucideIcons.hardDrive,
        title: context.filesL10n.filesNoSources,
        body: context.filesL10n.filesNoSourcesBody,
      );
    }
    final look = DesktopLook.of(context);
    // Islands of its own only where its window gives it the whole body.
    final islands =
        look.islands && (WindowSurface.maybeOf(context)?.islands ?? true);
    return Focus(
      focusNode: focus,
      onKeyEvent: onKey,
      child: Listener(
        onPointerDown: _sideButton,
        child: DefaultTextStyle.merge(
          style: const TextStyle(fontWeight: FontWeight.w400),
          child: ColoredBox(
            // With islands, the window shows between them.
            color: islands
                ? FluffyColors.transparent
                : look.fill(palette.surface),
            child: LayoutBuilder(
              builder: (context, box) {
                final compact = box.maxWidth < 640;
                final apart = islands && !compact;
                var main = _main(tab, compact, box.maxWidth);
                // A very short window scrolls the whole browser rather than
                // squeezing its bars.
                final least = grownForText(context, compact ? 300 : 260);
                if (box.maxHeight < least) {
                  main = SingleChildScrollView(
                    child: SizedBox(height: least, child: main),
                  );
                }
                if (compact) {
                  // One column still sits in an island, the gap in from the
                  // window's edges.
                  main = islands
                      ? Padding(
                          padding: EdgeInsets.fromLTRB(
                            look.spacing,
                            0,
                            look.spacing,
                            look.spacing,
                          ),
                          child: DesktopIsland(
                            color: look.fill(palette.surface),
                            child: main,
                          ),
                        )
                      : ColoredBox(
                          color: look.fill(palette.surface),
                          child: main,
                        );
                  return Stack(
                    children: [
                      main,
                      if (drawer) ...[
                        Positioned.fill(
                          child: GestureDetector(
                            onTap: () => setState(() => drawer = false),
                            child: ColoredBox(color: const Color(0x66000000)),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          bottom: 0,
                          left: 0,
                          width: math.min(300, box.maxWidth - 48),
                          child: _sidebarFor(tab, palette.solidPanel),
                        ),
                      ],
                    ],
                  );
                }
                final folder = apart
                    ? DesktopIsland(
                        color: look.fill(palette.surface),
                        child: main,
                      )
                    : main;
                // The sidebar lets glass through, as on a Mac.
                final shade = look.sidebarFill(palette.sidebar);
                final split = _splits(
                  palette,
                  apart ? look.spacing : 0,
                  MultiPane(
                    direction: Axis.horizontal,
                    controller: panes,
                    paneBuilder: (context, id, shown) => switch (id) {
                      // A hidden pane stays built at no width: keep its state,
                      // but out of reach of focus and screen readers.
                      'sidebar' => Visibility(
                        visible: shown > 0,
                        maintainState: true,
                        child: apart
                            ? DesktopIsland(
                                color: shade,
                                child: _sidebarFor(
                                  tab,
                                  FluffyColors.transparent,
                                ),
                              )
                            : _sidebarFor(tab, palette.sidebar),
                      ),
                      _ => folder,
                    },
                  ),
                );
                if (!apart) return split;
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    look.spacing,
                    0,
                    look.spacing,
                    look.spacing,
                  ),
                  child: split,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Splits that light up along their length, brightest at the pointer:
  /// faint on hover, full once pressed. A hairline, or with islands the
  /// clear [gap] between them.
  Widget _splits(DesktopPalette palette, double gap, Widget child) => PaneTheme(
    data: PaneThemeData(
      resizerColor: gap > 0 ? FluffyColors.transparent : palette.hairline,
      resizerHoverColor: palette.primary,
      resizerFocusedColor: palette.primary,
      resizerThickness: gap > 0 ? gap : 1,
      resizerHoverEffect: ResizerHoverEffect.glow,
      resizerHitTestThickness: math.max(8, gap),
    ),
    child: child,
  );

  Widget _sidebarFor(BrowserTab tab, Color background) {
    if (_trees.showHidden != tab.settings.showHidden) {
      // Applied after this frame: the trees tell their listeners at once.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _trees.showHidden = this.tab?.settings.showHidden ?? false;
      });
    }
    return FilesSidebar(
      workspace: workspace,
      trees: _trees,
      current: tab.place,
      background: background,
      onGo: _go,
      onOpenInTab: (place) => openTab(place, activate: false),
      onDrop: (items, source, folder, label, copy) =>
          dropFiles(items, source, folder, label, copy: copy),
      onClose: drawer ? () => setState(() => drawer = false) : null,
    );
  }

  Widget _main(BrowserTab tab, bool compact, double width) {
    final palette = context.palette;
    final showPreview =
        previewing && !tab.place.trash && tab.selected.length == 1;
    final content = FolderContent(
      // Keeps scrolling and the selection box when the preview opens.
      key: GlobalObjectKey(tab),
      tab: tab,
      state: this,
      compact: compact,
      onColumns: (value) => columns = value,
    );
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (compact)
          CompactBar(state: this, tab: tab)
        else
          TabStrip(state: this),
        NavigationBar(state: this, tab: tab, compact: compact),
        // The toolbar stays while selecting, so the items never move.
        FilesToolbar(state: this, tab: tab, compact: compact),
        Container(height: 1, color: palette.hairline),
        Expanded(
          child: showPreview && width >= 860
              ? _splits(
                  palette,
                  0,
                  MultiPane(
                    direction: Axis.horizontal,
                    controller: _previewPanes,
                    paneBuilder: (context, id, _) => switch (id) {
                      'preview' => PreviewPane(
                        item: tab.selected.single,
                        onClose: () => setState(() => previewing = false),
                        onOpen: _openPreviewed,
                        onEditCopy: widget.onEditCopy,
                      ),
                      _ => content,
                    },
                  ),
                )
              : showPreview
              ? PreviewPane(
                  item: tab.selected.single,
                  onClose: () => setState(() => previewing = false),
                  onOpen: _openPreviewed,
                  onEditCopy: widget.onEditCopy,
                )
              : content,
        ),
        if (compact && tab.selection.isNotEmpty)
          SelectionBar(state: this, tab: tab)
        else
          StatusBar(state: this, tab: tab, compact: compact),
      ],
    );
    if (compact) {
      return column;
    }
    // The active tab and the folder below it are one surface.
    return CustomPaint(
      key: _mainKey,
      painter: TabSurfacePainter(
        surface: surface,
        host: _mainKey,
        background: Color.alphaBlend(
          palette.titleBar.withValues(alpha: .5),
          palette.surface,
        ),
        fill: palette.surface,
      ),
      child: column,
    );
  }
}
