import '../l10n.dart';
import '../workspace/file_workspace.dart';

/// How an operation shows, here and in a host's own notices.
extension FileOperationText on FileOperation {
  /// How far it is, from 0 to 1: by its bytes where their sum is known, else
  /// by its items.
  double get fraction {
    final all = totalBytes;
    if (all != null && all > 0) return (bytes / all).clamp(0, 1);
    return total == 0 ? 0 : done / total;
  }

  /// What it does or did, such as Copying "Report.pdf" to Pixel 9, in the
  /// language on screen.
  String get title {
    final l10n = filesL10n();
    final target = targetLabel;
    // Only copies and moves name where the items go.
    final to =
        target != null &&
        (kind == OperationKind.copy || kind == OperationKind.move);
    if (total == 1) {
      final name = names.single;
      return to
          ? l10n.filesOperationOneTo(_step, name, target)
          : l10n.filesOperationOne(_step, name);
    }
    return to
        ? l10n.filesOperationManyTo(_step, total, target)
        : l10n.filesOperationMany(_step, total);
  }

  /// What it does, or did once all of it is done, as the messages' select
  /// names it. Not shown.
  String get _step {
    final running = state != OperationState.done;
    return switch (kind) {
      OperationKind.copy => running ? 'copying' : 'copied',
      OperationKind.move => running ? 'moving' : 'moved',
      OperationKind.trash => running ? 'trashing' : 'trashed',
      OperationKind.delete ||
      OperationKind.purge => running ? 'deleting' : 'deleted',
      OperationKind.restore => running ? 'restoring' : 'restored',
      OperationKind.extract => running ? 'extracting' : 'extracted',
      OperationKind.compress => running ? 'compressing' : 'compressed',
    };
  }
}
