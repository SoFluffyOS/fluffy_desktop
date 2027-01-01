import 'dart:io';

import 'package:fluffy_files/fluffy_files.dart';
import 'package:fluffy_local_files/fluffy_local_files.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory sandbox;
  late LocalFileSource phone;
  late LocalFileSource laptop;
  late FileWorkspace workspace;

  String path(LocalFileSource source, String relative) =>
      p.join(source.rootPath, relative);

  Future<void> file(
    LocalFileSource source,
    String relative,
    String text,
  ) async {
    final target = File(path(source, relative));
    await target.parent.create(recursive: true);
    await target.writeAsString(text);
  }

  Future<FileRef> ref(LocalFileSource source, String relative) async =>
      FileRef(source, await source.stat(source.idOf(path(source, relative))));

  ResourceId folder(LocalFileSource source, String relative) =>
      relative.isEmpty ? source.root : source.idOf(path(source, relative));

  Future<String> read(LocalFileSource source, String relative) =>
      File(path(source, relative)).readAsString();

  bool exists(LocalFileSource source, String relative) =>
      FileSystemEntity.typeSync(path(source, relative)) !=
      FileSystemEntityType.notFound;

  Future<ConflictAnswer?> never(FileConflict _) async =>
      fail('Unexpected conflict');

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('fluffy_workspace_');
    for (final name in ['phone', 'laptop', 'trash1', 'trash2']) {
      await Directory(p.join(sandbox.path, name)).create();
    }
    phone = LocalFileSource(
      id: const SourceId('phone'),
      label: 'Phone',
      rootPath: p.join(sandbox.path, 'phone'),
      trashStrategy: FolderTrash(p.join(sandbox.path, 'trash1')),
    );
    laptop = LocalFileSource(
      id: const SourceId('laptop'),
      label: 'Laptop',
      rootPath: p.join(sandbox.path, 'laptop'),
      trashStrategy: FolderTrash(p.join(sandbox.path, 'trash2')),
    );
    workspace = FileWorkspace(sources: [phone, laptop]);
    await file(phone, 'Download/trip.txt', 'Tickets');
    await file(phone, 'Download/Photos/a.jpg', 'A');
    await file(phone, 'Download/Photos/b.jpg', 'BB');
  });

  tearDown(() async {
    workspace.dispose();
    await sandbox.delete(recursive: true);
  });

  test(
    'copies across sources with byte progress and undoes the copy',
    () async {
      final items = [
        await ref(phone, 'Download/trip.txt'),
        await ref(phone, 'Download/Photos'),
      ];
      final operation = workspace.copy(
        items,
        laptop,
        laptop.root,
        resolve: never,
      );
      expect(workspace.operations, contains(operation));
      await operation.finished;
      expect(operation.state, OperationState.done);
      expect(operation.done, 2);
      expect(operation.bytes, 'Tickets'.length + 3);
      expect(await read(laptop, 'trip.txt'), 'Tickets');
      expect(await read(laptop, 'Photos/b.jpg'), 'BB');
      expect(exists(phone, 'Download/trip.txt'), isTrue);

      expect(workspace.undoLabel, 'Undo copy');
      expect(await workspace.undo(), isNull);
      expect(exists(laptop, 'trip.txt'), isFalse);
      expect(exists(laptop, 'Photos'), isFalse);
    },
  );

  test('moves within a source and undo puts the items back', () async {
    await phone.createFolder(phone.root, 'Archive');
    final changes = <FolderChange>[];
    final subscription = workspace.changes.listen(changes.add);
    final operation = workspace.move(
      [await ref(phone, 'Download/trip.txt')],
      phone,
      folder(phone, 'Archive'),
      resolve: never,
      from: folder(phone, 'Download'),
    );
    await operation.finished;
    expect(exists(phone, 'Archive/trip.txt'), isTrue);
    expect(exists(phone, 'Download/trip.txt'), isFalse);
    await Future<void>.delayed(Duration.zero);
    expect(
      changes.map((c) => c.folder),
      containsAll([folder(phone, 'Archive'), folder(phone, 'Download')]),
    );
    expect(await workspace.undo(), isNull);
    expect(exists(phone, 'Download/trip.txt'), isTrue);
    expect(exists(phone, 'Archive/trip.txt'), isFalse);
    await subscription.cancel();
  });

  test('a move across sources copies then removes the original', () async {
    final operation = workspace.move(
      [await ref(phone, 'Download/Photos')],
      laptop,
      laptop.root,
      resolve: never,
    );
    await operation.finished;
    expect(await read(laptop, 'Photos/a.jpg'), 'A');
    expect(exists(phone, 'Download/Photos'), isFalse);
  });

  test('clashes ask once with Keep both, Skip or Replace for all', () async {
    await file(laptop, 'trip.txt', 'Old');
    await file(laptop, 'Photos/a.jpg', 'Old A');
    final asked = <FileConflict>[];
    var operation = workspace.copy(
      [await ref(phone, 'Download/trip.txt')],
      laptop,
      laptop.root,
      resolve: (conflict) async {
        asked.add(conflict);
        return (choice: ConflictChoice.keepBoth, forAll: false);
      },
    );
    await operation.finished;
    expect(await read(laptop, 'trip (2).txt'), 'Tickets');
    expect(await read(laptop, 'trip.txt'), 'Old');
    expect(asked.single.merge, isFalse);

    operation = workspace.copy(
      [await ref(phone, 'Download/trip.txt')],
      laptop,
      laptop.root,
      resolve: (_) async => (choice: ConflictChoice.skip, forAll: false),
    );
    await operation.finished;
    expect(await read(laptop, 'trip.txt'), 'Old');

    asked.clear();
    operation = workspace.copy(
      [
        await ref(phone, 'Download/trip.txt'),
        await ref(phone, 'Download/Photos'),
      ],
      laptop,
      laptop.root,
      resolve: (conflict) async {
        asked.add(conflict);
        return (choice: ConflictChoice.replace, forAll: true);
      },
    );
    await operation.finished;
    expect(asked, hasLength(1), reason: 'the answer applies to every clash');
    expect(await read(laptop, 'trip.txt'), 'Tickets');
    expect(await read(laptop, 'Photos/a.jpg'), 'A', reason: 'folders merge');
    expect(await read(laptop, 'Photos/b.jpg'), 'BB');
    expect(
      await laptop.trashed(),
      hasLength(2),
      reason: 'replaced files are trashed',
    );
  });

  test('copying into the same folder keeps both without asking', () async {
    final operation = workspace.copy(
      [await ref(phone, 'Download/trip.txt')],
      phone,
      folder(phone, 'Download'),
      resolve: never,
      from: folder(phone, 'Download'),
    );
    await operation.finished;
    expect(await read(phone, 'Download/trip (2).txt'), 'Tickets');
  });

  test('closing the conflict prompt cancels the operation', () async {
    await file(laptop, 'trip.txt', 'Old');
    final operation = workspace.copy(
      [
        await ref(phone, 'Download/trip.txt'),
        await ref(phone, 'Download/Photos'),
      ],
      laptop,
      laptop.root,
      resolve: (_) async => null,
    );
    await operation.finished;
    expect(operation.state, OperationState.cancelled);
    expect(exists(laptop, 'Photos'), isFalse);
  });

  test('a failed item is reported and the rest continue', () async {
    final missing = FileRef(
      phone,
      FileEntry(id: folder(phone, 'gone.txt'), name: 'gone.txt', folder: false),
    );
    final operation = workspace.copy(
      [missing, await ref(phone, 'Download/trip.txt')],
      laptop,
      laptop.root,
      resolve: never,
    );
    await operation.finished;
    expect(operation.state, OperationState.failed);
    expect(operation.failures.single.name, 'gone.txt');
    expect(operation.failures.single.problem.kind, FileProblemKind.notFound);
    expect(exists(laptop, 'trip.txt'), isTrue);
  });

  test('trash can be undone; delete cannot', () async {
    final trashed = workspace.trash([await ref(phone, 'Download/trip.txt')]);
    await trashed.finished;
    expect(exists(phone, 'Download/trip.txt'), isFalse);
    expect(workspace.undoLabel, 'Undo move to trash');
    await workspace.undo();
    expect(await read(phone, 'Download/trip.txt'), 'Tickets');

    final deleted = workspace.delete([await ref(phone, 'Download/trip.txt')]);
    await deleted.finished;
    expect(exists(phone, 'Download/trip.txt'), isFalse);
    expect(workspace.canUndo, isFalse);
  });

  test('ZIP files are made and unpacked, and undo takes them back', () async {
    final made = <String>[];
    final packing = workspace.compress(
      [
        await ref(phone, 'Download/trip.txt'),
        await ref(phone, 'Download/Photos'),
      ],
      folder(phone, 'Download'),
      'Archive.zip',
      onMade: (entry) => made.add(entry.name),
    );
    await packing.finished;
    expect(packing.state, OperationState.done);
    expect(packing.done, 2);
    expect(packing.bytes, packing.totalBytes);
    expect(workspace.undoLabel, 'Undo compress');

    final broken = File(path(phone, 'Download/Broken.zip'));
    await broken.writeAsString('nothing of the sort');
    final unpacking = workspace.extract(
      [
        await ref(phone, 'Download/Broken.zip'),
        await ref(phone, 'Download/Archive.zip'),
      ],
      folder(phone, 'Download'),
      onMade: (entry) => made.add(entry.name),
    );
    await unpacking.finished;
    expect(unpacking.state, OperationState.failed);
    expect(unpacking.failures.single.name, 'Broken.zip');
    expect(unpacking.failures.single.problem.kind, FileProblemKind.unreadable);
    expect(made, ['Archive.zip', 'Archive']);
    expect(await read(phone, 'Download/Archive/trip.txt'), 'Tickets');
    expect(exists(phone, 'Download/Archive/Photos'), isTrue);

    expect(workspace.undoLabel, 'Undo extract');
    expect(await workspace.undo(), isNull);
    expect(exists(phone, 'Download/Archive'), isFalse);
    expect(exists(phone, 'Download/Archive.zip'), isTrue);
    expect(await workspace.undo(), isNull);
    expect(exists(phone, 'Download/Archive.zip'), isFalse);
    expect(exists(phone, 'Download/trip.txt'), isTrue);
  });

  test('restore and purge work on trashed items', () async {
    await workspace.trash([
      await ref(phone, 'Download/trip.txt'),
      await ref(phone, 'Download/Photos'),
    ]).finished;
    final tickets = await phone.trashed();
    await workspace.purge(phone, [
      tickets.firstWhere((t) => t.folder),
    ]).finished;
    await workspace.restore(phone, [
      tickets.firstWhere((t) => !t.folder),
    ]).finished;
    expect(exists(phone, 'Download/trip.txt'), isTrue);
    expect(exists(phone, 'Download/Photos'), isFalse);
    expect(await phone.trashed(), isEmpty);
  });

  test(
    'rename and new folder are undoable; undo refuses a filled folder',
    () async {
      final trip = await ref(phone, 'Download/trip.txt');
      await workspace.rename(
        trip,
        'tickets.txt',
        from: folder(phone, 'Download'),
      );
      expect(exists(phone, 'Download/tickets.txt'), isTrue);
      await workspace.undo();
      expect(exists(phone, 'Download/trip.txt'), isTrue);

      final made = await workspace.createFolder(phone, phone.root, 'Trips');
      await file(phone, 'Trips/plan.txt', 'x');
      final problem = await workspace.undo();
      expect(problem?.kind, FileProblemKind.busy);
      expect(exists(phone, 'Trips'), isTrue);
      expect(made.name, 'Trips');
    },
  );

  test('cut and paste moves and clears the clipboard', () async {
    final photos = await ref(phone, 'Download/Photos');
    workspace.setClipboard(
      [photos],
      cut: true,
      from: folder(phone, 'Download'),
    );
    expect(workspace.isCut(photos), isTrue);
    final operation = workspace.paste(laptop, laptop.root, resolve: never)!;
    expect(workspace.clipboard, isNull);
    await operation.finished;
    expect(exists(laptop, 'Photos/a.jpg'), isTrue);
    expect(exists(phone, 'Download/Photos'), isFalse);

    workspace.setClipboard([await ref(laptop, 'Photos')], cut: false);
    await workspace.paste(phone, phone.root, resolve: never)!.finished;
    expect(workspace.clipboard, isNotNull, reason: 'a copy can paste again');
  });

  test('cancel stops a running transfer and cleans up', () async {
    await File(path(phone, 'big.bin')).writeAsBytes(List.filled(4 << 20, 1));
    final operation = workspace.copy(
      [await ref(phone, 'big.bin')],
      laptop,
      laptop.root,
      resolve: never,
    );
    operation.addListener(() {
      if (operation.bytes > 0) operation.cancel();
    });
    await operation.finished;
    expect(operation.state, OperationState.cancelled);
    expect(await Directory(laptop.rootPath).list().toList(), isEmpty);
  });

  test('pins and view settings survive encode and decode', () async {
    workspace
      ..pin(await ref(phone, 'Download'))
      ..settings = const FileViewSettings(
        view: FileView.details,
        sort: FileSort.size,
        ascending: false,
        showHidden: true,
      );
    final copy = FileWorkspace(snapshot: workspace.encode());
    addTearDown(copy.dispose);
    expect(copy.pins.single.label, 'Download');
    expect(copy.isPinned(phone.id, folder(phone, 'Download')), isTrue);
    expect(copy.settings.view, FileView.details);
    expect(copy.settings.ascending, isFalse);
    expect(FileWorkspace(snapshot: '{bad').pins, isEmpty);
  });

  test('arranges folders first in natural order', () {
    FileEntry entry(String name, {bool folder = false, int? size}) =>
        FileEntry(id: ResourceId(name), name: name, folder: folder, size: size);
    final entries = [
      entry('Photo 10.jpg', size: 1),
      entry('photo 2.jpg', size: 3),
      entry('Zeta', folder: true),
      entry('.hidden'),
      entry('Alpha', folder: true),
    ];
    expect(const FileViewSettings().arrange(entries).map((e) => e.name), [
      'Alpha',
      'Zeta',
      'photo 2.jpg',
      'Photo 10.jpg',
    ]);
    expect(
      const FileViewSettings(
        sort: FileSort.size,
        ascending: false,
        showHidden: true,
      ).arrange(entries).map((e) => e.name),
      ['Zeta', 'Alpha', 'photo 2.jpg', 'Photo 10.jpg', '.hidden'],
    );

    // Numbers compare by value at any length, leading zeros included.
    final names = [
      'track 100000000000000000000001',
      'track 99999999999999999999999',
      'track 007',
      'track 7b',
      'track 08',
      'track 0',
    ];
    expect(
      const FileViewSettings()
          .arrange([for (final name in names) entry(name)])
          .map((e) => e.name),
      [
        'track 0',
        'track 007',
        'track 7b',
        'track 08',
        'track 99999999999999999999999',
        'track 100000000000000000000001',
      ],
    );

    // A big camera folder sorts well within a frame budget.
    final photos = [
      for (var i = 0; i < 20000; i++) entry('IMG_${(i * 7919) % 20000}.jpg'),
    ];
    final clock = Stopwatch()..start();
    final sorted = const FileViewSettings().arrange(photos);
    expect(clock.elapsedMilliseconds, lessThan(150));
    expect(sorted.first.name, 'IMG_0.jpg');
    expect(sorted[2].name, 'IMG_2.jpg');
  });
}
