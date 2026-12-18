part of '../fluffy_desktop.dart';

class _LauncherPanel extends StatelessWidget {
  const _LauncherPanel({required this.shell});
  final _DesktopState shell;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 620),
        child: GlassPanel(
          radius: DesktopLook.of(context).radius,
          blur: shell.preferences.translucent,
          child: FocusScope(
            autofocus: true,
            child:
                shell.widget.launcherBuilder?.call(context, shell.launch) ??
                _Launcher(shell: shell),
          ),
        ),
      ),
    ),
  );
}

class _Launcher extends StatefulWidget {
  const _Launcher({required this.shell});
  final _DesktopState shell;
  @override
  State<_Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<_Launcher> {
  _DesktopState get shell => widget.shell;
  final _query = TextEditingController();
  final _scroll = ScrollController();
  late final FocusNode _search;
  String _filter = '';
  int _index = 0;
  int _columns = 1;
  List<Application> get _matches =>
      shell.controller.provider.applications
          .where(
            (app) => app.listed && app.title.toLowerCase().contains(_filter),
          )
          .toList()
        ..sort((a, b) => a.title.compareTo(b.title));

  @override
  void initState() {
    super.initState();
    _search = FocusNode(debugLabel: 'Find applications', onKeyEvent: _navigate);
    _query.addListener(_filterChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _search.requestFocus();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    _query.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _filterChanged() {
    final next = _query.text.trim().toLowerCase();
    if (next == _filter) return;
    setState(() {
      _filter = next;
      _index = 0;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _submit() {
    if (!mounted || !shell._launcher) return;
    final matches = _matches;
    if (matches.isNotEmpty) {
      shell.launch(matches[_index.clamp(0, matches.length - 1)].id);
    }
  }

  KeyEventResult _navigate(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || !_query.value.composing.isCollapsed) {
      return KeyEventResult.ignored;
    }
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      if (event is KeyDownEvent) _submit();
      return KeyEventResult.handled;
    }
    final step = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => _columns,
      LogicalKeyboardKey.arrowUp => -_columns,
      LogicalKeyboardKey.arrowLeft when _filter.isEmpty => -1,
      LogicalKeyboardKey.arrowRight when _filter.isEmpty => 1,
      _ => 0,
    };
    if (step == 0) return KeyEventResult.ignored;
    final count = _matches.length;
    if (count == 0) return KeyEventResult.ignored;
    setState(() => _index = (_index + step).clamp(0, count - 1));
    return KeyEventResult.handled;
  }

  Widget _heading(String label) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
    child: Text(
      label,
      style: TextStyle(
        color: context.palette.secondaryText,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  Widget _chip(Application app, VoidCallback onPressed, {WindowId? window}) {
    final colors = context.palette;
    final title = window == null
        ? app.title
        : desktopL10n().windowNumbered(app.title, window.value);
    return DesktopButton(
      onPressed: onPressed,
      background: colors.well,
      padding: const EdgeInsets.fromLTRB(7, 6, 12, 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          shell.icon(app.id, 26),
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(Application app, int index) {
    final colors = context.palette;
    final selected = index == _index;
    final pinned = shell.preferences.isPinned(
      app.id,
      byDefault: app.pinnedByDefault,
    );
    if (selected && _index > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _index == index) {
          final element = _highlight.currentContext;
          if (element != null) Scrollable.ensureVisible(element, alignment: .5);
        }
      });
    }
    void menu(Offset point) => _appMenu(context, shell, app, point);
    return GestureDetector(
      key: selected ? _highlight : ValueKey(app.id.value),
      onSecondaryTapUp: (details) => menu(details.globalPosition),
      onLongPressStart: (details) => menu(details.globalPosition),
      child: Semantics(
        selected: selected,
        hint: pinned
            ? desktopL10n().launcherPinned
            : desktopL10n().launcherNotPinned,
        child: DesktopButton(
          onPressed: () => shell.launch(app.id),
          width: double.infinity,
          height: double.infinity,
          radius: 13,
          padding: const EdgeInsets.all(6),
          background: selected ? colors.selected : null,
          side: selected
              ? BorderSide(
                  color: colors.primary.withValues(alpha: .75),
                  width: 1.4,
                )
              : BorderSide.none,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              shell.icon(app.id, 44),
              const SizedBox(height: 6),
              Flexible(
                child: Text(
                  app.title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  final _highlight = GlobalKey(debugLabel: 'Launcher selection');

  @override
  Widget build(BuildContext context) {
    final apps = _matches;
    final running = shell.controller.windows.reversed.toList();
    final recent = shell.controller.recentApps
        .where((id) => !running.any((w) => w.app.id == id))
        .map((id) => apps.where((app) => app.id == id).firstOrNull)
        .whereType<Application>()
        .take(4)
        .toList();
    final colors = context.palette;
    final binding = shell.shortcuts.binding(DesktopCommand.launcher);
    return LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxWidth < 480 || box.maxHeight < 300;
        final padding = compact ? 10.0 : 14.0;
        _columns = ((box.maxWidth - padding * 2) / 98).floor().clamp(1, 6);
        final tileWidth =
            (box.maxWidth - padding * 2 - (_columns - 1) * 6) / _columns;
        return Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (box.maxHeight > 75)
                DesktopSearch(
                  controller: _query,
                  focusNode: _search,
                  hint: desktopL10n().launcherSearch,
                  onSubmitted: (_) => _submit(),
                  trailing: compact || binding == null
                      ? null
                      : Padding(
                          padding: const EdgeInsets.all(12),
                          child: ShortcutCaps(DesktopKeymap.describe(binding)),
                        ),
                ),
              Flexible(
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_filter.isEmpty &&
                          running.isNotEmpty &&
                          box.maxHeight >= 260) ...[
                        _heading(desktopL10n().launcherOpenWindows),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final window in running)
                              _chip(
                                window.app,
                                () => shell.selectWindow(window.id),
                                window: window.id,
                              ),
                          ],
                        ),
                      ],
                      if (_filter.isEmpty && recent.isNotEmpty && !compact) ...[
                        _heading(desktopL10n().launcherRecent),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final app in recent)
                              _chip(app, () => shell.launch(app.id)),
                          ],
                        ),
                      ],
                      if (apps.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _filter.isEmpty
                                ? desktopL10n().launcherNoApps
                                : desktopL10n().launcherNoMatches,
                            textAlign: TextAlign.center,
                          ),
                        )
                      else ...[
                        _heading(
                          _filter.isEmpty
                              ? desktopL10n().launcherAllApps
                              : desktopL10n().launcherResults,
                        ),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final (index, app) in apps.indexed)
                              SizedBox(
                                width: math.max(0, tileWidth),
                                height: 94,
                                child: _icon(app, index),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (!compact) ...[
                const SizedBox(height: 12),
                FluffyDivider(extent: 1, color: colors.hairline),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        desktopL10n().launcherKeys,
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.secondaryText,
                        ),
                      ),
                    ),
                    Text(
                      desktopL10n().launcherAppCount(apps.length),
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
