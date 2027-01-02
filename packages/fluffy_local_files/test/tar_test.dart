import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_local_files/fluffy_local_files.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

Matcher problem(FileProblemKind kind) =>
    throwsA(isA<FileProblem>().having((error) => error.kind, 'kind', kind));

/// One header and its content, as tar writes them. [type] is 0 for a file,
/// 1 for another name of one, 2 for a link and 5 for a folder.
List<int> item(
  String name, {
  String text = '',
  int type = 0,
  String link = '',
  int mode = 420,
}) {
  final data = utf8.encode(text);
  final header = Uint8List(512);
  void put(int at, String value) =>
      header.setAll(at, latin1.encode(latin1.decode(utf8.encode(value))));
  String octal(int value, int width) =>
      value.toRadixString(8).padLeft(width, '0');
  put(0, name);
  put(100, octal(mode, 7));
  put(108, octal(0, 7));
  put(116, octal(0, 7));
  put(124, octal(data.length, 11));
  // 3 May 2024, 10:20:30 in UTC.
  put(136, octal(1714731630, 11));
  put(148, ' ' * 8);
  put(156, '$type');
  put(157, link);
  put(257, 'ustar');
  put(263, '00');
  put(148, octal(header.fold(0, (sum, byte) => sum + byte), 6));
  header[154] = 0;
  return [...header, ...data, ...List.filled(-data.length % 512, 0)];
}

List<int> tarOf(List<List<int>> items) => [
  for (final item in items) ...item,
  ...List.filled(1024, 0),
];

void main() {
  late Directory sandbox;
  late String home;
  late LocalFileSource source;

  ResourceId at(String relative) => source.idOf(p.join(home, relative));
  String read(String relative) =>
      File(p.join(home, relative)).readAsStringSync();
  bool runs(String relative) =>
      File(p.join(home, relative)).statSync().mode & 0x40 != 0;
  List<String> everything() => [
    for (final entity in Directory(home).listSync(recursive: true))
      p.posix.joinAll(p.split(p.relative(entity.path, from: home))),
  ]..sort();

  Future<FileEntry> extract(
    List<int> bytes, {
    String name = 'Things.tar',
    FileTransfer? transfer,
  }) async {
    await File(p.join(home, name)).writeAsBytes(bytes);
    return source.extract(at(name), source.root, transfer: transfer);
  }

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('fluffy_tar_');
    home = p.join(sandbox.path, 'home');
    await Directory(home).create();
    source = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      rootPath: home,
    );
  });

  tearDown(() => sandbox.delete(recursive: true));

  final plain = tarOf([
    item('a.txt', text: 'one'),
    item('docs/', type: 5),
    item('docs/b.txt', text: 'two' * 5000),
  ]);
  final kinds = {
    'tar': plain,
    'tar.gz': gzip.encode(plain),
    'tgz': gzip.encode(plain),
    'tar.xz': XZEncoder().encodeBytes(plain),
    'tar.bz2': BZip2Encoder().encodeBytes(plain),
    'tar.zst': ZstdEncoder().encodeBytes(plain),
  };

  for (final MapEntry(key: ending, value: bytes) in kinds.entries) {
    test('a .$ending file comes out beside it', () async {
      final made = await extract(bytes, name: 'Things.$ending');
      expect(made.name, 'Things');
      expect(everything(), [
        'Things',
        'Things.$ending',
        'Things/a.txt',
        'Things/docs',
        'Things/docs/b.txt',
      ]);
      expect(read('Things/docs/b.txt'), 'two' * 5000);
      expect(
        File(p.join(home, 'Things/a.txt')).lastModifiedSync().toUtc(),
        DateTime.utc(2024, 5, 3, 10, 20, 30),
      );
    });

    test('a .$ending file cut off leaves nothing behind', () async {
      await expectLater(
        extract(bytes.sublist(0, bytes.length ~/ 2), name: 'Things.$ending'),
        problem(FileProblemKind.unreadable),
      );
      expect(everything(), ['Things.$ending']);
    });
  }

  test('two at once stay out of each other\'s way', () async {
    final archive = Archive();
    for (var i = 0; i < 300; i++) {
      archive.add(ArchiveFile.bytes('Things/$i.bin', Uint8List(50000)));
    }
    File(p.join(home, 'many.tar'))
        .writeAsBytesSync(TarEncoder().encodeBytes(archive));
    final made = await Future.wait([
      for (var i = 0; i < 2; i++) source.extract(at('many.tar'), source.root),
    ]);
    expect({for (final entry in made) entry.name}, {'Things', 'Things (2)'});
    for (final entry in made) {
      expect(Directory(entry.id.value).listSync(), hasLength(300));
    }
    final packed = await Future.wait([
      for (final entry in made)
        source.compress([entry.id], source.root, 'All.zip'),
    ]);
    expect(
      {for (final entry in packed) entry.name},
      {'All.zip', 'All (2).zip'},
    );
    expect(
      Directory(home).listSync().where((e) => e.path.endsWith('-part')),
      isEmpty,
    );
  });

  test('one compressed file comes out as itself', () async {
    final text = utf8.encode('a line in the log\n' * 9000);
    for (final MapEntry(key: ending, value: bytes) in {
      'gz': gzip.encode(text),
      'xz': XZEncoder().encodeBytes(text),
      'bz2': BZip2Encoder().encodeBytes(text),
      'zst': ZstdEncoder().encodeBytes(text),
    }.entries) {
      final made = await extract(bytes, name: '$ending.log.$ending');
      expect(made.name, '$ending.log');
      expect(read('$ending.log'), utf8.decode(text), reason: ending);
      await expectLater(
        extract(bytes.sublist(0, bytes.length - 6), name: 'cut.$ending'),
        problem(FileProblemKind.unreadable),
        reason: ending,
      );
    }
    expect(everything().where((name) => name.startsWith('cut')), [
      'cut.bz2',
      'cut.gz',
      'cut.xz',
      'cut.zst',
    ]);

    // Logs are often several put together.
    await extract([
      ...gzip.encode(utf8.encode('first ')),
      ...gzip.encode(utf8.encode('second')),
    ], name: 'two.txt.gz');
    expect(read('two.txt'), 'first second');
    await extract(gzip.encode(const []), name: 'none.txt.gz');
    expect(read('none.txt'), isEmpty);
  });

  test('what it is counts, not what its name says', () async {
    // Browsers decompress some downloads and keep the name.
    await extract(plain, name: 'Things.tar.gz');
    expect(read('Things/a.txt'), 'one');
    for (final name in ['words.tar', 'words.tar.xz', 'words.gz']) {
      await expectLater(
        extract(utf8.encode('only words ' * 200), name: name),
        problem(FileProblemKind.unreadable),
        reason: name,
      );
      await expectLater(
        extract(const [], name: name),
        problem(FileProblemKind.unreadable),
        reason: name,
      );
    }
  });

  test('a name that leads out of the folder unpacks nothing', () async {
    for (final name in ['../out.txt', 'a/../../out.txt']) {
      await expectLater(
        extract(tarOf([item('fine.txt', text: 'x'), item(name, text: 'x')])),
        problem(FileProblemKind.unreadable),
      );
    }
    expect(everything(), ['Things.tar']);
    expect(Directory(sandbox.path).listSync(), hasLength(1));
    await extract(
      tarOf([item('/etc/a.txt', text: 'x'), item('./b.txt', text: 'x')]),
    );
    expect(read('Things/etc/a.txt'), 'x');
  });

  test('nothing is written through a link', () async {
    final outside = Directory(p.join(sandbox.path, 'outside'))..createSync();
    await extract(
      tarOf([
        item('way', type: 2, link: outside.path),
        item('way/in.txt', text: 'x'),
        item('b.txt', type: 2, link: p.join(outside.path, 'b.txt')),
        item('b.txt', text: 'the last one counts'),
      ]),
    );
    expect(outside.listSync(), isEmpty);
    expect(read('Things/way (2)/in.txt'), 'x');
    expect(read('Things/b.txt'), 'the last one counts');
  });

  test('links and second names lead to their file', () async {
    await extract(
      tarOf([
        item('tool/bin/run', type: 2, link: '../lib/run.sh'),
        item('tool/lib/run.sh', text: 'echo hi', mode: 493),
        item('tool/lib/same.sh', type: 1, link: 'tool/lib/run.sh'),
        item('tool/notes.txt', text: 'hi'),
      ]),
    );
    expect(read('tool/bin/run'), 'echo hi');
    expect(read('tool/lib/same.sh'), 'echo hi');
    if (Platform.isWindows) return;
    expect(Link(p.join(home, 'tool/bin/run')).targetSync(), '../lib/run.sh');
    expect(runs('tool/lib/run.sh'), isTrue);
    expect(runs('tool/lib/same.sh'), isTrue);
    expect(runs('tool/notes.txt'), isFalse);
  });

  test('a stop takes back what was made so far', () async {
    final big = tarOf([
      for (var i = 0; i < 40; i++) item('$i.txt', text: '$i' * 400000),
    ]);
    late final FileTransfer transfer;
    transfer = FileTransfer(onProgress: (_) => transfer.cancel());
    await expectLater(
      extract(big, transfer: transfer),
      problem(FileProblemKind.cancelled),
    );
    expect(everything(), ['Things.tar']);
  });
}
