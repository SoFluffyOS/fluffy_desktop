part of 'file_browser.dart';

/// Counts and selection on the left, running operations on the right.
class _StatusBar extends StatelessWidget {
  const _StatusBar({
    required this.state,
    required this.tab,
    required this.compact,
  });

  final _DesktopFileBrowserState state;
  final _FileTab tab;
  final bool compact;

  String _summary() {
    final l10n = desktopL10n();
    if (tab.place.trash) {
      final selected = tab.selectedTrash;
      if (selected.isNotEmpty) {
        return l10n.filesSelectedOf(tab.trashed.length, selected.length);
      }
      return l10n.filesItemCount(tab.trashed.length);
    }
    final selected = tab.selected;
    if (selected.isNotEmpty) {
      final bytes = selected
          .where((i) => !i.entry.folder)
          .fold<int>(0, (sum, i) => sum + (i.entry.size ?? 0));
      final hasFiles = selected.any((i) => !i.entry.folder);
      return [
        l10n.filesSelectedOf(tab.entries.length, selected.length),
        if (hasFiles) _size(bytes),
      ].join(' · ');
    }
    final hidden = tab.hiddenCount;
    return [
      l10n.filesItemCount(tab.entries.length),
      if (hidden > 0) l10n.filesHiddenCount(hidden),
      if (tab.filter.isNotEmpty) l10n.filesFiltered,
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final operations = state.workspace.operations;
    final readOnly =
        !tab.place.trash &&
        !tab.source.can(FileCapability.write) &&
        !tab.source.can(FileCapability.createFolder);
    final inset = MediaQuery.paddingOf(context).bottom;
    return Container(
      // As tall as the selection bar that takes its place on a phone.
      height: _grown(context, compact ? _barHeight : 28) + inset,
      padding: EdgeInsets.fromLTRB(12, 0, 12, inset),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: palette.hairline)),
      ),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                tab.loaded ? _summary() : '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: palette.secondaryText),
              ),
            ),
          ),
          if (readOnly)
            Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: [
                    Icon(
                      LucideIcons.lock,
                      size: 12,
                      color: palette.secondaryText,
                    ),
                    Flexible(
                      child: Text(
                        context.desktopL10n.filesReadOnly,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (operations.isNotEmpty)
            Flexible(
              child: _OperationsChip(state: state, operations: operations),
            ),
        ],
      ),
    );
  }
}

class _OperationsChip extends StatefulWidget {
  const _OperationsChip({required this.state, required this.operations});

  final _DesktopFileBrowserState state;
  final List<FileOperation> operations;

  @override
  State<_OperationsChip> createState() => _OperationsChipState();
}

class _OperationsChipState extends State<_OperationsChip> {
  final _portal = OverlayPortalController();
  final _link = LayerLink();
  List<FileOperation> _watched = const [];

  @override
  void initState() {
    super.initState();
    _watch();
  }

  @override
  void didUpdateWidget(_OperationsChip old) {
    super.didUpdateWidget(old);
    _watch();
  }

  void _watch() {
    for (final operation in _watched) {
      operation.removeListener(_changed);
    }
    _watched = widget.operations;
    for (final operation in _watched) {
      operation.addListener(_changed);
    }
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final operation in _watched) {
      operation.removeListener(_changed);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final running = widget.operations.where((o) => o.running).toList();
    final failed = widget.operations.any(
      (o) => o.state == OperationState.failed,
    );
    final l10n = context.desktopL10n;
    final label = running.isEmpty
        ? (failed ? l10n.filesSomeFailed : l10n.filesOperationsDone)
        : running.length == 1
        ? _title(running.single)
        : l10n.filesOperationsCount(running.length);
    final progress = running.isEmpty
        ? null
        : running.map(_fraction).fold<double>(0, (a, b) => a + b) /
              running.length;
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: (context) => Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _portal.hide,
              ),
            ),
            CompositedTransformFollower(
              link: _link,
              targetAnchor: Alignment.topRight,
              followerAnchor: Alignment.bottomRight,
              offset: const Offset(0, -6),
              child: _OperationsPanel(
                operations: widget.operations,
                onClear: () {
                  widget.state.workspace.clearFinished();
                  if (widget.state.workspace.operations.isEmpty) _portal.hide();
                },
                onFailures: (operation) =>
                    unawaited(_showFailures(context, operation)),
              ),
            ),
          ],
        ),
        child: DesktopButton(
          onPressed: _portal.toggle,
          semanticLabel: l10n.filesOperationsStatus(label),
          radius: 6,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              if (running.isNotEmpty)
                const FluffySpinner(size: 12)
              else
                Icon(
                  failed ? LucideIcons.circleAlert : LucideIcons.check,
                  size: 13,
                  color: failed ? palette.error : palette.secondaryText,
                ),
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 220),
                  child: Text(
                    label,
                    semanticsLabel: '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: palette.onSurface),
                  ),
                ),
              ),
              if (progress != null)
                SizedBox(
                  width: 48,
                  child: FluffyProgressBar(value: progress, minHeight: 3),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

double _fraction(FileOperation operation) {
  final total = operation.totalBytes;
  if (total != null && total > 0) return (operation.bytes / total).clamp(0, 1);
  return operation.total == 0 ? 0 : operation.done / operation.total;
}

/// What [operation] does or did, such as Copying "Report.pdf" to Pixel 9.
String _title(FileOperation operation) {
  final l10n = desktopL10n();
  final step = _step(operation);
  final target = operation.targetLabel;
  // Only copies and moves name where the items go.
  final to =
      target != null &&
      (operation.kind == OperationKind.copy ||
          operation.kind == OperationKind.move);
  if (operation.total == 1) {
    final name = operation.names.single;
    return to
        ? l10n.filesOperationOneTo(step, name, target)
        : l10n.filesOperationOne(step, name);
  }
  return to
      ? l10n.filesOperationManyTo(step, operation.total, target)
      : l10n.filesOperationMany(step, operation.total);
}

/// What [operation] does, and whether it still runs, as the messages'
/// select names it. Not shown.
String _step(FileOperation operation) {
  final running = operation.running;
  return switch (operation.kind) {
    OperationKind.copy => running ? 'copying' : 'copied',
    OperationKind.move => running ? 'moving' : 'moved',
    OperationKind.trash => running ? 'trashing' : 'trashed',
    OperationKind.delete ||
    OperationKind.purge => running ? 'deleting' : 'deleted',
    OperationKind.restore => running ? 'restoring' : 'restored',
  };
}

class _OperationsPanel extends StatelessWidget {
  const _OperationsPanel({
    required this.operations,
    required this.onClear,
    required this.onFailures,
  });

  final List<FileOperation> operations;
  final VoidCallback onClear;
  final ValueChanged<FileOperation> onFailures;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.desktopL10n;
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    return Semantics(
      container: true,
      label: l10n.filesOperations,
      child: Container(
        width: 340,
        constraints: const BoxConstraints(maxHeight: 360),
        decoration: roundedDecoration(
          BorderRadius.circular(12),
          color: palette.raised,
          side: BorderSide(color: palette.hairline),
          shadows: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 8, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.filesOperationsHeading,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (operations.any((o) => !o.running))
                    Button(
                      variant: ButtonVariant.ghost,
                      label: l10n.filesClearFinished,
                      mainAxisSize: MainAxisSize.min,
                      onPressed: onClear,
                    ),
                ],
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(14, 0, 8, 12),
                children: [
                  for (final operation in operations.reversed)
                    ListenableBuilder(
                      listenable: operation,
                      builder: (context, _) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 4,
                                children: [
                                  Text(
                                    _title(operation),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  if (operation.running) ...[
                                    FluffyProgressBar(
                                      value: _fraction(operation),
                                      minHeight: 4,
                                    ),
                                    Text(
                                      [
                                        l10n.filesProgressItems(
                                          operation.done,
                                          operation.total,
                                        ),
                                        if (operation.totalBytes != null &&
                                            operation.totalBytes! > 0)
                                          l10n.filesProgressBytes(
                                            _size(operation.bytes),
                                            _size(operation.totalBytes!),
                                          ),
                                        if (operation.current != null)
                                          operation.current!,
                                      ].join(' · '),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: secondary,
                                    ),
                                  ] else
                                    Text(
                                      switch (operation.state) {
                                        OperationState.cancelled =>
                                          l10n.filesStoppedAfter(
                                            operation.done,
                                          ),
                                        OperationState.failed =>
                                          l10n.filesFailedSome(
                                            _kind(operation.kind),
                                            operation.failures.length,
                                          ),
                                        _ => l10n.filesFinished,
                                      },
                                      style:
                                          operation.state ==
                                              OperationState.failed
                                          ? secondary.copyWith(
                                              color: palette.error,
                                            )
                                          : secondary,
                                    ),
                                ],
                              ),
                            ),
                            if (operation.running)
                              DesktopIconButton(
                                label: l10n.filesStop,
                                icon: LucideIcons.x,
                                color: palette.secondaryText,
                                size: 28,
                                onPressed: operation.cancel,
                              )
                            else if (operation.failures.isNotEmpty)
                              Button(
                                variant: ButtonVariant.ghost,
                                label: l10n.filesShowDetails,
                                mainAxisSize: MainAxisSize.min,
                                onPressed: () => onFailures(operation),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The height of the bar under the folder on a phone, with or without a
/// selection.
const _barHeight = 40.0;
