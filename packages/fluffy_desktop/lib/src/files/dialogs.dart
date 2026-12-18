part of 'file_browser.dart';

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
  bool destructive = false,
}) async {
  final ok = await DialogCard.show<bool>(
    context,
    builder: (context) => DesktopDialog(
      title: title,
      maxWidth: 440,
      actions: DialogActions(
        cancel: DialogActions.button(
          label: context.desktopL10n.cancel,
          onPressed: () => Navigator.pop(context, false),
        ),
        primary: DialogActions.button(
          label: action,
          isPrimary: true,
          isDestructive: destructive,
          onPressed: () => Navigator.pop(context, true),
        ),
      ),
      child: Text(body, style: const TextStyle(fontWeight: FontWeight.w400)),
    ),
  );
  return ok ?? false;
}

void _notice(BuildContext context, String message) {
  unawaited(
    DialogCard.show<void>(
      context,
      builder: (context) => DesktopDialog(
        maxWidth: 420,
        actions: DialogActions(
          primary: DialogActions.button(
            label: context.desktopL10n.ok,
            isPrimary: true,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
    ),
  );
}

Future<void> _showFailures(BuildContext context, FileOperation operation) =>
    DialogCard.show<void>(
      context,
      builder: (context) => DesktopDialog(
        title: _failureTitle(operation),
        maxWidth: 480,
        actions: DialogActions(
          primary: DialogActions.button(
            label: context.desktopL10n.ok,
            isPrimary: true,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 260),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final failure in operation.failures)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        failure.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        _problemText(
                          failure.problem,
                          name: failure.name,
                          source: operation.targetLabel,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: context.palette.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );

/// What went wrong with [operation], as a heading: the one item or all of
/// them couldn't be handled, or some of them.
String _failureTitle(FileOperation operation) {
  final l10n = desktopL10n();
  final kind = _kind(operation.kind);
  if (operation.failures.length < operation.total) {
    return l10n.filesFailedSome(kind, operation.failures.length);
  }
  return operation.total == 1
      ? l10n.filesFailedOne(kind, operation.names.single)
      : l10n.filesFailedAll(kind);
}

/// [kind] as the messages' select names it. Not shown.
String _kind(OperationKind kind) => switch (kind) {
  OperationKind.copy => 'copy',
  OperationKind.move => 'move',
  OperationKind.trash => 'trash',
  OperationKind.delete || OperationKind.purge => 'delete',
  OperationKind.restore => 'restore',
};

Future<ConflictAnswer?> _askConflict(
  BuildContext context,
  FileConflict conflict,
) async {
  FileEntry? existing;
  try {
    final id = (await conflict.target.list(conflict.folder))
        .where(
          (e) => e.name.toLowerCase() == conflict.item.entry.name.toLowerCase(),
        )
        .firstOrNull;
    existing = id;
  } on Object {
    existing = null;
  }
  if (!context.mounted) return null;
  return DialogCard.show<ConflictAnswer>(
    context,
    barrierDismissible: false,
    builder: (context) =>
        _ConflictDialog(conflict: conflict, existing: existing),
  );
}

class _ConflictDialog extends StatefulWidget {
  const _ConflictDialog({required this.conflict, required this.existing});

  final FileConflict conflict;
  final FileEntry? existing;

  @override
  State<_ConflictDialog> createState() => _ConflictDialogState();
}

class _ConflictDialogState extends State<_ConflictDialog> {
  bool _forAll = false;

  void _answer(ConflictChoice choice) =>
      Navigator.pop<ConflictAnswer>(context, (choice: choice, forAll: _forAll));

  Widget _side(String label, FileEntry entry) {
    final palette = context.palette;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: roundedDecoration(
          BorderRadius.circular(10),
          color: palette.well,
        ),
        child: Row(
          spacing: 10,
          children: [
            _ItemIcon(entry: entry, size: 32),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    [
                      if (entry.size != null && !entry.folder)
                        _size(entry.size!),
                      if (entry.modified != null) _date(entry.modified),
                    ].join(' · '),
                    style: TextStyle(
                      fontSize: 12,
                      color: palette.secondaryText,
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

  @override
  Widget build(BuildContext context) {
    final conflict = widget.conflict;
    final entry = conflict.item.entry;
    final existing = widget.existing;
    final palette = context.palette;
    final incoming = entry.modified;
    final there = existing?.modified;
    final incomingNewer =
        incoming != null && there != null && incoming.isAfter(there);
    final thereNewer =
        incoming != null && there != null && there.isAfter(incoming);
    final l10n = context.desktopL10n;
    return DesktopDialog(
      title: entry.folder && conflict.merge
          ? l10n.filesConflictFolder(entry.name)
          : l10n.filesConflictItem(entry.name),
      maxWidth: 500,
      actions: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          DesktopButton(
            onPressed: () => setState(() => _forAll = !_forAll),
            semanticLabel: l10n.filesConflictForAll,
            radius: 6,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Semantics(
              checked: _forAll,
              child: Row(
                spacing: 8,
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: roundedDecoration(
                      BorderRadius.circular(4),
                      color: _forAll ? palette.primary : null,
                      side: BorderSide(
                        color: _forAll
                            ? palette.primary
                            : palette.secondaryText,
                        width: 1.5,
                      ),
                    ),
                    child: _forAll
                        ? Icon(
                            LucideIcons.check,
                            size: 13,
                            color: palette.surface,
                          )
                        : null,
                  ),
                  Text(
                    l10n.filesConflictForAll,
                    semanticsLabel: '',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              DialogActions.button(
                label: l10n.cancel,
                onPressed: () => Navigator.pop(context),
              ),
              DialogActions.button(
                label: l10n.filesSkip,
                onPressed: () => _answer(ConflictChoice.skip),
              ),
              DialogActions.button(
                label: l10n.filesKeepBoth,
                onPressed: () => _answer(ConflictChoice.keepBoth),
              ),
              DialogActions.button(
                label: conflict.merge ? l10n.filesMerge : l10n.filesReplace,
                isPrimary: true,
                onPressed: () => _answer(ConflictChoice.replace),
              ),
            ],
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Text(
            conflict.merge ? l10n.filesMergeHint : l10n.filesReplaceHint,
            style: TextStyle(fontSize: 13, color: palette.secondaryText),
          ),
          if (existing != null)
            Row(
              spacing: 8,
              children: [
                _side(
                  incomingNewer ? l10n.filesIncomingNewer : l10n.filesIncoming,
                  entry,
                ),
                _side(
                  thereNewer
                      ? l10n.filesAlreadyHereNewer
                      : l10n.filesAlreadyHere,
                  existing,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
