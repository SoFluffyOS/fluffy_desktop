part of 'file_browser.dart';

/// Items being dragged. Holding Ctrl when dropping copies within a source.
class _DraggedFiles {
  const _DraggedFiles(this.items);

  final List<FileRef> items;

  bool get copy =>
      HardwareKeyboard.instance.isControlPressed ||
      HardwareKeyboard.instance.isMetaPressed;
}

/// A [Draggable] that starts only once the pointer has moved a little, so a
/// click stays a click.
class _SlopDraggable<T extends Object> extends Draggable<T> {
  const _SlopDraggable({
    required super.child,
    required super.feedback,
    super.data,
    super.axis,
    super.childWhenDragging,
    super.dragAnchorStrategy,
    super.onDragStarted,
  });

  @override
  MultiDragGestureRecognizer createRecognizer(
    GestureMultiDragStartCallback onStart,
  ) =>
      _SlopDragRecognizer(allowedButtonsFilter: allowedButtonsFilter)
        ..onStart = onStart;
}

class _SlopDragRecognizer extends MultiDragGestureRecognizer {
  _SlopDragRecognizer({super.allowedButtonsFilter})
    : super(
        debugOwner: null,
        supportedDevices: const {PointerDeviceKind.mouse},
      );

  @override
  MultiDragPointerState createNewPointerState(PointerDownEvent event) =>
      _SlopPointerState(event.position, event.kind, gestureSettings);

  @override
  String get debugDescription => 'drag after slop';
}

class _SlopPointerState extends MultiDragPointerState {
  _SlopPointerState(super.initialPosition, super.kind, super.gestureSettings);

  @override
  void checkForResolutionAfterMove() {
    final slop = math.max(computeHitSlop(kind, gestureSettings), 6.0);
    if (pendingDelta!.distance > slop) resolve(GestureDisposition.accepted);
  }

  @override
  void accepted(GestureMultiDragStartCallback starter) =>
      starter(initialPosition);
}

class _DragFeedback extends StatelessWidget {
  const _DragFeedback({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: roundedDecoration(
        BorderRadius.circular(8),
        color: palette.raised,
        shadows: const [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Icon(icon, size: 16, color: palette.primary),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: palette.onSurface,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}

/// What [entry] is, such as Folder or PDF document.
String _kindLabel(FileEntry entry) {
  final l10n = desktopL10n();
  if (entry.folder) return l10n.filesKindFolder;
  final ext = entry.extension.toUpperCase();
  return ext.isEmpty
      ? l10n.filesKindFile
      : l10n.filesKindOf(entry.kind.name, ext);
}

IconData? _kindGlyph(FileKind kind) => switch (kind) {
  FileKind.image => LucideIcons.image,
  FileKind.audio => LucideIcons.music,
  FileKind.video => LucideIcons.film,
  FileKind.archive => LucideIcons.fileArchive,
  FileKind.code => LucideIcons.fileCode,
  FileKind.document => LucideIcons.sheet,
  _ => null,
};

Color _kindInk(FileKind kind, Color accent) => switch (kind) {
  FileKind.image => const Color(0xff2e8b57),
  FileKind.audio => const Color(0xffc2477a),
  FileKind.video => const Color(0xff7a4fc4),
  FileKind.archive => const Color(0xff8a6a3c),
  FileKind.code => const Color(0xff2f6fb3),
  FileKind.document => const Color(0xffc0453a),
  _ => Color.lerp(accent, const Color(0xff35558c), .52)!,
};

/// Folder and paper art, so a source never has to supply icons.
class _ItemIcon extends StatelessWidget {
  const _ItemIcon({required this.entry, required this.size});

  final FileEntry entry;
  final double size;

  @override
  Widget build(BuildContext context) {
    final accent = context.palette.primary;
    final glyph = _kindGlyph(entry.kind);
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _ItemArt(
                folder: entry.folder,
                ink: _kindInk(entry.kind, accent),
                lines: glyph == null,
              ),
            ),
          ),
          if (!entry.folder && glyph != null && size >= 28)
            Padding(
              padding: EdgeInsets.only(top: size * .18),
              child: Icon(
                glyph,
                size: size * .34,
                color: _kindInk(entry.kind, accent),
              ),
            ),
        ],
      ),
    );
  }
}

class _ItemArt extends CustomPainter {
  const _ItemArt({
    required this.folder,
    required this.ink,
    required this.lines,
  });

  final bool folder;
  final Color ink;
  final bool lines;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 64, size.height / 64);
    final paint = Paint();
    if (folder) {
      final back = Path()
        ..moveTo(3, 17)
        ..quadraticBezierTo(3, 11, 9, 11)
        ..lineTo(23, 11)
        ..cubicTo(28, 11, 28, 18, 34, 18)
        ..lineTo(55, 18)
        ..quadraticBezierTo(61, 18, 61, 24)
        ..lineTo(61, 47)
        ..lineTo(3, 47)
        ..close();
      canvas.drawPath(back, paint..color = const Color(0xffd77920));
      canvas.drawRSuperellipse(
        RSuperellipse.fromRectAndRadius(
          const Rect.fromLTWH(7, 22, 50, 22),
          const Radius.circular(3),
        ),
        paint..color = const Color(0xffffedc8),
      );
      paint.shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xffffdf93), Color(0xfff5a13b)],
      ).createShader(const Rect.fromLTWH(0, 6, 64, 52));
      canvas.drawRSuperellipse(
        RSuperellipse.fromRectAndRadius(
          const Rect.fromLTWH(2, 25, 60, 30),
          const Radius.circular(5),
        ),
        paint,
      );
    } else {
      final paper = Path()
        ..moveTo(17, 5)
        ..lineTo(40, 5)
        ..lineTo(52, 17)
        ..lineTo(52, 54)
        ..quadraticBezierTo(52, 59, 47, 59)
        ..lineTo(17, 59)
        ..quadraticBezierTo(12, 59, 12, 54)
        ..lineTo(12, 10)
        ..quadraticBezierTo(12, 5, 17, 5);
      canvas.drawPath(
        paper,
        paint..color = Color.lerp(ink, FluffyColors.white, .85)!,
      );
      canvas.drawPath(
        Path()
          ..moveTo(40, 5)
          ..lineTo(40, 17)
          ..lineTo(52, 17)
          ..close(),
        paint..color = Color.lerp(ink, FluffyColors.white, .40)!,
      );
      if (lines) {
        paint
          ..color = ink
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round;
        for (final y in const [26.0, 32.0, 38.0, 44.0]) {
          canvas.drawLine(Offset(21, y), Offset(y == 44 ? 35 : 43, y), paint);
        }
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ItemArt old) =>
      folder != old.folder || ink != old.ink || lines != old.lines;
}

/// Image thumbnails, read through the source and kept for a while.
class _Thumbnail extends StatefulWidget {
  const _Thumbnail({required this.item, required this.size});

  final FileRef item;
  final double size;

  static final _cache = <String, Uint8List>{};
  static const _limit = 16 * 1024 * 1024;

  static bool supports(FileRef item) =>
      item.entry.kind == FileKind.image &&
      item.entry.extension != 'svg' &&
      item.entry.extension != 'heic' &&
      item.entry.extension != 'heif' &&
      (item.entry.size ?? _limit + 1) <= _limit &&
      item.source.can(FileCapability.read);

  @override
  State<_Thumbnail> createState() => _ThumbnailState();
}

class _ThumbnailState extends State<_Thumbnail> {
  Uint8List? _bytes;
  bool _failed = false;

  String get _key =>
      '${widget.item.source.id.value}|${widget.item.id.value}|${widget.item.entry.modified?.millisecondsSinceEpoch}';

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(_Thumbnail old) {
    super.didUpdateWidget(old);
    if (old.item.id != widget.item.id ||
        old.item.entry.modified != widget.item.entry.modified) {
      _bytes = null;
      _failed = false;
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final cached = _Thumbnail._cache[_key];
    if (cached != null) {
      setState(() => _bytes = cached);
      return;
    }
    try {
      final builder = BytesBuilder(copy: false);
      await for (final chunk in widget.item.source.openRead(widget.item.id)) {
        builder.add(chunk);
        if (builder.length > _Thumbnail._limit) throw StateError('Too large');
      }
      final bytes = builder.takeBytes();
      if (_Thumbnail._cache.length > 200) {
        _Thumbnail._cache.remove(_Thumbnail._cache.keys.first);
      }
      _Thumbnail._cache[_key] = bytes;
      if (mounted) setState(() => _bytes = bytes);
    } on Object {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    if (bytes == null || _failed) {
      return _ItemIcon(entry: widget.item.entry, size: widget.size);
    }
    final ratio = MediaQuery.devicePixelRatioOf(context);
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(6),
      child: Image.memory(
        bytes,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        cacheWidth: (widget.size * ratio).round(),
        gaplessPlayback: true,
        errorBuilder: (_, _, _) =>
            _ItemIcon(entry: widget.item.entry, size: widget.size),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    this.body,
    this.actions = const [],
  });

  final IconData icon;
  final String title;
  final String? body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Semantics(
          liveRegion: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Icon(icon, size: 36, color: palette.secondaryText),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (body != null)
                Text(
                  body!,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: palette.secondaryText),
                ),
              if (actions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: actions,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Layout numbers for the three views. Every view is rows of fixed height,
/// so the selection box can find items without measuring them.
class _Layout {
  const _Layout({
    required this.columns,
    required this.rowHeight,
    required this.tileWidth,
    required this.top,
  });

  final int columns;
  final double rowHeight;
  final double tileWidth;

  /// Space above the first row.
  final double top;

  static const padding = 8.0;

  factory _Layout.of(
    FileView view,
    double width, {
    required bool touch,
    double grow = 0,
  }) {
    final inner = math.max(1.0, width - padding * 2);
    return switch (view) {
      FileView.grid => () {
        final columns = math.max(1, inner ~/ ((touch ? 104 : 112) + grow * 2));
        return _Layout(
          columns: columns,
          rowHeight: (touch ? 116 : 112) + grow * 2,
          tileWidth: inner / columns,
          top: padding,
        );
      }(),
      FileView.list => _Layout(
        columns: 1,
        rowHeight: (touch ? 48 : 34) + grow,
        tileWidth: inner,
        top: padding,
      ),
      FileView.details => _Layout(
        columns: 1,
        rowHeight: (touch ? 44 : 30) + grow,
        tileWidth: inner,
        top: 0,
      ),
    };
  }

  Rect rectOf(int index) {
    final row = index ~/ columns;
    final column = index % columns;
    return Rect.fromLTWH(
      padding + column * tileWidth,
      top + row * rowHeight,
      tileWidth,
      rowHeight,
    );
  }
}

class _FolderContent extends StatefulWidget {
  const _FolderContent({
    super.key,
    required this.tab,
    required this.state,
    required this.compact,
    required this.onColumns,
  });

  final _FileTab tab;
  final _DesktopFileBrowserState state;
  final bool compact;
  final ValueChanged<int> onColumns;

  @override
  State<_FolderContent> createState() => _FolderContentState();
}

class _FolderContentState extends State<_FolderContent> {
  final _scroll = ScrollController();
  Timer? _spinner;
  bool _slow = false;

  // Selection box.
  bool _pressOnItem = false;
  Offset? _bandStart;
  Offset? _bandEnd;
  Set<ResourceId> _bandBase = const {};
  Timer? _edgeScroll;

  // Double click.
  ResourceId? _lastClick;
  DateTime _lastClickAt = DateTime(0);
  ResourceId? _lastTap;
  DateTime _lastTapAt = DateTime(0);
  ResourceId? _lastOpened;
  DateTime _lastOpenedAt = DateTime(0);
  Offset _downAt = Offset.zero;

  /// Whether one click opens, from [FileOpenScope]; read each build.
  bool _singleClick = false;

  final _columnWidths = <FileSort, double>{
    FileSort.modified: 150,
    FileSort.size: 90,
    FileSort.kind: 120,
  };

  _FileTab get tab => widget.tab;
  _DesktopFileBrowserState get browser => widget.state;
  bool get _touch => context.fluffyDensity.isTouch;

  /// The kind of the last pointer pressed here. A finger taps to open and
  /// long-presses to select, whatever the density.
  PointerDeviceKind _kind = PointerDeviceKind.mouse;
  bool get _fingers =>
      _kind == PointerDeviceKind.touch || _kind == PointerDeviceKind.stylus;

  @override
  void initState() {
    super.initState();
    _watchLoading();
  }

  @override
  void didUpdateWidget(_FolderContent old) {
    super.didUpdateWidget(old);
    _watchLoading();
  }

  void _watchLoading() {
    // The spinner waits a moment, so quick folders never flash.
    if (tab.loading && _spinner == null && !_slow) {
      _spinner = Timer(const Duration(milliseconds: 300), () {
        if (mounted) setState(() => _slow = true);
      });
    } else if (!tab.loading) {
      _spinner?.cancel();
      _spinner = null;
      _slow = false;
    }
  }

  @override
  void dispose() {
    _spinner?.cancel();
    _edgeScroll?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  // Item interaction.

  void _down(PointerDownEvent event, ResourceId id, FileRef? item) {
    _kind = event.kind;
    _pressOnItem = true;
    browser._focus.requestFocus();
    final keys = HardwareKeyboard.instance;
    final toggle = keys.isControlPressed || keys.isMetaPressed;
    final range = keys.isShiftPressed;
    if (event.kind == PointerDeviceKind.touch) return;
    if (event.buttons == kMiddleMouseButton) {
      if (item != null && item.entry.folder) browser._openInTab(item);
      return;
    }
    if (event.buttons == kSecondaryMouseButton) {
      if (!tab.selection.contains(id)) tab.click(id);
      return;
    }
    if (event.buttons != kPrimaryMouseButton) return;
    _downAt = event.position;
    final now = DateTime.now();
    final again =
        _lastClick == id &&
        now.difference(_lastClickAt) < const Duration(milliseconds: 450);
    _lastClick = id;
    _lastClickAt = now;
    if (again && !toggle && !range && !_singleClick) {
      _lastClick = null;
      if (item != null) unawaited(browser._openItem(item));
      return;
    }
    // A press on a selected item keeps the selection, so it can be dragged.
    if (tab.selection.contains(id) && !toggle && !range) return;
    tab.click(id, toggle: toggle, range: range);
  }

  void _up(PointerUpEvent event, ResourceId id, FileRef? item) {
    final keys = HardwareKeyboard.instance;
    if (event.kind == PointerDeviceKind.touch) return;
    final plain =
        !keys.isControlPressed && !keys.isShiftPressed && !keys.isMetaPressed;
    final still = (event.position - _downAt).distance < kTouchSlop;
    if (_singleClick && plain && still && _bandStart == null && item != null) {
      _openOnce(id, item);
      return;
    }
    if (_bandStart == null &&
        tab.selection.contains(id) &&
        tab.selection.length > 1 &&
        !keys.isControlPressed &&
        !keys.isShiftPressed &&
        !keys.isMetaPressed &&
        _lastClick == id) {
      tab.click(id);
    }
  }

  /// Opens [item], unless the same click opened it a moment ago: a double
  /// click where one click opens.
  void _openOnce(ResourceId id, FileRef item) {
    final now = DateTime.now();
    if (_lastOpened == id &&
        now.difference(_lastOpenedAt) < const Duration(milliseconds: 450)) {
      return;
    }
    _lastOpened = id;
    _lastOpenedAt = now;
    unawaited(browser._openItem(item));
  }

  /// A finger: while selecting, a tap adds or removes. Otherwise, as in
  /// Windows Explorer, a tap selects and a double tap opens, unless one
  /// click opens.
  void _tapTouch(ResourceId id, FileRef? item) {
    if (tab.selecting || (_singleClick && tab.selection.isNotEmpty)) {
      tab.click(id, toggle: true);
      return;
    }
    if (_singleClick) {
      if (item != null) {
        unawaited(browser._openItem(item));
      } else {
        tab.click(id);
      }
      return;
    }
    final now = DateTime.now();
    final again =
        _lastTap == id &&
        now.difference(_lastTapAt) < const Duration(milliseconds: 450);
    _lastTap = again ? null : id;
    _lastTapAt = now;
    if (again && item != null) {
      unawaited(browser._openItem(item));
      return;
    }
    tab.click(id);
  }

  void _longPress(ResourceId id) {
    tab.selecting = true;
    if (!tab.selection.contains(id)) tab.click(id, toggle: true);
    unawaited(HapticFeedback.selectionClick());
  }

  void _menuFor(Offset position) {
    final actions = browser.itemActions(tab);
    unawaited(
      browser.showMenu(position, actions, desktopL10n().filesItemActions),
    );
  }

  // Selection box.

  void _bgDown(PointerDownEvent event) {
    if (!_pressOnItem) _kind = event.kind;
    if (_pressOnItem) return;
    browser._focus.requestFocus();
    if (event.kind == PointerDeviceKind.touch ||
        event.buttons != kPrimaryMouseButton) {
      return;
    }
    _bandStart =
        event.localPosition +
        Offset(0, _scroll.hasClients ? _scroll.offset : 0.0);
    _bandEnd = null;
    final keys = HardwareKeyboard.instance;
    _bandBase =
        keys.isControlPressed || keys.isMetaPressed || keys.isShiftPressed
        ? {...tab.selection}
        : const {};
  }

  void _bgMove(PointerMoveEvent event, _Layout layout, double height) {
    final start = _bandStart;
    if (start == null || _pressOnItem) return;
    final offset = _scroll.hasClients ? _scroll.offset : 0.0;
    final end = event.localPosition + Offset(0, offset);
    if (_bandEnd == null && (end - start).distance < 6) return;
    setState(() => _bandEnd = end);
    _selectBand(layout);
    // Near an edge, keep scrolling while the pointer rests there.
    final y = event.localPosition.dy;
    final speed = y < 24
        ? -12.0
        : y > height - 24
        ? 12.0
        : 0.0;
    _edgeScroll?.cancel();
    if (speed != 0 && _scroll.hasClients) {
      _edgeScroll = Timer.periodic(const Duration(milliseconds: 30), (_) {
        if (!_scroll.hasClients || _bandEnd == null) return;
        final position = _scroll.position;
        final next = (position.pixels + speed).clamp(
          0.0,
          position.maxScrollExtent,
        );
        _scroll.jumpTo(next);
        setState(() => _bandEnd = _bandEnd! + Offset(0, speed));
        _selectBand(layout);
      });
    }
  }

  void _selectBand(_Layout layout) {
    final start = _bandStart;
    final end = _bandEnd;
    if (start == null || end == null) return;
    final rect = Rect.fromPoints(start, end);
    final ids = tab.place.trash
        ? [for (final t in tab.trashed) ResourceId(t.token)]
        : [for (final e in tab.entries) e.id];
    final hits = <ResourceId>{
      for (var i = 0; i < ids.length; i++)
        if (layout.rectOf(i).deflate(4).overlaps(rect)) ids[i],
    };
    tab.selectOnly({..._bandBase, ...hits});
  }

  void _bgUp(PointerUpEvent event) {
    _edgeScroll?.cancel();
    if (!mounted) return;
    final banded = _bandEnd != null;
    if (!_pressOnItem && !banded && _bandStart != null) tab.clearSelection();
    if (!_pressOnItem && event.kind == PointerDeviceKind.touch && !banded) {
      tab.clearSelection();
    }
    setState(() {
      _bandStart = null;
      _bandEnd = null;
    });
    _pressOnItem = false;
  }

  void _bgCancel() {
    _edgeScroll?.cancel();
    if (!mounted) return;
    setState(() {
      _bandStart = null;
      _bandEnd = null;
    });
    _pressOnItem = false;
  }

  // States.

  Widget? _state() {
    final l10n = context.desktopL10n;
    final status = browser.workspace.status(tab.source.id);
    if (!status.ready) {
      final access = status.state == SourceState.needsAccess;
      return _Message(
        icon: access ? LucideIcons.lock : LucideIcons.smartphone,
        title: access
            ? l10n.filesNeedsPermission(tab.source.label)
            : l10n.filesNotConnected(tab.source.label),
        body: access ? l10n.filesAllowAccessHint : l10n.filesReconnectHint,
        actions: [
          if (status.fix != null)
            Button(
              variant: ButtonVariant.primary,
              label: status.fixLabel ?? l10n.filesFix,
              mainAxisSize: MainAxisSize.min,
              onPressed: status.fix,
            ),
          Button(
            variant: ButtonVariant.secondary,
            label: l10n.filesTryAgain,
            mainAxisSize: MainAxisSize.min,
            onPressed: () => unawaited(tab.refresh()),
          ),
        ],
      );
    }
    final problem = tab.problem;
    if (problem != null && !tab.loaded) {
      final (icon, title, body) = switch (problem.kind) {
        FileProblemKind.denied => (
          LucideIcons.lock,
          l10n.filesNoPermissionFolder,
          null,
        ),
        FileProblemKind.notFound => (
          LucideIcons.folder,
          l10n.filesFolderGone,
          l10n.filesFolderGoneHint,
        ),
        FileProblemKind.disconnected => (
          LucideIcons.smartphone,
          l10n.filesNotConnected(tab.source.label),
          null,
        ),
        FileProblemKind.unsupported => (
          LucideIcons.ban,
          l10n.filesCantBrowse,
          null,
        ),
        _ => (
          LucideIcons.circleAlert,
          l10n.filesCantOpenFolder,
          l10n.filesCantOpenFolderHint,
        ),
      };
      return _Message(
        icon: icon,
        title: title,
        body: body,
        actions: [
          if (tab.canBack)
            Button(
              variant: ButtonVariant.secondary,
              label: l10n.filesGoBack,
              mainAxisSize: MainAxisSize.min,
              onPressed: tab.back,
            ),
          if (problem.kind == FileProblemKind.notFound &&
              tab.place.folder != tab.source.root)
            Button(
              variant: ButtonVariant.secondary,
              label: l10n.filesGoTo(tab.source.label),
              mainAxisSize: MainAxisSize.min,
              onPressed: () => browser._goFolder(tab.source, tab.source.root),
            ),
          Button(
            variant: ButtonVariant.primary,
            label: l10n.filesTryAgain,
            mainAxisSize: MainAxisSize.min,
            onPressed: () => unawaited(tab.refresh()),
          ),
        ],
      );
    }
    if (!tab.loaded) {
      return Center(
        child: _slow ? const FluffySpinner(size: 24) : const SizedBox.shrink(),
      );
    }
    if (tab.place.trash && tab.trashed.isEmpty) {
      return _Message(
        icon: LucideIcons.trash2,
        title: l10n.filesTrashEmpty,
        body: l10n.filesTrashEmptyHint,
      );
    }
    if (!tab.place.trash && tab.entries.isEmpty) {
      if (tab.filter.isNotEmpty) {
        return _Message(
          icon: LucideIcons.search,
          title: l10n.filesNoMatches(tab.filter),
        );
      }
      final hidden = tab.hiddenCount;
      return _Message(
        icon: LucideIcons.folderOpen,
        title: l10n.filesFolderEmpty,
        body: hidden > 0 ? l10n.filesHiddenNotShown(hidden) : null,
        actions: [
          if (tab.source.can(FileCapability.createFolder))
            Button(
              variant: ButtonVariant.secondary,
              label: l10n.filesNewFolder,
              mainAxisSize: MainAxisSize.min,
              onPressed: () => unawaited(browser._newFolder()),
            ),
          if (browser._canPasteInto(tab.source))
            Button(
              variant: ButtonVariant.secondary,
              label: browser._pasteLabel(),
              mainAxisSize: MainAxisSize.min,
              onPressed: browser._paste,
            ),
          if (hidden > 0)
            Button(
              variant: ButtonVariant.ghost,
              label: l10n.filesShowHidden,
              mainAxisSize: MainAxisSize.min,
              onPressed: () => browser._applySettings(
                tab.settings.copyWith(showHidden: true),
              ),
            ),
        ],
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    _watchLoading();
    _singleClick = FileOpenScope.singleClickOf(context);
    final message = _state();
    return LayoutBuilder(
      builder: (context, box) {
        final view = tab.place.trash ? FileView.details : tab.settings.view;
        final layout = _Layout.of(
          view,
          box.maxWidth,
          touch: _touch,
          grow: _grown(context, 0),
        );
        widget.onColumns(layout.columns);
        final count = tab.place.trash ? tab.trashed.length : tab.entries.length;
        final rows = (count / layout.columns).ceil();
        final header = view == FileView.details && message == null;
        Widget body =
            message ??
            ListView.builder(
              controller: _scroll,
              padding: EdgeInsets.fromLTRB(0, layout.top, 0, 24),
              itemExtent: layout.rowHeight,
              itemCount: rows,
              itemBuilder: (context, row) => Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(width: _Layout.padding),
                  for (
                    var i = row * layout.columns;
                    i < math.min(count, (row + 1) * layout.columns);
                    i++
                  )
                    SizedBox(
                      width: layout.tileWidth,
                      child: tab.place.trash
                          ? _trashRow(tab.trashed[i])
                          : _item(tab.entries[i], view),
                    ),
                ],
              ),
            );
        body = Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: _bgDown,
          onPointerMove: (event) =>
              _bgMove(event, layout, box.maxHeight - (header ? 30 : 0)),
          onPointerUp: _bgUp,
          onPointerCancel: (_) => _bgCancel(),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onSecondaryTapUp: (details) {
              if (_pressOnItem) return;
              tab.clearSelection();
              unawaited(
                browser.showMenu(
                  details.globalPosition,
                  browser.folderActions(tab),
                  context.desktopL10n.filesFolderActions,
                ),
              );
            },
            onLongPressStart: (details) {
              if (_pressOnItem || !_fingers) return;
              unawaited(
                browser.showMenu(
                  details.globalPosition,
                  browser.folderActions(tab),
                  context.desktopL10n.filesFolderActions,
                ),
              );
            },
            child: Stack(
              children: [
                Positioned.fill(child: body),
                if (_bandStart != null && _bandEnd != null)
                  Positioned.fromRect(
                    rect: Rect.fromPoints(_bandStart!, _bandEnd!).shift(
                      Offset(0, -(_scroll.hasClients ? _scroll.offset : 0.0)),
                    ),
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.palette.primary.withValues(alpha: .12),
                          border: Border.all(
                            color: context.palette.primary.withValues(
                              alpha: .6,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
        // The folder itself accepts drops on its empty space.
        if (!tab.place.trash && message == null) {
          final content = body;
          body = DragTarget<_DraggedFiles>(
            onWillAcceptWithDetails: (details) => !details.data.items.every(
              (i) =>
                  i.source.id == tab.source.id &&
                  tab.entries.any((e) => e.id == i.id),
            ),
            onAcceptWithDetails: (details) => browser._drop(
              details.data.items,
              tab.source,
              tab.place.folder,
              tab.title,
              copy: details.data.copy,
            ),
            builder: (context, candidates, _) => DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: candidates.isEmpty
                    ? null
                    : Border.all(color: context.palette.primary, width: 2),
              ),
              child: content,
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header) _detailsHeader(),
            Expanded(child: body),
          ],
        );
      },
    );
  }

  Widget _detailsHeader() {
    final palette = context.palette;
    final l10n = context.desktopL10n;
    final settings = tab.settings;
    final trash = tab.place.trash;
    Widget column(String label, FileSort? sort, {double? width}) {
      final active = sort != null && settings.sort == sort;
      final cell = DesktopButton(
        onPressed: sort == null || trash
            ? null
            : () => browser._applySettings(
                active
                    ? settings.copyWith(ascending: !settings.ascending)
                    : settings.copyWith(
                        sort: sort,
                        ascending: sort == FileSort.name,
                      ),
              ),
        semanticLabel: active
            ? (settings.ascending
                  ? context.desktopL10n.filesSortedAscending(label)
                  : context.desktopL10n.filesSortedDescending(label))
            : label,
        radius: 4,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                semanticsLabel: '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: palette.secondaryText,
                ),
              ),
            ),
            if (active)
              Icon(
                settings.ascending
                    ? LucideIcons.chevronUp
                    : LucideIcons.chevronDown,
                size: 12,
                color: palette.secondaryText,
              ),
          ],
        ),
      );
      if (width == null) return Expanded(child: Center(child: cell));
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.resizeColumn,
            child: GestureDetector(
              onHorizontalDragUpdate: sort == null
                  ? null
                  : (details) => setState(() {
                      _columnWidths[sort] =
                          (_columnWidths[sort]! - details.delta.dx).clamp(
                            60.0,
                            320.0,
                          );
                    }),
              child: Container(
                width: 5,
                height: 18,
                alignment: Alignment.center,
                child: Container(width: 1, color: palette.hairline),
              ),
            ),
          ),
          SizedBox(width: width, child: cell),
        ],
      );
    }

    return Container(
      height: _grown(context, 30),
      // Matches the rows: list padding, tile margin and tile padding.
      padding: const EdgeInsets.fromLTRB(9, 0, _Layout.padding + 9, 0),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: palette.hairline)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: trash
            ? [
                column(l10n.filesName, null),
                column(l10n.filesColumnFrom, null, width: 220),
                column(l10n.filesColumnDeleted, null, width: 150),
              ]
            : [
                column(l10n.filesName, FileSort.name),
                if (!widget.compact)
                  column(
                    l10n.filesDateModified,
                    FileSort.modified,
                    width: _columnWidths[FileSort.modified],
                  ),
                column(
                  l10n.filesSize,
                  FileSort.size,
                  width: _columnWidths[FileSort.size],
                ),
                if (!widget.compact)
                  column(
                    l10n.filesType,
                    FileSort.kind,
                    width: _columnWidths[FileSort.kind],
                  ),
              ],
      ),
    );
  }

  Widget _interactive({
    required ResourceId id,
    required FileRef? item,
    required Widget child,
    required String label,
    required bool selected,
  }) {
    final keyboardFocus = tab.focus == id;
    Widget result = Listener(
      onPointerDown: (event) => _down(event, id, item),
      onPointerUp: (event) => _up(event, id, item),
      child: GestureDetector(
        onSecondaryTapUp: (details) => _menuFor(details.globalPosition),
        onTap: () {
          if (_fingers) _tapTouch(id, item);
        },
        onLongPress: () {
          if (_fingers) _longPress(id);
        },
        child: Semantics(
          selected: selected,
          button: true,
          label: label,
          onTap: () =>
              item == null ? tab.click(id) : unawaited(browser._openItem(item)),
          onLongPress: () => tab.click(id, toggle: true),
          child: child,
        ),
      ),
    );
    if (keyboardFocus && !selected) {
      result = DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: roundedDecoration(
          BorderRadius.circular(8),
          side: BorderSide(
            color: context.palette.primary.withValues(alpha: .6),
          ),
        ),
        child: result,
      );
    }
    return result;
  }

  Widget _item(FileEntry entry, FileView view) {
    final palette = context.palette;
    final item = FileRef(tab.source, entry);
    final selected = tab.selection.contains(entry.id);
    final cut = browser.workspace.isCut(item);
    final renaming = tab.renaming == entry.id;
    final details = view == FileView.details;
    final grid = view == FileView.grid;
    final iconSize = grid
        ? 56.0
        : details
        ? 20.0
        : (_touch ? 30.0 : 22.0);
    final icon = _Thumbnail.supports(item)
        ? _Thumbnail(item: item, size: iconSize)
        : _ItemIcon(entry: entry, size: iconSize);
    final name = renaming
        ? _RenameField(
            name: entry.name,
            folder: entry.folder,
            centered: grid,
            onDone: (value) => unawaited(browser._commitRename(item, value)),
            onCancel: () {
              tab.stopRename();
              browser._focus.requestFocus();
            },
          )
        : Text(
            entry.name,
            semanticsLabel: '',
            maxLines: grid ? 2 : 1,
            textAlign: grid ? TextAlign.center : TextAlign.start,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              color: palette.onSurface,
              height: 1.25,
              fontWeight: FontWeight.w500,
            ),
          );
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    Widget tile = Container(
      margin: EdgeInsets.all(grid ? 3 : 1),
      padding: grid
          ? const EdgeInsets.fromLTRB(6, 8, 6, 4)
          : const EdgeInsets.symmetric(horizontal: 8),
      decoration: roundedDecoration(
        BorderRadius.circular(grid ? 10 : 6),
        color: selected ? palette.selected : null,
      ),
      child: Opacity(
        opacity: cut || entry.hidden ? .5 : 1,
        child: grid
            ? Column(
                children: [
                  SizedBox(height: 58, child: Center(child: icon)),
                  const SizedBox(height: 6),
                  Expanded(child: name),
                ],
              )
            : Row(
                children: [
                  icon,
                  const SizedBox(width: 10),
                  Expanded(child: name),
                  if (details) ...[
                    if (!widget.compact)
                      SizedBox(
                        width: _columnWidths[FileSort.modified]! + 5,
                        child: _Cell(
                          _date(entry.modified),
                          style: secondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    SizedBox(
                      width: _columnWidths[FileSort.size]! + 5,
                      child: _Cell(
                        entry.size == null ? '' : _size(entry.size!),
                        style: secondary,
                        maxLines: 1,
                      ),
                    ),
                    if (!widget.compact)
                      SizedBox(
                        width: _columnWidths[FileSort.kind]! + 5,
                        child: _Cell(
                          _kindLabel(entry),
                          style: secondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
    final label = FluffyL10n.join([
      entry.name,
      _kindLabel(entry),
      if (entry.size != null) _size(entry.size!),
      if (cut) desktopL10n().filesItemCut,
    ]);
    tile = _interactive(
      id: entry.id,
      item: item,
      child: tile,
      label: label,
      selected: selected,
    );
    if (entry.folder) {
      tile = _FolderDrop(target: item, browser: browser, child: tile);
    }
    if (_touch || renaming) return tile;
    final dragged = selected ? tab.selected : [item];
    return _SlopDraggable<_DraggedFiles>(
      data: _DraggedFiles(dragged),
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: _DragFeedback(
        label: dragged.length == 1
            ? entry.name
            : desktopL10n().filesItemCount(dragged.length),
        icon: entry.folder ? LucideIcons.folder : LucideIcons.file,
      ),
      onDragStarted: () {
        if (!tab.selection.contains(entry.id)) tab.click(entry.id);
      },
      child: tile,
    );
  }

  Widget _trashRow(TrashTicket ticket) {
    final palette = context.palette;
    final id = ResourceId(ticket.token);
    final selected = tab.selection.contains(id);
    final entry = FileEntry(
      id: id,
      name: ticket.name,
      folder: ticket.folder,
      size: ticket.size,
    );
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    final from = tab.source.pathOf(ticket.from) ?? '';
    final tile = Container(
      margin: const EdgeInsets.all(1),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: roundedDecoration(
        BorderRadius.circular(6),
        color: selected ? palette.selected : null,
      ),
      child: Row(
        children: [
          _ItemIcon(entry: entry, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              ticket.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ),
          SizedBox(
            width: 225,
            child: _Cell(
              from,
              style: secondary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            width: 155,
            child: _Cell(_date(ticket.trashed), style: secondary),
          ),
        ],
      ),
    );
    return _interactive(
      id: id,
      item: null,
      child: tile,
      label: desktopL10n().filesTrashedFrom(ticket.name, from),
      selected: selected,
    );
  }
}

/// A folder that accepts dropped items, highlighted while they hover.
class _FolderDrop extends StatefulWidget {
  const _FolderDrop({
    required this.target,
    required this.browser,
    required this.child,
  });

  final FileRef target;
  final _DesktopFileBrowserState browser;
  final Widget child;

  @override
  State<_FolderDrop> createState() => _FolderDropState();
}

class _FolderDropState extends State<_FolderDrop> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) => DragTarget<_DraggedFiles>(
    onWillAcceptWithDetails: (details) {
      final ok = !details.data.items.contains(widget.target);
      if (ok) setState(() => _hover = true);
      return ok;
    },
    onLeave: (_) => setState(() => _hover = false),
    onAcceptWithDetails: (details) {
      setState(() => _hover = false);
      widget.browser._drop(
        details.data.items,
        widget.target.source,
        widget.target.id,
        widget.target.entry.name,
        copy: details.data.copy,
      );
    },
    builder: (context, _, _) => DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: roundedDecoration(
        BorderRadius.circular(8),
        side: _hover
            ? BorderSide(color: context.palette.primary, width: 2)
            : BorderSide.none,
      ),
      child: widget.child,
    ),
  );
}

/// Inline name editing. The name without its extension starts selected.
class _RenameField extends StatefulWidget {
  const _RenameField({
    required this.name,
    required this.folder,
    required this.centered,
    required this.onDone,
    required this.onCancel,
  });

  final String name;
  final bool folder;
  final bool centered;
  final ValueChanged<String> onDone;
  final VoidCallback onCancel;

  @override
  State<_RenameField> createState() => _RenameFieldState();
}

class _RenameFieldState extends State<_RenameField> {
  late final _controller = TextEditingController(text: widget.name);
  final _node = FocusNode(debugLabel: 'Rename');
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    final dot = widget.name.lastIndexOf('.');
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: widget.folder || dot <= 0 ? widget.name.length : dot,
    );
    _node.addListener(() {
      if (!_node.hasFocus) _finish(true);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _node.requestFocus();
    });
  }

  void _finish(bool commit) {
    if (_finished) return;
    _finished = true;
    commit ? widget.onDone(_controller.text) : widget.onCancel();
  }

  @override
  void dispose() {
    _controller.dispose();
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Focus(
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape) {
          _finish(false);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: roundedDecoration(
          BorderRadius.circular(4),
          color: palette.surface,
          side: BorderSide(color: palette.primary),
        ),
        child: Semantics(
          label: context.desktopL10n.filesName,
          textField: true,
          child: EditableText(
            controller: _controller,
            focusNode: _node,
            style: TextStyle(fontSize: 13, color: palette.onSurface),
            cursorColor: palette.primary,
            backgroundCursorColor: palette.secondaryText,
            selectionColor: palette.primary.withValues(alpha: .3),
            textAlign: widget.centered ? TextAlign.center : TextAlign.start,
            maxLines: 1,
            onSubmitted: (_) => _finish(true),
          ),
        ),
      ),
    );
  }
}

/// A details column value, inset to line up with its header label.
class _Cell extends StatelessWidget {
  const _Cell(
    this.text, {
    required this.style,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  final String text;
  final TextStyle style;
  final int maxLines;
  final TextOverflow overflow;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 13),
    child: Text(text, style: style, maxLines: maxLines, overflow: overflow),
  );
}
