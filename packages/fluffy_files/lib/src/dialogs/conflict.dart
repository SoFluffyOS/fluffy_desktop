import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../common/formatting.dart';
import '../common/item_icon.dart';
import '../l10n.dart';
import '../workspace/file_workspace.dart';

Future<ConflictAnswer?> askConflict(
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
            ItemIcon(entry: entry, size: 32),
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
                        formatSize(entry.size!),
                      if (entry.modified != null) formatDate(entry.modified),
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
    final l10n = context.filesL10n;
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
