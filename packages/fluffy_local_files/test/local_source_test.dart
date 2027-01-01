import 'dart:io';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_local_files/fluffy_local_files.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

Matcher problem(FileProblemKind kind) =>
    throwsA(isA<FileProblem>().having((error) => error.kind, 'kind', kind));

void main() {
  late Directory sandbox;
  late String home;
  late LocalFileSource source;

  ResourceId at(String relative) =>
      relative.isEmpty ? source.root : source.idOf(p.join(home, relative));

  Future<void> file(String relative, String text) async {
    final target = File(p.join(home, relative));
    await target.parent.create(recursive: true);
    await target.writeAsString(text);
  }

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('fluffy_files_');
    home = p.join(sandbox.path, 'home');
    await Directory(home).create();
    source = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      rootPath: home,
      trashStrategy: FolderTrash(p.join(sandbox.path, 'trash')),
    );
    await file('Notes/today.txt', 'Hello');
    await file('Notes/.secret', 'x');
    await file('photo.JPG', 'jpeg');
  });

  tearDown(() => sandbox.delete(recursive: true));

  test('a looked-up label follows each change of name', () {
    var name = 'Home';
    final named = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      labelOf: () => name,
      rootPath: home,
    );
    expect(source.label, 'Home');
    name = 'Thư mục nhà';
    expect(named.label, 'Thư mục nhà');
  });

  test('reads a part of a file', () async {
    final id = at('Notes/today.txt');
    Future<String> part(int start, int length) async =>
        String.fromCharCodes(await source.readPart(id, start, length));
    expect(await part(1, 3), 'ell');
    expect(await part(3, 100), 'lo');
    expect(await part(50, 3), isEmpty);
    await expectLater(
      source.readPart(at('gone.txt'), 0, 1),
      problem(FileProblemKind.notFound),
    );
  });

  test('lists entries with metadata and marks hidden files', () async {
    final entries = await source.list(source.root);
    expect(entries.map((e) => e.name), unorderedEquals(['Notes', 'photo.JPG']));
    final photo = entries.firstWhere((e) => e.name == 'photo.JPG');
    expect(photo.folder, isFalse);
    expect(photo.size, 4);
    expect(photo.kind, FileKind.image);
    expect(photo.modified, isNotNull);
    final notes = await source.list(at('Notes'));
    expect(notes.firstWhere((e) => e.name == '.secret').hidden, isTrue);
    if (Platform.isWindows) {
      // Explorer's hidden attribute counts too, as for AppData.
      final marked = File(p.join(home, 'Notes', 'marked.txt'))
        ..writeAsStringSync('x');
      await Process.run('attrib', ['+h', marked.path]);
      final listed = await source.list(at('Notes'));
      expect(listed.firstWhere((e) => e.name == 'marked.txt').hidden, isTrue);
      expect(listed.firstWhere((e) => e.name == 'today.txt').hidden, isFalse);
    }
    expect((await source.stat(at('Notes'))).folder, isTrue);
  });

  test('ancestors run from the root and paths resolve inside it', () async {
    final chain = await source.ancestors(at('Notes/today.txt'));
    expect(chain.map((e) => e.name), ['Home', 'Notes', 'today.txt']);
    expect(await source.resolve('Notes'), at('Notes'));
    expect(await source.resolve('~/Notes/today.txt'), at('Notes/today.txt'));
    expect(await source.resolve(p.join(home, 'missing')), isNull);
    expect(await source.resolve(p.join(home, '..')), isNull);
    expect(
      () => source.list(source.idOf(sandbox.path)),
      problem(FileProblemKind.notFound),
    );
    expect(source.pathOf(at('Notes')), p.join(home, 'Notes'));
  });

  test('reads text and refuses names that file systems reject', () async {
    expect(await source.readText(at('Notes/today.txt')), 'Hello');
    for (final name in ['', '..', 'a/b', 'what?', 'CON', 'trail.']) {
      expect(LocalFileSource.validName(name), isFalse, reason: name);
    }
    expect(LocalFileSource.validName('Trip 2026 (final).txt'), isTrue);
    expect(
      () => source.createFolder(source.root, 'a:b'),
      problem(FileProblemKind.invalidName),
    );
  });

  test('creates and renames without replacing existing items', () async {
    final folder = await source.createFolder(source.root, 'Trips');
    expect(folder.folder, isTrue);
    expect(
      () => source.createFolder(source.root, 'Trips'),
      problem(FileProblemKind.exists),
    );
    expect(
      () => source.rename(at('photo.JPG'), 'Notes'),
      problem(FileProblemKind.exists),
    );
    final renamed = await source.rename(at('photo.JPG'), 'photo.jpg');
    expect(renamed.name, 'photo.jpg');
    expect(
      (await source.list(source.root)).map((e) => e.name),
      contains('photo.jpg'),
    );
    expect(
      () => source.rename(source.root, 'x'),
      problem(FileProblemKind.denied),
    );
  });

  test('moves into folders, never into itself', () async {
    await source.createFolder(source.root, 'Archive');
    final moved = await source.move(at('Notes'), at('Archive'));
    expect(moved.id, at('Archive/Notes'));
    expect(await Directory(p.join(home, 'Notes')).exists(), isFalse);
    expect(
      () => source.move(at('Archive'), at('Archive/Notes')),
      problem(FileProblemKind.invalidName),
    );
    await file('Notes/today.txt', 'Again');
    expect(
      () => source.move(at('Notes'), at('Archive')),
      problem(FileProblemKind.exists),
    );
    final named = await source.move(
      at('Notes'),
      at('Archive'),
      name: 'Notes 2',
    );
    expect(named.name, 'Notes 2');
  });

  test('copies files and folders with progress', () async {
    var bytes = 0;
    final transfer = FileTransfer(onProgress: (n) => bytes += n);
    await source.createFolder(source.root, 'Backup');
    final copy = await source.copy(
      at('Notes'),
      at('Backup'),
      transfer: transfer,
    );
    expect(copy.folder, isTrue);
    expect(
      await File(p.join(home, 'Backup', 'Notes', 'today.txt')).readAsString(),
      'Hello',
    );
    expect(bytes, 6);
    expect(await Directory(p.join(home, 'Notes')).exists(), isTrue);
    final second = await source.copy(
      at('photo.JPG'),
      source.root,
      name: 'photo (2).JPG',
    );
    expect(second.size, 4);
  });

  test('a cancelled copy or write leaves nothing behind', () async {
    final big = File(p.join(home, 'big.bin'));
    await big.writeAsBytes(List.filled(3 * 1024 * 1024, 7));
    await source.createFolder(source.root, 'Out');
    late FileTransfer transfer;
    transfer = FileTransfer(onProgress: (_) => transfer.cancel());
    await expectLater(
      source.copy(at('big.bin'), at('Out'), transfer: transfer),
      problem(FileProblemKind.cancelled),
    );
    expect(await Directory(p.join(home, 'Out')).list().toList(), isEmpty);

    final stopped = FileTransfer()..cancel();
    await expectLater(
      source.write(
        at('Out'),
        'new.txt',
        Stream.value([1, 2, 3]),
        transfer: stopped,
      ),
      problem(FileProblemKind.cancelled),
    );
    expect(await Directory(p.join(home, 'Out')).list().toList(), isEmpty);
    final written = await source.write(
      at('Out'),
      'new.txt',
      Stream.value([1, 2]),
    );
    expect(written.size, 2);
    expect(
      () => source.write(at('Out'), 'new.txt', Stream.value([1])),
      problem(FileProblemKind.exists),
    );
  });

  test('trash lists, restores and purges items', () async {
    final ticket = await source.trash(at('Notes/today.txt'));
    expect(await File(p.join(home, 'Notes', 'today.txt')).exists(), isFalse);
    expect(ticket.name, 'today.txt');
    final listed = await source.trashed();
    expect(listed.single.token, ticket.token);
    expect(listed.single.from, at('Notes'));
    expect(listed.single.size, 5);

    await file('Notes/today.txt', 'New');
    expect(() => source.restore(ticket), problem(FileProblemKind.exists));
    await source.delete(at('Notes/today.txt'));
    final restored = await source.restore(ticket);
    expect(await source.readText(restored.id), 'Hello');
    expect(await source.trashed(), isEmpty);

    final folder = await source.trash(at('Notes'));
    expect(folder.folder, isTrue);
    await source.purge((await source.trashed()).single);
    expect(await source.trashed(), isEmpty);
  });

  test('freedesktop trash writes records the system can read', () async {
    final trash = FreedesktopTrash(p.join(sandbox.path, 'xdg'));
    final linux = LocalFileSource(
      id: const SourceId('linux'),
      label: 'Home',
      rootPath: home,
      trashStrategy: trash,
    );
    final first = await linux.trash(at('photo.JPG'));
    await file('photo.JPG', 'again');
    final second = await linux.trash(at('photo.JPG'));
    expect(first.token, 'photo.JPG');
    expect(second.token, 'photo 2.JPG');
    final info = await File(
      p.join(sandbox.path, 'xdg', 'info', 'photo.JPG.trashinfo'),
    ).readAsString();
    expect(info, startsWith('[Trash Info]\nPath='));
    expect(info, contains('DeletionDate='));
    final items = await linux.trashed();
    expect(items.map((i) => i.from).toSet(), {linux.root});
    await linux.restore(items.firstWhere((i) => i.token == first.token));
    expect(await File(p.join(home, 'photo.JPG')).readAsString(), 'jpeg');
  });

  test('a read-only source refuses every change', () async {
    final view = LocalFileSource(
      id: const SourceId('view'),
      label: 'View',
      rootPath: home,
      readOnly: true,
    );
    expect(view.can(FileCapability.write), isFalse);
    expect(view.can(FileCapability.read), isTrue);
    expect(
      () => view.createFolder(view.root, 'x'),
      problem(FileProblemKind.unsupported),
    );
    expect(
      () => view.delete(at('photo.JPG')),
      problem(FileProblemKind.unsupported),
    );
    expect(() => view.trashed(), problem(FileProblemKind.unsupported));
  });

  test('deletes files and folders for good', () async {
    await source.delete(at('Notes'));
    expect(await Directory(p.join(home, 'Notes')).exists(), isFalse);
    expect(() => source.delete(at('Notes')), problem(FileProblemKind.notFound));
    expect(() => source.delete(source.root), problem(FileProblemKind.denied));
  });

  test('clears what an earlier run left half written', () async {
    Future<void> left(String name, Duration ago) async {
      await file(name, 'half');
      await File(p.join(home, name))
          .setLastModified(DateTime.now().subtract(ago));
    }

    await left('.movie.mkv.fluffy-part', const Duration(hours: 2));
    await left('.fresh.mkv.fluffy-part', const Duration(minutes: 5));
    // Not names this source gives.
    await left('mine.fluffy-part', const Duration(days: 9));
    await left('.config..fluffy-part', const Duration(days: 9));
    final names = [for (final e in await source.list(source.root)) e.name];
    expect(names, unorderedEquals(['Notes', 'photo.JPG']));

    bool there(String name) => File(p.join(home, name)).existsSync();
    for (var i = 0; i < 100 && there('.movie.mkv.fluffy-part'); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(there('.movie.mkv.fluffy-part'), isFalse);
    expect(there('.fresh.mkv.fluffy-part'), isTrue);
    expect(there('mine.fluffy-part'), isTrue);
    expect(there('.config..fluffy-part'), isTrue);
  });

  test('searches the folders inside, beside everything else', () async {
    await file('Work/2024/Báo cáo.txt', 'x');
    await file('Work/2024/deep/bao cao cũ.txt', 'old');
    await file('Work/.git/bao cao.txt', 'hidden');
    await file('bao cao.txt', 'right here');
    await Directory(p.join(home, 'Work/bao cao')).create();
    if (!Platform.isWindows) {
      await Link(p.join(home, 'Work/loop')).create(home);
    }

    Future<List<FoundFile>> search({bool hidden = false}) async => [
      for (final batch
          in await source
              .search(source.root, 'BAO CAO', hidden: hidden)
              .toList())
        ...batch,
    ];
    final found = await search();
    expect(
      [for (final f in found) (f.where, f.entry.name)],
      [
        ('Work', 'bao cao'),
        (p.join('Work', '2024'), 'Báo cáo.txt'),
        (p.join('Work', '2024', 'deep'), 'bao cao cũ.txt'),
      ],
    );
    expect(found.first.entry.folder, isTrue);
    expect(found.last.entry.size, 3);
    expect(found.last.folder, at('Work/2024/deep'));
    expect(found.last.entry, await source.stat(found.last.entry.id));
    expect(await search(hidden: true), hasLength(4));

    // Nobody listening ends it.
    final first = await source.search(source.root, 'a').first;
    expect(first, isNotEmpty);
  });

  test('counts all that is inside folders', () async {
    await file('Work/a.txt', '12345');
    await file('Work/.hidden/b.txt', '123');
    await file('Home/c.txt', '1');
    await file('elsewhere.txt', 'not counted');
    if (!Platform.isWindows) {
      await Link(p.join(home, 'Work/loop')).create(home);
    }
    final links = Platform.isWindows ? 0 : 1;
    expect(await source.measure([at('Work'), at('Home')]).last, (
      files: 3 + links,
      folders: 1,
      bytes: 9,
      unread: 0,
    ));
    expect((await source.measure([at('Gone')]).last).unread, 1);
  });

  test('watch reports changes in a folder', () async {
    final events = source.watch(source.root);
    final first = events.first;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await file('new.txt', 'x');
    await first.timeout(const Duration(seconds: 5));
  });

  test('known folders and drives come from the machine', () {
    Directory(p.join(home, 'Documents')).createSync();
    final known = LocalPlaces.knownFolders(home);
    expect(known.map((place) => place.label), ['Documents']);
    expect(known.single.icon, PlaceIcon.documents);
    if (Platform.isWindows) {
      final system = Platform.environment['SystemDrive'] ?? 'C:';
      final drive = LocalPlaces.volumes().firstWhere(
        (volume) => volume.path == '$system\\',
      );
      expect(drive.kind, SourceKind.device);
      expect(drive.label, endsWith('($system)'));
    }
  });
}
