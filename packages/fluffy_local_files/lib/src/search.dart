import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:isolate';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'local_source.dart';

/// Ends the name of a file that is still being written.
const partSuffix = '.fluffy-part';

/// A path with what the disk says about it.
typedef FoundPath = (String, FileStat);

/// Looks for names that hold [query] in the folders inside [from], the
/// nearest first, in an isolate of its own. That one ends with the search,
/// or as soon as nobody listens.
Stream<List<FoundPath>> searchBeside(
  String from,
  String query, {
  bool hidden = false,
}) {
  ReceivePort? news;
  Isolate? worker;
  var over = false;
  late final StreamController<List<FoundPath>> found;

  void end() {
    over = true;
    // It only reads, so it can end anywhere.
    worker?.kill(priority: Isolate.immediate);
    news?.close();
  }

  Future<void> start() async {
    final port = news = ReceivePort();
    port.listen((message) {
      if (message is List<FoundPath>) {
        found.add(message);
      } else {
        // It's through, or it failed: what was found stays.
        end();
        unawaited(found.close());
      }
    });
    final isolate = await Isolate.spawn(
      _search,
      (
        news: port.sendPort,
        from: from,
        query: plainText(query),
        hidden: hidden,
      ),
      onExit: port.sendPort,
      onError: port.sendPort,
    );
    worker = isolate;
    if (over) isolate.kill(priority: Isolate.immediate);
  }

  found = StreamController(onListen: () => unawaited(start()), onCancel: end);
  return found.stream;
}

typedef _Order = ({SendPort news, String from, String query, bool hidden});

/// The system's own view of itself, without end and without files.
const _notFiles = {'/proc', '/sys', '/dev'};

void _search(_Order order) {
  final folders = Queue.of([order.from]);
  final since = Stopwatch()..start();
  var found = <FoundPath>[];
  void tell() {
    if (found.isNotEmpty) order.news.send(found);
    found = [];
    since.reset();
  }

  while (folders.isNotEmpty) {
    final folder = folders.removeFirst();
    final List<FileSystemEntity> items;
    try {
      items = Directory(folder).listSync(followLinks: false);
    } on FileSystemException {
      continue;
    }
    final matches = <(String, String)>[];
    for (final item in items) {
      final name = p.basename(item.path);
      if (name.endsWith(partSuffix)) continue;
      if (!order.hidden && LocalFileSource.isHidden(item.path, name)) continue;
      if (item is Directory && !_notFiles.contains(item.path)) {
        folders.add(item.path);
      }
      if (folder == order.from) continue;
      if (plainText(name).contains(order.query)) matches.add((name, item.path));
    }
    matches.sort((a, b) => a.$1.compareTo(b.$1));
    for (final (_, path) in matches) {
      final stat = FileStat.statSync(path);
      if (stat.type == FileSystemEntityType.notFound) continue;
      found.add((p.normalize(path), stat));
    }
    if (found.length >= 100 || since.elapsedMilliseconds > 100) tell();
  }
  tell();
}
