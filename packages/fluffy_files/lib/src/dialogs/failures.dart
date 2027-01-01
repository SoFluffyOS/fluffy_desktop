import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../common/formatting.dart';
import '../l10n.dart';
import '../workspace/file_workspace.dart';

Future<void> showFailures(BuildContext context, FileOperation operation) =>
    DialogCard.show<void>(
      context,
      builder: (context) => DesktopDialog(
        title: _failureTitle(operation),
        maxWidth: 480,
        actions: DialogActions(
          primary: DialogActions.button(
            label: context.filesL10n.ok,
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
                        problemText(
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
  final l10n = filesL10n();
  final kind = operationKindLabel(operation.kind);
  // Several items make one ZIP file, so they fail as one.
  if (operation.kind != OperationKind.compress &&
      operation.failures.length < operation.total) {
    return l10n.filesFailedSome(kind, operation.failures.length);
  }
  return operation.total == 1
      ? l10n.filesFailedOne(kind, operation.names.single)
      : l10n.filesFailedAll(kind);
}

/// [kind] as the messages' select names it. Not shown.
String operationKindLabel(OperationKind kind) => switch (kind) {
  OperationKind.copy => 'copy',
  OperationKind.move => 'move',
  OperationKind.trash => 'trash',
  OperationKind.delete || OperationKind.purge => 'delete',
  OperationKind.restore => 'restore',
  OperationKind.extract => 'extract',
  OperationKind.compress => 'compress',
};
