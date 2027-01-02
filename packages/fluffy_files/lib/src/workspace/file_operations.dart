part of 'file_workspace.dart';

/// Asks for the password of an archive. [wrong] says that the last one the
/// person gave wasn't right.
typedef PasswordAsker = Future<String?> Function(
  FileRef item, {
  required bool wrong,
});

enum OperationKind {
  copy,
  move,
  trash,
  delete,
  restore,
  purge,
  extract,
  compress,
}

enum OperationState { running, done, failed, cancelled }

enum ConflictChoice { replace, keepBoth, skip }

/// An item that would land on an existing one with the same name.
typedef FileConflict = ({
  FileRef item,
  FileSource target,
  ResourceId folder,

  /// Replacing a folder with a folder merges their contents.
  bool merge,
});

typedef ConflictAnswer = ({ConflictChoice choice, bool forAll});

/// Asks the user about one clash. Returning null cancels the operation.
typedef ConflictResolver = Future<ConflictAnswer?> Function(FileConflict);

/// An item that could not be processed, and why.
typedef FileFailure = ({String name, FileProblem problem});

/// A running or finished multi-item operation.
class FileOperation extends ChangeNotifier {
  FileOperation._(this.kind, this.names, this.targetLabel, int? totalBytes)
    : _totalBytes = totalBytes;

  final OperationKind kind;

  /// The names of the items, as the user selected them.
  final List<String> names;

  /// Where the items go, such as "Pixel 9 › Download", when they go anywhere.
  final String? targetLabel;
  int? _totalBytes;
  final _completer = Completer<void>();
  final _transfers = <FileTransfer>{};
  final _failures = <FileFailure>[];
  OperationState _state = OperationState.running;
  int _done = 0;
  int _bytes = 0;
  String? _current;
  bool _cancelled = false;

  OperationState get state => _state;
  int get total => names.length;
  int get done => _done;
  int get bytes => _bytes;

  /// The sum of the file sizes, where it's known. Folders are not counted.
  int? get totalBytes => _totalBytes;
  String? get current => _current;
  List<FileFailure> get failures => List.unmodifiable(_failures);
  bool get running => _state == OperationState.running;
  Future<void> get finished => _completer.future;

  void cancel() {
    if (!running) return;
    _cancelled = true;
    for (final transfer in _transfers) {
      transfer.cancel();
    }
    notifyListeners();
  }

  FileTransfer _transfer() {
    final transfer = FileTransfer(
      onProgress: (bytes) {
        _bytes += bytes;
        notifyListeners();
      },
      onTotal: (bytes) {
        _totalBytes = bytes;
        notifyListeners();
      },
    );
    if (_cancelled) transfer.cancel();
    _transfers.add(transfer);
    return transfer;
  }

  void _check() {
    if (_cancelled) throw const FileProblem(FileProblemKind.cancelled);
  }

  void _start(String name) {
    _current = name;
    notifyListeners();
  }

  void _step() {
    _done++;
    notifyListeners();
  }

  void _fail(String name, Object error) {
    _failures.add((name: name, problem: FileProblem.from(error)));
    notifyListeners();
  }

  void _finish() {
    _current = null;
    _transfers.clear();
    _state = _cancelled
        ? OperationState.cancelled
        : _failures.isEmpty
        ? OperationState.done
        : OperationState.failed;
    notifyListeners();
    if (!_completer.isCompleted) _completer.complete();
  }
}

/// A change [FileWorkspaceOperations.undo] can reverse.
enum FileUndo {
  newFolder,
  rename,
  trash,
  move,
  copy,
  extract,
  compress;

  /// What undoing it says, such as Undo move, in the language on screen.
  String get label {
    final l10n = filesL10n();
    return switch (this) {
      newFolder => l10n.filesUndoNewFolder,
      rename => l10n.filesUndoRename,
      trash => l10n.filesUndoTrash,
      move => l10n.filesUndoMove,
      copy => l10n.filesUndoCopy,
      extract => l10n.filesUndoExtract,
      compress => l10n.filesUndoCompress,
    };
  }
}

class _Undo {
  const _Undo(this.kind, this.run);

  final FileUndo kind;
  final Future<void> Function() run;
}

/// Copy, move, trash, delete, restore, rename and undo.
extension FileWorkspaceOperations on FileWorkspace {
  bool get canUndo => _undo.isNotEmpty;

  /// What [undo] would reverse.
  FileUndo? get undoKind => _undo.lastOrNull?.kind;

  /// Describes what [undo] would reverse, such as "Undo move", in the
  /// language on screen.
  String? get undoLabel => undoKind?.label;

  void clearFinished() {
    _operations.removeWhere((operation) => !operation.running);
    _notify();
  }

  /// Reverses the most recent undoable change. Returns the problem when the
  /// change can no longer be reversed safely.
  Future<FileProblem?> undo() async {
    final last = _undo.isEmpty ? null : _undo.removeLast();
    if (last == null) return null;
    _notify();
    try {
      await last.run();
      return null;
    } on Object catch (error) {
      return FileProblem.from(error);
    }
  }

  void _remember(FileUndo kind, Future<void> Function() run) {
    _undo.add(_Undo(kind, run));
    if (_undo.length > 20) _undo.removeAt(0);
    _notify();
  }

  Future<FileEntry> createFolder(
    FileSource source,
    ResourceId parent,
    String name,
  ) async {
    final folder = await source.createFolder(parent, name);
    _changed(source.id, parent);
    _remember(FileUndo.newFolder, () async {
      if ((await source.list(folder.id)).isNotEmpty) {
        throw FileProblem(FileProblemKind.busy, folder.id);
      }
      await source.delete(folder.id);
      _changed(source.id, parent);
    });
    return folder;
  }

  Future<FileEntry> rename(
    FileRef item,
    String name, {
    ResourceId? from,
  }) async {
    final old = item.entry.name;
    final renamed = await item.source.rename(item.id, name);
    final folder = from ?? item.source.root;
    _changed(item.source.id, folder);
    _remember(FileUndo.rename, () async {
      await item.source.rename(renamed.id, old);
      _changed(item.source.id, folder);
    });
    return renamed;
  }

  /// Copies [items] into [folder] of [target]. Within one source the source
  /// copies; across sources the data streams through this workspace.
  FileOperation copy(
    List<FileRef> items,
    FileSource target,
    ResourceId folder, {
    required ConflictResolver resolve,
    ResourceId? from,
    String? targetLabel,
  }) => _transfer(
    OperationKind.copy,
    items,
    target,
    folder,
    resolve,
    from,
    targetLabel,
  );

  /// Moves [items] into [folder] of [target]. Across sources this copies and
  /// then deletes the originals.
  FileOperation move(
    List<FileRef> items,
    FileSource target,
    ResourceId folder, {
    required ConflictResolver resolve,
    ResourceId? from,
    String? targetLabel,
  }) => _transfer(
    OperationKind.move,
    items,
    target,
    folder,
    resolve,
    from,
    targetLabel,
  );

  /// Pastes the clipboard into [folder]. A cut clears the clipboard.
  FileOperation? paste(
    FileSource target,
    ResourceId folder, {
    required ConflictResolver resolve,
    String? targetLabel,
  }) {
    final clip = _clipboard;
    if (clip == null) return null;
    if (clip.cut) {
      _clipboard = null;
      _notify();
    }
    return (clip.cut ? move : copy)(
      clip.items,
      target,
      folder,
      resolve: resolve,
      from: clip.from,
      targetLabel: targetLabel,
    );
  }

  FileOperation trash(List<FileRef> items, {ResourceId? from}) {
    final operation = _begin(OperationKind.trash, items, null);
    final tickets = <(FileSource, TrashTicket)>[];
    _run(_sourceOf(items), operation, () async {
      for (final item in items) {
        operation._check();
        operation._start(item.entry.name);
        try {
          final ticket = await item.source.trash(item.id);
          tickets.add((item.source, ticket));
          _changed(item.source.id, item.folder ?? from ?? ticket.from);
        } on Object catch (error) {
          if (error is FileProblem && error.kind == FileProblemKind.cancelled) {
            rethrow;
          }
          operation._fail(item.entry.name, error);
        }
        operation._step();
      }
      final restorable = tickets
          .where((t) => t.$1.can(FileCapability.restore))
          .toList();
      if (restorable.isNotEmpty) {
        _remember(FileUndo.trash, () async {
          for (final (source, ticket) in restorable.reversed) {
            await source.restore(ticket);
            _changed(source.id, ticket.from);
          }
        });
      }
    });
    return operation;
  }

  FileOperation delete(List<FileRef> items, {ResourceId? from}) {
    final operation = _begin(OperationKind.delete, items, null);
    _run(_sourceOf(items), operation, () async {
      for (final item in items) {
        operation._check();
        operation._start(item.entry.name);
        try {
          await item.source.delete(item.id);
          _changed(item.source.id, item.folder ?? from ?? item.source.root);
        } on Object catch (error) {
          operation._fail(item.entry.name, error);
        }
        operation._step();
      }
    });
    return operation;
  }

  FileOperation restore(FileSource source, List<TrashTicket> tickets) {
    final operation = FileOperation._(
      OperationKind.restore,
      [for (final ticket in tickets) ticket.name],
      null,
      null,
    );
    _operations.add(operation);
    _notify();
    _run(source.id, operation, () async {
      for (final ticket in tickets) {
        operation._check();
        operation._start(ticket.name);
        try {
          await source.restore(ticket);
          _changed(source.id, ticket.from);
        } on Object catch (error) {
          operation._fail(ticket.name, error);
        }
        operation._step();
      }
    });
    return operation;
  }

  FileOperation purge(FileSource source, List<TrashTicket> tickets) {
    final operation = FileOperation._(
      OperationKind.purge,
      [for (final ticket in tickets) ticket.name],
      null,
      null,
    );
    _operations.add(operation);
    _notify();
    _run(source.id, operation, () async {
      for (final ticket in tickets) {
        operation._check();
        operation._start(ticket.name);
        try {
          await source.purge(ticket);
        } on Object catch (error) {
          operation._fail(ticket.name, error);
        }
        operation._step();
      }
    });
    return operation;
  }

  /// Unpacks each of the archives [items] into the folder it's in: its own
  /// where a search found it, else [folder]. One with a password asks for it
  /// with [password], again after a wrong one: null gives up. The one that
  /// opened an archive is tried on the next.
  FileOperation extract(
    List<FileRef> items,
    ResourceId folder, {
    PasswordAsker? password,
    void Function(FileEntry made)? onMade,
  }) {
    final operation = _begin(OperationKind.extract, items, null);
    final made = <(FileSource, ResourceId, ResourceId)>[];
    String? known;
    Future<FileEntry> unpack(FileRef item, ResourceId into) async {
      for (var asked = false; ; asked = true) {
        try {
          return await item.source.extract(
            item.id,
            into,
            password: known,
            transfer: operation._transfer(),
          );
        } on FileProblem catch (problem) {
          final wrong = problem.kind == FileProblemKind.wrongPassword;
          if (password == null ||
              !wrong && problem.kind != FileProblemKind.locked) {
            rethrow;
          }
          known = await password(item, wrong: wrong && asked);
          if (known == null) {
            throw const FileProblem(FileProblemKind.cancelled);
          }
          operation._check();
        }
      }
    }

    _run(_sourceOf(items), operation, () async {
      try {
        for (final item in items) {
          operation._check();
          operation._start(item.entry.name);
          final into = item.folder ?? folder;
          try {
            final entry = await unpack(item, into);
            made.add((item.source, entry.id, into));
            _changed(item.source.id, into);
            onMade?.call(entry);
          } on Object catch (error) {
            if (error is FileProblem &&
                error.kind == FileProblemKind.cancelled) {
              rethrow;
            }
            operation._fail(item.entry.name, error);
          }
          operation._step();
        }
      } finally {
        _rememberMade(FileUndo.extract, made);
      }
    });
    return operation;
  }

  /// Packs [items], all from one source, into the ZIP file [name] in
  /// [folder].
  FileOperation compress(
    List<FileRef> items,
    ResourceId folder,
    String name, {
    void Function(FileEntry made)? onMade,
  }) {
    final operation = _begin(OperationKind.compress, items, null);
    _run(_sourceOf(items), operation, () async {
      operation._check();
      operation._start(name);
      final source = items.first.source;
      try {
        final entry = await source.compress(
          [for (final item in items) item.id],
          folder,
          name,
          transfer: operation._transfer(),
        );
        _changed(source.id, folder);
        _rememberMade(FileUndo.compress, [(source, entry.id, folder)]);
        onMade?.call(entry);
      } on Object catch (error) {
        if (error is FileProblem && error.kind == FileProblemKind.cancelled) {
          rethrow;
        }
        operation._fail(name, error);
      }
      operation._done = operation.total;
    });
    return operation;
  }

  /// Undoing what made new items moves them to the trash, where there is one.
  void _rememberMade(
    FileUndo kind,
    List<(FileSource, ResourceId, ResourceId)> made,
  ) {
    if (made.isEmpty) return;
    _remember(kind, () async {
      for (final (source, id, folder) in made.reversed) {
        if (source.can(FileCapability.trash)) {
          await source.trash(id);
        } else {
          await source.delete(id);
        }
        _changed(source.id, folder);
      }
    });
  }

  static SourceId _sourceOf(List<FileRef> items) =>
      items.firstOrNull?.source.id ?? const SourceId('');

  FileOperation _begin(
    OperationKind kind,
    List<FileRef> items,
    String? targetLabel,
  ) {
    final sizes = items.map(
      (item) => item.entry.folder ? null : item.entry.size,
    );
    final known =
        items.every((item) => !item.entry.folder) &&
        sizes.every((size) => size != null);
    final operation = FileOperation._(
      kind,
      [for (final item in items) item.entry.name],
      targetLabel,
      known ? sizes.fold<int>(0, (sum, size) => sum + size!) : null,
    );
    _operations.add(operation);
    _notify();
    return operation;
  }

  /// Runs operations for the same source one after another.
  void _run(
    SourceId queue,
    FileOperation operation,
    Future<void> Function() body,
  ) {
    final previous = _queues[queue] ?? Future<void>.value();
    final next = previous.then((_) async {
      try {
        if (!_disposed) await body();
      } on Object catch (_) {
        // Cancellation ends the loop; failures were recorded per item.
      } finally {
        operation._finish();
        _notify();
      }
    });
    _queues[queue] = next;
  }

  FileOperation _transfer(
    OperationKind kind,
    List<FileRef> items,
    FileSource target,
    ResourceId folder,
    ConflictResolver resolve,
    ResourceId? from,
    String? targetLabel,
  ) {
    final operation = _begin(kind, items, targetLabel);
    final move = kind == OperationKind.move;
    final created = <(FileSource, ResourceId, FileRef, String)>[];
    ConflictAnswer? always;

    Future<ConflictAnswer?> ask(FileConflict conflict) async {
      if (always case final answer?) return answer;
      final answer = await resolve(conflict);
      if (answer != null && answer.forAll) always = answer;
      return answer;
    }

    _run(target.id, operation, () async {
      for (final item in items) {
        operation._check();
        operation._start(item.entry.name);
        try {
          final home = item.folder ?? from;
          final sameFolder = item.source.id == target.id && home == folder;
          if (move && sameFolder) {
            operation._step();
            continue;
          }
          final placed = await _place(
            operation,
            item,
            target,
            folder,
            move: move,
            ask: ask,
            // Copying into the folder it came from keeps both, as expected.
            keepBoth: sameFolder,
          );
          if (placed != null) {
            created.add((target, placed.id, item, item.entry.name));
          }
          _changed(target.id, folder);
          if (move) _changed(item.source.id, home ?? item.source.root);
        } on FileProblem catch (problem) {
          if (problem.kind == FileProblemKind.cancelled) rethrow;
          operation._fail(item.entry.name, problem);
        } on Object catch (error) {
          operation._fail(item.entry.name, error);
        }
        operation._step();
      }
    });

    unawaited(
      operation.finished.then((_) {
        if (created.isEmpty) return;
        final sameSource = created.every((c) => c.$3.source.id == target.id);
        final known = from != null || created.every((c) => c.$3.folder != null);
        if (move && sameSource && known) {
          _remember(FileUndo.move, () async {
            for (final (source, id, original, name) in created.reversed) {
              final home = original.folder ?? from!;
              await source.move(id, home, name: name);
              _changed(original.source.id, home);
            }
            _changed(target.id, folder);
          });
        } else if (!move) {
          _rememberMade(FileUndo.copy, [
            for (final (source, id, _, _) in created) (source, id, folder),
          ]);
        }
      }),
    );
    return operation;
  }

  /// Places one item, resolving name clashes. Returns null when skipped.
  Future<FileEntry?> _place(
    FileOperation operation,
    FileRef item,
    FileSource target,
    ResourceId folder, {
    required bool move,
    required Future<ConflictAnswer?> Function(FileConflict) ask,
    bool keepBoth = false,
    String? name,
  }) async {
    final same = item.source.id == target.id;
    try {
      if (same && move) {
        return await target.move(item.id, folder, name: name);
      }
      if (same) {
        return await target.copy(
          item.id,
          folder,
          name: name,
          transfer: operation._transfer(),
        );
      }
      final copied = await _stream(
        operation,
        item,
        target,
        folder,
        name ?? item.entry.name,
      );
      if (move) await item.source.delete(item.id);
      return copied;
    } on FileProblem catch (problem) {
      if (problem.kind != FileProblemKind.exists) rethrow;
      final existing = (await target.list(folder))
          .where(
            (e) =>
                e.name.toLowerCase() == (name ?? item.entry.name).toLowerCase(),
          )
          .firstOrNull;
      final merge = item.entry.folder && (existing?.folder ?? false);
      final answer = keepBoth
          ? (choice: ConflictChoice.keepBoth, forAll: false)
          : await ask((
              item: item,
              target: target,
              folder: folder,
              merge: merge,
            ));
      if (answer == null) {
        operation.cancel();
        throw const FileProblem(FileProblemKind.cancelled);
      }
      switch (answer.choice) {
        case ConflictChoice.skip:
          return null;
        case ConflictChoice.keepBoth:
          return _place(
            operation,
            item,
            target,
            folder,
            move: move,
            ask: ask,
            name: await _freeName(target, folder, name ?? item.entry.name),
          );
        case ConflictChoice.replace when merge && existing != null:
          for (final child in await item.source.list(item.id)) {
            operation._check();
            await _place(
              operation,
              FileRef(item.source, child),
              target,
              existing.id,
              move: move,
              ask: ask,
            );
          }
          if (move && (await item.source.list(item.id)).isEmpty) {
            await item.source.delete(item.id);
          }
          return null;
        case ConflictChoice.replace:
          if (existing == null) rethrow;
          if (existing.id == item.id && same) return null;
          if (target.can(FileCapability.trash)) {
            await target.trash(existing.id);
          } else {
            await target.delete(existing.id);
          }
          return _place(
            operation,
            item,
            target,
            folder,
            move: move,
            ask: ask,
            name: name,
          );
      }
    }
  }

  /// Copies across sources by streaming. A failure removes what was made.
  Future<FileEntry> _stream(
    FileOperation operation,
    FileRef item,
    FileSource target,
    ResourceId folder,
    String name,
  ) async {
    operation._check();
    if (!item.entry.folder) {
      return target.write(
        folder,
        name,
        item.source.openRead(item.id),
        length: item.entry.size,
        transfer: operation._transfer(),
      );
    }
    final created = await target.createFolder(folder, name);
    try {
      for (final child in await item.source.list(item.id)) {
        await _stream(
          operation,
          FileRef(item.source, child),
          target,
          created.id,
          child.name,
        );
      }
    } catch (_) {
      await target.delete(created.id).catchError((Object _) {});
      rethrow;
    }
    return created;
  }

  static Future<String> _freeName(
    FileSource target,
    ResourceId folder,
    String name,
  ) async {
    final taken = {
      for (final entry in await target.list(folder)) entry.name.toLowerCase(),
    };
    final dot = name.lastIndexOf('.');
    final stem = dot > 0 ? name.substring(0, dot) : name;
    final ext = dot > 0 ? name.substring(dot) : '';
    for (var n = 2; ; n++) {
      final candidate = '$stem ($n)$ext';
      if (!taken.contains(candidate.toLowerCase())) return candidate;
    }
  }
}
