import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:path/path.dart' as p;

import 'local_source.dart';

/// Ends the name of a file that is still being written.
const partSuffix = '.fluffy-part';

/// A path with what the disk says about it.
typedef FoundPath = (String, FileStat);

/// Looks for names that hold [query] in the folders inside [from], the
/// nearest first.
Stream<List<FoundPath>> searchBeside(
  String from,
  String query, {
  bool hidden = false,
}) => _beside(_search, (from: from, query: plainText(query), hidden: hidden));

/// Counts what is inside [folders].
Stream<FolderTally> measureBeside(List<String> folders) =>
    _beside(_measure, folders);

/// Runs [look] with [order] in an isolate of its own, and gives what it
/// sends. That one ends with its work, or as soon as nobody listens.
Stream<T> _beside<T, O>(void Function((SendPort, O)) look, O order) {
  ReceivePort? news;
  Isolate? worker;
  var over = false;
  late final StreamController<T> found;

  void end() {
    over = true;
    // It only reads, so it can end anywhere.
    worker?.kill(priority: Isolate.immediate);
    news?.close();
  }

  Future<void> start() async {
    final port = news = ReceivePort();
    port.listen((message) {
      if (message is T) {
        found.add(message);
      } else {
        // It's through, or it failed: what was found stays.
        end();
        unawaited(found.close());
      }
    });
    final isolate = await Isolate.spawn(
      look,
      (port.sendPort, order),
      onExit: port.sendPort,
      onError: port.sendPort,
    );
    worker = isolate;
    if (over) isolate.kill(priority: Isolate.immediate);
  }

  found = StreamController(onListen: () => unawaited(start()), onCancel: end);
  return found.stream;
}

typedef _Order = ({String from, String query, bool hidden});

/// The system's own view of itself, without end and without files.
const _notFiles = {'/proc', '/sys', '/dev'};

void _search((SendPort, _Order) work) {
  final (news, order) = work;
  final folders = Queue.of([order.from]);
  final since = Stopwatch()..start();
  var found = <FoundPath>[];
  void tell() {
    if (found.isNotEmpty) news.send(found);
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

void _measure((SendPort, List<String>) work) {
  final (news, folders) = work;
  final open = [...folders];
  final since = Stopwatch()..start();
  var files = 0, inside = 0, bytes = 0, unread = 0;
  void tell() {
    news.send((files: files, folders: inside, bytes: bytes, unread: unread));
    since.reset();
  }

  while (open.isNotEmpty) {
    final folder = open.removeLast();
    if (_notFiles.contains(folder)) continue;
    try {
      for (final item in Directory(folder).listSync(followLinks: false)) {
        if (item is Directory) {
          inside++;
          open.add(item.path);
        } else {
          files++;
          // A link takes next to nothing; what it leads to is elsewhere.
          if (item is File) bytes += math.max(0, item.statSync().size);
        }
        if (since.elapsedMilliseconds > 100) tell();
      }
    } on FileSystemException {
      unread++;
    }
  }
  tell();
}
