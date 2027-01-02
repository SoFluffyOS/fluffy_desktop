import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_local_files/fluffy_local_files.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

Matcher problem(FileProblemKind kind) =>
    throwsA(isA<FileProblem>().having((error) => error.kind, 'kind', kind));

typedef Part = ({List<int> name, String text, int flags, int? crc, int? size});

Part part(Object name, String text, {int flags = 0, int? crc, int? size}) => (
  name: name is String ? utf8.encode(name) : name as List<int>,
  text: text,
  flags: flags,
  crc: crc,
  size: size,
);

int crc32(List<int> bytes) {
  var crc = 0xffffffff;
  for (final byte in bytes) {
    crc ^= byte;
    for (var i = 0; i < 8; i++) {
      crc = crc & 1 != 0 ? crc >> 1 ^ 0xedb88320 : crc >> 1;
    }
  }
  return crc ^ 0xffffffff;
}

/// A ZIP file as another program would write it, or as none should.
List<int> zipOf(List<Part> parts, {List<int> before = const []}) {
  List<int> le(int value, int bytes) => [
    for (var i = 0; i < bytes; i++) value >> i * 8 & 0xff,
  ];
  final files = <int>[];
  final directory = <int>[];
  for (final part in parts) {
    final data = utf8.encode(part.text);
    final packed = ZLibEncoder(raw: true).convert(data);
    final common = [
      ...le(part.flags, 2),
      ...le(8, 2),
      // 3 May 2024, 10:20:30.
      ...le(10 << 11 | 20 << 5 | 15, 2),
      ...le(44 << 9 | 5 << 5 | 3, 2),
      ...le(part.crc ?? crc32(data), 4),
      ...le(packed.length, 4),
      ...le(part.size ?? data.length, 4),
      ...le(part.name.length, 2),
      ...le(0, 2),
    ];
    directory.addAll([
      ...le(0x02014b50, 4),
      ...le(20, 2),
      ...le(20, 2),
      ...common,
      ...le(0, 2 + 2 + 2 + 4),
      ...le(files.length, 4),
      ...part.name,
    ]);
    files.addAll([
      ...le(0x04034b50, 4),
      ...le(20, 2),
      ...common,
      ...part.name,
      ...packed,
    ]);
  }
  const comment = 'made by a test';
  return [
    ...before,
    ...files,
    ...directory,
    ...le(0x06054b50, 4),
    ...le(0, 4),
    ...le(parts.length, 2),
    ...le(parts.length, 2),
    ...le(directory.length, 4),
    ...le(files.length, 4),
    ...le(comment.length, 2),
    ...utf8.encode(comment),
  ];
}

void main() {
  late Directory sandbox;
  late String home;
  late LocalFileSource source;

  ResourceId at(String relative) => source.idOf(p.join(home, relative));
  String read(String relative) =>
      File(p.join(home, relative)).readAsStringSync();

  /// Everything under the home, hidden things too.
  List<String> everything() => [
    for (final entity in Directory(home).listSync(recursive: true))
      '${p.posix.joinAll(p.split(p.relative(entity.path, from: home)))}'
          '${entity is Directory ? '/' : ''}',
  ]..sort();

  Future<FileEntry> extract(
    List<int> bytes, {
    String name = 'Things.zip',
    FileTransfer? transfer,
  }) async {
    await File(p.join(home, name)).writeAsBytes(bytes);
    return source.extract(at(name), source.root, transfer: transfer);
  }

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('fluffy_zip_');
    home = p.join(sandbox.path, 'home');
    await Directory(home).create();
    source = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      rootPath: home,
    );
  });

  tearDown(() => sandbox.delete(recursive: true));

  test('several items come out in a folder named after the file', () async {
    final made = await extract(
      zipOf([
        part('a.txt', 'one'),
        part('docs/b.txt', 'two'),
        part('docs/empty/', ''),
      ]),
    );
    expect(made.name, 'Things');
    expect(made.folder, isTrue);
    expect(everything(), [
      'Things.zip',
      'Things/',
      'Things/a.txt',
      'Things/docs/',
      'Things/docs/b.txt',
      'Things/docs/empty/',
    ]);
    expect(read('Things/docs/b.txt'), 'two');
    expect(
      File(p.join(home, 'Things/a.txt')).lastModifiedSync(),
      DateTime(2024, 5, 3, 10, 20, 30),
    );
  });

  test('a lone folder or file gets no folder around it', () async {
    final folder = await extract(
      zipOf([part('v1.2/a.txt', 'one'), part('v1.2/b.txt', 'two')]),
    );
    expect(folder.name, 'v1.2');
    final file = await extract(zipOf([part('notes.txt', 'hello')]));
    expect(file.name, 'notes.txt');
    expect(read('notes.txt'), 'hello');

    // Nothing that's there already gives way.
    final again = await extract(zipOf([part('v1.2/c.txt', 'three')]));
    expect(again.name, 'v1.2 (2)');
    final twice = await extract(zipOf([part('notes.txt', 'again')]));
    expect(twice.name, 'notes (2).txt');
    expect(read('notes.txt'), 'hello');
  });

  test('a name that leads out of the folder unpacks nothing', () async {
    for (final name in ['../out.txt', r'a\..\..\out.txt', 'a/../../out.txt']) {
      await expectLater(
        extract(zipOf([part('fine.txt', 'x'), part(name, 'x')])),
        problem(FileProblemKind.unreadable),
      );
    }
    expect(everything(), ['Things.zip']);
    expect(Directory(sandbox.path).listSync(), hasLength(1));

    // One from the root of a disk lands inside, like any other.
    await extract(zipOf([part('/etc/a.txt', 'x'), part('b.txt', 'x')]));
    expect(read('Things/etc/a.txt'), 'x');
  });

  test('names from other systems come out readable', () async {
    await extract(
      zipOf([
        part(r'pc\old.txt', '1'),
        part([0x81, ...utf8.encode('ber.txt')], '2'),
        part('Tiếng Việt.txt', '3'),
        part('what: now?.txt', '4'),
        part('con.txt', '5'),
        part('same.txt', '6'),
        part('SAME.txt', '7'),
        part('__MACOSX/._same.txt', 'noise'),
      ]),
    );
    expect(read('Things/pc/old.txt'), '1');
    expect(read('Things/über.txt'), '2');
    expect(read('Things/Tiếng Việt.txt'), '3');
    expect(read('Things/what_ now_.txt'), '4');
    expect(read('Things/_con.txt'), '5');
    expect(read('Things/same.txt'), '6');
    expect(read('Things/SAME (2).txt'), '7');
    expect(Directory(p.join(home, 'Things/__MACOSX')).existsSync(), isFalse);
  });

  test('a program that unpacks itself opens too', () async {
    final made = await extract(
      zipOf([part('a.txt', 'inside')], before: utf8.encode('MZ program')),
    );
    expect(made.name, 'a.txt');
    expect(read('a.txt'), 'inside');
  });

  test('a damaged file leaves nothing behind', () async {
    final good = zipOf([part('a.txt', 'one' * 100), part('b.txt', 'two')]);
    final wrong = {
      'not a ZIP file': utf8.encode('hello' * 20),
      'empty': <int>[],
      'cut off': good.sublist(0, good.length ~/ 2),
      'a wrong checksum': zipOf([part('a.txt', 'one', crc: 1)]),
      'more than it says': zipOf([part('a.txt', 'one' * 9999, size: 10)]),
      'less than it says': zipOf([part('a.txt', 'one', size: 10)]),
      'garbled': [...good]..fillRange(35, 45, 0xff),
    };
    for (final MapEntry(key: what, value: bytes) in wrong.entries) {
      await expectLater(
        extract(bytes),
        problem(FileProblemKind.unreadable),
        reason: what,
      );
      expect(everything(), ['Things.zip'], reason: what);
    }
  });

  /// Files other programs made, with "mật khẩu" for a password.
  const locked = {
    'zip':
        ('UEsDBBQACQAIAM9MIl4JQQtmIgAAACwBAAAIABwAbGlzdC50eHRVVAkAAyZjOGsmYzhr'
        'dXgLAAEE9gEAAAQAAAAAO3rSpr+HLBdtb4/ngp5hseX03Uc/j+fXkeseDHYsyIqLKlBL'
        'BwgJQQtmIgAAACwBAABQSwMECgAJAAAAz0wiXqwqk9gOAAAAAgAAAAYAHABoaS50eHRV'
        'VAkAAyZjOGsmYzhrdXgLAAEE9gEAAAQAAAAAsRO0b+Gc1WerBkMbDkBQSwcIrCqT2A4A'
        'AAACAAAAUEsBAh4DFAAJAAgAz0wiXglBC2YiAAAALAEAAAgAGAAAAAAAAQAAAKSBAAAA'
        'AGxpc3QudHh0VVQFAAMmYzhrdXgLAAEE9gEAAAQAAAAAUEsBAh4DCgAJAAAAz0wiXqwq'
        'k9gOAAAAAgAAAAYAGAAAAAAAAQAAAKSBdAAAAGhpLnR4dFVUBQADJmM4a3V4CwABBPYB'
        'AAAEAAAAAFBLBQYAAAAAAgACAJoAAADSAAAAAAA='),
    'bsdtar, AES-128':
        ('UEsDBBQACQBjAM9MIl4AAAAAAAAAAAAAAAAIACsAbGlzdC50eHR1eAsAAQT2AQAABAAA'
        'AAABmQcAAQBBRQEIAFVUDQAHJmM4ayZjOGsmYzhroHQ+DNPgqWtfULu+SeyJQEZ7oBMK'
        'vR46vdzaO1yJvy+d+xTdLTGAYQsHUEsHCAlBC2YqAAAALAEAAFBLAwQUAAkAYwDPTCJe'
        'AAAAAAAAAAAAAAAABgArAGhpLnR4dHV4CwABBPYBAAAEAAAAAAGZBwACAEFFAQgAVVQN'
        'AAcmYzhrJmM4ayZjOGuBqPR2K/NpdynvDwD6iYAouvzHT+ImIbFQSwcIAAAAABgAAAAC'
        'AAAAUEsBAhQDFAAJAGMAz0wiXglBC2YqAAAALAEAAAgAIwAAAAAAAAAAAKSBAAAAAGxp'
        'c3QudHh0dXgLAAEE9gEAAAQAAAAAAZkHAAEAQUUBCABVVAUAASZjOGtQSwECFAMUAAkA'
        'YwDPTCJeAAAAABgAAAACAAAABgAjAAAAAAAAAAAApIGLAAAAaGkudHh0dXgLAAEE9gEA'
        'AAQAAAAAAZkHAAIAQUUBCABVVAUAASZjOGtQSwUGAAAAAAIAAgCwAAAAAgEAAAAA'),
    'bsdtar, AES-256':
        ('UEsDBBQACQBjAM9MIl4AAAAAAAAAAAAAAAAIACsAbGlzdC50eHR1eAsAAQT2AQAABAAA'
        'AAABmQcAAQBBRQMIAFVUDQAHJmM4ayZjOGsmYzhr9EhqkuiR4zxI7EP0M06pKgwyJq06'
        'KdYtU1Tsgzs9kWGS9m9wfc4ZYXy/Zv1/EF/3DqtQSwcICUELZjIAAAAsAQAAUEsDBBQA'
        'CQBjAM9MIl4AAAAAAAAAAAAAAAAGACsAaGkudHh0dXgLAAEE9gEAAAQAAAAAAZkHAAIA'
        'QUUDCABVVA0AByZjOGsmYzhrJmM4a1Tt3tMUNMRT3NWW9s++EEub+S5+UNdVUaJ/osG5'
        'aFeGUEsHCAAAAAAgAAAAAgAAAFBLAQIUAxQACQBjAM9MIl4JQQtmMgAAACwBAAAIACMA'
        'AAAAAAAAAACkgQAAAABsaXN0LnR4dHV4CwABBPYBAAAEAAAAAAGZBwABAEFFAwgAVVQF'
        'AAEmYzhrUEsBAhQDFAAJAGMAz0wiXgAAAAAgAAAAAgAAAAYAIwAAAAAAAAAAAKSBkwAA'
        'AGhpLnR4dHV4CwABBPYBAAAEAAAAAAGZBwACAEFFAwgAVVQFAAEmYzhrUEsFBgAAAAAC'
        'AAIAsAAAABIBAAAAAA=='),
  };
  for (final MapEntry(key: program, value: text) in locked.entries) {
    test('a file with a password opens with it: $program', () async {
      final bytes = base64.decode(text);
      Future<FileEntry> open(String? password) async {
        await File(p.join(home, 'Things.zip')).writeAsBytes(bytes);
        return source.extract(
          at('Things.zip'),
          source.root,
          password: password,
        );
      }

      await expectLater(open(null), problem(FileProblemKind.locked));
      for (final wrong in ['', 'mat khau']) {
        await expectLater(open(wrong), problem(FileProblemKind.wrongPassword));
      }
      expect(everything(), ['Things.zip']);
      await open('mật khẩu');
      expect(read('Things/hi.txt'), 'hi');
      expect(read('Things/list.txt'), 'Milk and bread\n' * 20);

      // Changed on its way: no file comes out.
      bytes[30 + bytes[26] + bytes[28] + 20] ^= 1;
      await expectLater(open('mật khẩu'), throwsA(isA<FileProblem>()));
      expect(everything(), hasLength(4));
    });
  }

  test('what is packed comes out the same', () async {
    final noise = Uint8List.fromList(
      List.generate(700000, (i) => Random(i >> 4).nextInt(256)),
    );
    Future<void> put(String name, List<int> bytes) async {
      final file = File(p.join(home, name));
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes);
    }

    await put('Work/Báo cáo.txt', utf8.encode('xin chào ' * 50000));
    await put('Work/deep/noise.bin', noise);
    await put('Work/deep/photo.jpg', noise);
    await put('Work/none.txt', []);
    await Directory(p.join(home, 'Work/empty')).create();
    await put('b.txt', utf8.encode('b'));

    var told = 0;
    int? total;
    final made = await source.compress(
      [at('Work'), at('b.txt')],
      source.root,
      'Archive.zip',
      transfer: FileTransfer(
        onProgress: (bytes) => told += bytes,
        onTotal: (bytes) => total = bytes,
      ),
    );
    expect(made.name, 'Archive.zip');
    expect(made.size, lessThan(total!));
    expect(told, total);
    final second = await source.compress(
      [at('b.txt')],
      source.root,
      'Archive.zip',
    );
    expect(second.name, 'Archive (2).zip');

    final before = everything().where((name) => name.startsWith('Work'));
    told = 0;
    final out = await source.extract(
      made.id,
      source.root,
      transfer: FileTransfer(onProgress: (bytes) => told += bytes),
    );
    expect(out.name, 'Archive');
    expect(told, lessThanOrEqualTo(made.size!));
    expect(told, greaterThan(made.size! ~/ 2));
    for (final name in before) {
      final copy = p.join(home, 'Archive', name);
      if (name.endsWith('/')) {
        expect(Directory(copy).existsSync(), isTrue, reason: name);
      } else {
        expect(
          File(copy).readAsBytesSync(),
          File(p.join(home, name)).readAsBytesSync(),
          reason: name,
        );
      }
    }
  });

  test('a program can still run after the trip', () async {
    final file = File(p.join(home, 'tool/run.sh'));
    await file.parent.create();
    await file.writeAsString('echo hi');
    await File(p.join(home, 'tool/notes.txt')).writeAsString('hi');
    await Process.run('chmod', ['755', file.path]);
    await source.compress([at('tool')], source.root, 'tool.zip');
    await file.parent.delete(recursive: true);
    await source.extract(at('tool.zip'), source.root);
    expect(file.statSync().mode & 0x40, 0x40);
    expect(File(p.join(home, 'tool/notes.txt')).statSync().mode & 0x40, isZero);
  }, testOn: '!windows');

  test('a stop takes back what was made so far', () async {
    final file = File(p.join(home, 'big.bin')).openSync(mode: FileMode.write);
    final block = Uint8List.fromList(
      List.generate(1 << 20, (i) => i * 7 ^ i >> 5),
    );
    for (var i = 0; i < 60; i++) {
      file.writeFromSync(block);
    }
    file.closeSync();

    FileTransfer stopping() {
      late final FileTransfer transfer;
      return transfer = FileTransfer(onProgress: (_) => transfer.cancel());
    }

    await expectLater(
      source.compress(
        [at('big.bin')],
        source.root,
        'big.zip',
        transfer: stopping(),
      ),
      problem(FileProblemKind.cancelled),
    );
    expect(everything(), ['big.bin']);

    await source.compress([at('big.bin')], source.root, 'big.zip');
    await File(p.join(home, 'big.bin')).delete();
    await expectLater(
      source.extract(at('big.zip'), source.root, transfer: stopping()),
      problem(FileProblemKind.cancelled),
    );
    expect(everything(), ['big.zip']);
  });

  test('a place that only reads unpacks nothing', () async {
    final readOnly = LocalFileSource(
      id: const SourceId('home'),
      label: 'Home',
      rootPath: home,
      readOnly: true,
    );
    expect(readOnly.can(FileCapability.zip), isFalse);
    await expectLater(
      readOnly.extract(at('a.zip'), readOnly.root),
      problem(FileProblemKind.unsupported),
    );
  });
}
