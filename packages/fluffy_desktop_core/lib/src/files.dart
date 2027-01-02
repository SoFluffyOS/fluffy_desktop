import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'contracts.dart';
import 'plain_text.dart';

/// Names one file source within a workspace. Stable across runs, so pins can
/// refer to it.
extension type const SourceId(String value) {}

enum SourceKind { device, removable, remote, app }

/// What a source can do. Actions that need a missing capability are hidden or
/// disabled, so a read-only source shows a read-only browser.
enum FileCapability {
  browse,
  read,
  write,
  createFolder,
  rename,
  move,
  copy,
  trash,

  /// Lists trashed items, restores them and removes them for good.
  restore,
  delete,
  watch,
  paths,

  /// Unpacks the files [packingOf] knows, and makes ZIP files.
  zip,
}

enum FileKind {
  folder,
  text,
  code,
  image,
  audio,
  video,
  archive,
  document,
  other,
}

/// How what's in an archive is packed.
enum Packing {
  /// Many files, each compressed on its own.
  zip,

  /// Many files, compressed in one or more blocks.
  sevenZip,

  /// Many files one after another, compressed as one or not at all.
  tar,

  /// One file, compressed.
  one,
}

final _packed = RegExp(
  r'^(.+?)(?:\.(zip)|\.(tar|tar\.(?:gz|xz|bz2|zst)|tgz|txz|tbz2?|tzst)|\.(7z)'
  r'|\.(?:gz|xz|bz2|zst))$',
  caseSensitive: false,
);

/// How the archive called [name] is packed, or null when it's none that a
/// place with [FileCapability.zip] unpacks.
Packing? packingOf(String name) => switch (_packed.firstMatch(name)) {
  null => null,
  final match when match[2] != null => Packing.zip,
  final match when match[3] != null => Packing.tar,
  final match when match[4] != null => Packing.sevenZip,
  _ => Packing.one,
};

/// What the archive called [name] unpacks to, as "Photos" for
/// "Photos.tar.gz", or null when it's none that can be unpacked.
String? unpackedName(String name) => _packed.firstMatch(name)?[1];

/// Icons a place may ask for. The UI maps them to its own icon set.
enum PlaceIcon {
  home,
  desktop,
  documents,
  downloads,
  pictures,
  music,
  videos,
  folder,
  drive,
  phone,
  sdCard,
  usb,
  app,
}

/// A well-known folder shown under its source in the sidebar.
class FilePlace {
  const FilePlace(this.label, this.id, {this.icon = PlaceIcon.folder});

  final String label;
  final ResourceId id;
  final PlaceIcon icon;
}

class FileEntry {
  FileEntry({
    required this.id,
    required this.name,
    required this.folder,
    this.size,
    this.modified,
    bool? hidden,
  }) : hidden = hidden ?? name.startsWith('.');

  final ResourceId id;
  final String name;
  final bool folder;

  /// Bytes for files. Null when unknown and for folders.
  final int? size;
  final DateTime? modified;
  final bool hidden;

  /// The lowercase extension without its dot, or an empty string.
  String get extension {
    final dot = name.lastIndexOf('.');
    return dot <= 0 || folder ? '' : name.substring(dot + 1).toLowerCase();
  }

  FileKind get kind => folder ? FileKind.folder : kindOf(extension);

  static FileKind kindOf(String extension) => switch (extension) {
    'txt' ||
    'text' ||
    'md' ||
    'markdown' ||
    'log' ||
    'csv' ||
    'tsv' ||
    'srt' ||
    'vtt' ||
    'ass' ||
    'lrc' ||
    'nfo' => FileKind.text,
    'dart' ||
    'json' ||
    'yaml' ||
    'yml' ||
    'xml' ||
    'html' ||
    'css' ||
    'js' ||
    'ts' ||
    'py' ||
    'kt' ||
    'java' ||
    'swift' ||
    'c' ||
    'h' ||
    'cpp' ||
    'rs' ||
    'go' ||
    'sh' ||
    'bash' ||
    'zsh' ||
    'fish' ||
    'bat' ||
    'cmd' ||
    'ps1' ||
    'toml' ||
    'ini' ||
    'cfg' ||
    'conf' ||
    'config' ||
    'env' ||
    'properties' ||
    'gradle' ||
    'reg' ||
    'desktop' ||
    'plist' ||
    'arb' ||
    'jsx' ||
    'tsx' ||
    'mjs' ||
    'scss' ||
    'less' ||
    'vue' ||
    'svelte' ||
    'php' ||
    'rb' ||
    'lua' ||
    'pl' ||
    'r' ||
    'sql' ||
    'kts' ||
    'scala' ||
    'groovy' ||
    'cs' ||
    'cc' ||
    'hpp' ||
    'm' ||
    'zig' ||
    'tex' ||
    'diff' ||
    'patch' ||
    'vim' => FileKind.code,
    'png' ||
    'jpg' ||
    'jpeg' ||
    'gif' ||
    'webp' ||
    'bmp' ||
    'heic' ||
    'heif' ||
    'svg' ||
    'ico' => FileKind.image,
    'mp3' ||
    'wav' ||
    'flac' ||
    'ogg' ||
    'm4a' ||
    'aac' ||
    'opus' => FileKind.audio,
    'mp4' || 'mkv' || 'mov' || 'webm' || 'avi' || '3gp' => FileKind.video,
    'zip' ||
    'rar' ||
    '7z' ||
    'tar' ||
    'gz' ||
    'bz2' ||
    'xz' ||
    'zst' ||
    'tgz' ||
    'tbz2' ||
    'tbz' ||
    'txz' ||
    'tzst' ||
    'apk' => FileKind.archive,
    'pdf' ||
    'doc' ||
    'docx' ||
    'xls' ||
    'xlsx' ||
    'ppt' ||
    'pptx' ||
    'odt' ||
    'ods' ||
    'odp' ||
    'rtf' ||
    'epub' => FileKind.document,
    _ => FileKind.other,
  };

  @override
  bool operator ==(Object other) =>
      other is FileEntry &&
      other.id == id &&
      other.name == name &&
      other.folder == folder &&
      other.size == size &&
      other.modified == modified &&
      other.hidden == hidden;

  @override
  int get hashCode => Object.hash(id, name, folder, size, modified, hidden);

  @override
  String toString() => 'FileEntry($name${folder ? '/' : ''})';
}

enum FileProblemKind {
  notFound,
  exists,
  denied,
  noSpace,
  invalidName,
  busy,
  unsupported,
  disconnected,

  /// A file that is damaged, or packed in a way the source can't read.
  unreadable,

  /// A file that only opens with a password.
  locked,

  /// A password that isn't the file's.
  wrongPassword,
  cancelled,
  failed,
}

/// A categorized failure. The UI writes the message, so sources never leak
/// transport or platform details to the user.
class FileProblem implements Exception {
  const FileProblem(this.kind, [this.id]);

  final FileProblemKind kind;

  /// The item the problem is about, when there is one.
  final ResourceId? id;

  /// Map any error from a source to a problem.
  static FileProblem from(Object error, [ResourceId? id]) => switch (error) {
    FileProblem() => error,
    ResourceUnavailable(access: Access.denied) => FileProblem(
      FileProblemKind.denied,
      id,
    ),
    ResourceUnavailable() => FileProblem(FileProblemKind.disconnected, id),
    _ => FileProblem(FileProblemKind.failed, id),
  };

  @override
  String toString() => 'FileProblem(${kind.name}${id == null ? '' : ', $id'})';
}

/// Progress and cancellation for one item of an operation.
class FileTransfer {
  FileTransfer({this.onProgress, this.onTotal});

  /// Receives the number of bytes completed since the previous call.
  final void Function(int bytes)? onProgress;

  /// Receives the number of bytes there are, where only the source can tell.
  final void Function(int bytes)? onTotal;
  bool _cancelled = false;

  bool get cancelled => _cancelled;

  void cancel() => _cancelled = true;

  void report(int bytes) => onProgress?.call(bytes);

  void expect(int bytes) => onTotal?.call(bytes);

  /// Throws [FileProblemKind.cancelled] once [cancel] was called.
  void check() {
    if (_cancelled) throw const FileProblem(FileProblemKind.cancelled);
  }
}

/// Enough to restore a trashed item. [token] is opaque to everyone but the
/// source that issued it.
class TrashTicket {
  const TrashTicket({
    required this.source,
    required this.name,
    required this.from,
    required this.token,
    required this.folder,
    this.trashed,
    this.size,
  });

  final SourceId source;
  final String name;
  final bool folder;
  final DateTime? trashed;
  final int? size;

  /// The folder the item was in.
  final ResourceId from;
  final String token;
}

/// An item that [FileSource.search] found.
typedef FoundFile = ({
  FileEntry entry,

  /// The folder it's in.
  ResourceId folder,

  /// That folder as the user reads it, from the one the search began in,
  /// such as "Trips/2024".
  String where,
});

/// What [FileSource.measure] counted so far.
typedef FolderTally = ({
  int files,
  int folders,

  /// The files' sizes together.
  int bytes,

  /// Folders that couldn't be looked into, so there may be more.
  int unread,
});

/// Shows what is in files that Flutter can't read itself, such as a frame of
/// a video, a song's cover or a document's first page.
abstract interface class FilePictures {
  /// Whether files like [entry] can have a picture.
  bool has(FileEntry entry);

  /// An encoded picture about [side] pixels across its shorter side, or null
  /// when this file has none.
  Future<Uint8List?> picture(ResourceId id, int side);
}

/// One tree of files. Implement the primitives your storage supports and
/// list them in [capabilities]. The workspace composes them into multi-item
/// copy and move, transfers between sources, conflicts, progress and undo.
///
/// Every mutation throws [FileProblemKind.exists] instead of replacing an
/// item, and [FileProblemKind.unsupported] when the capability is missing.
abstract class FileSource {
  SourceId get id;

  /// Shown in the sidebar and in messages, such as "This phone" or "Pixel 9".
  String get label;
  SourceKind get kind;
  Set<FileCapability> get capabilities;
  ResourceId get root;

  /// Well-known folders shown under the source.
  List<FilePlace> get places => const [];

  bool can(FileCapability capability) => capabilities.contains(capability);

  Future<FileEntry> stat(ResourceId id);

  Future<List<FileEntry>> list(ResourceId folder);

  /// The folders from [root] down to [id], both included.
  Future<List<FileEntry>> ancestors(ResourceId id);

  /// Signals changes inside [folder]. Requires [FileCapability.watch].
  Stream<void> watch(ResourceId folder) => const Stream.empty();

  /// The path the user can read and type. Requires [FileCapability.paths].
  String? pathOf(ResourceId id) => null;

  Future<ResourceId?> resolve(String path) async => null;

  /// Finds items in the folders inside [folder] whose names hold [query],
  /// the nearest folders first. What is right in [folder] is left out: the
  /// caller has listed that. Folders that can't be read are passed over, and
  /// so are hidden ones unless [hidden] is set. Ends when nobody listens.
  Stream<List<FoundFile>> search(
    ResourceId folder,
    String query, {
    bool hidden = false,
  }) async* {
    final wanted = plainText(query);
    var level = [(folder, '')];
    while (level.isNotEmpty) {
      final next = <(ResourceId, String)>[];
      for (final (id, where) in level) {
        final List<FileEntry> entries;
        try {
          entries = await list(id);
        } on Object {
          continue;
        }
        final found = <FoundFile>[];
        for (final entry in entries) {
          if (entry.hidden && !hidden) continue;
          if (id != folder && plainText(entry.name).contains(wanted)) {
            found.add((entry: entry, folder: id, where: where));
          }
          if (entry.folder) {
            next.add((
              entry.id,
              where.isEmpty ? entry.name : '$where/${entry.name}',
            ));
          }
        }
        if (found.isNotEmpty) yield found;
      }
      level = next;
    }
  }

  /// Counts what is inside [folders], hidden items too, all the way down.
  /// Tells how far it is now and then, and everything at its end. Ends when
  /// nobody listens.
  Stream<FolderTally> measure(List<ResourceId> folders) async* {
    var files = 0, inside = 0, bytes = 0, unread = 0;
    final open = [...folders];
    while (open.isNotEmpty) {
      try {
        for (final entry in await list(open.removeLast())) {
          if (entry.folder) {
            inside++;
            open.add(entry.id);
          } else {
            files++;
            bytes += entry.size ?? 0;
          }
        }
      } on Object {
        unread++;
      }
      yield (files: files, folders: inside, bytes: bytes, unread: unread);
    }
  }

  /// Makes pictures of this source's videos, songs and the like, where
  /// something can.
  FilePictures? get pictures => null;

  Stream<List<int>> openRead(ResourceId id) => Stream.error(_missing);

  /// Reads [length] bytes from [start], or fewer at the file's end. A source
  /// that can go straight there should.
  Future<Uint8List> readPart(ResourceId id, int start, int length) async {
    final bytes = BytesBuilder(copy: false);
    var at = 0;
    await for (final chunk in openRead(id)) {
      final from = (start - at).clamp(0, chunk.length);
      final to = (start + length - at).clamp(from, chunk.length);
      bytes.add(chunk.sublist(from, to));
      at += chunk.length;
      if (at >= start + length) break;
    }
    return bytes.takeBytes();
  }

  Future<FileEntry> write(
    ResourceId folder,
    String name,
    Stream<List<int>> data, {
    int? length,
    FileTransfer? transfer,
  }) => _unsupported();

  Future<FileEntry> createFolder(ResourceId parent, String name) =>
      _unsupported();

  Future<FileEntry> rename(ResourceId id, String name) => _unsupported();

  Future<FileEntry> move(ResourceId id, ResourceId folder, {String? name}) =>
      _unsupported();

  Future<FileEntry> copy(
    ResourceId id,
    ResourceId folder, {
    String? name,
    FileTransfer? transfer,
  }) => _unsupported();

  /// Unpacks the archive [id] into [folder]: its one file or folder, or a
  /// folder named after it that holds everything. Takes a free name instead
  /// of an item's place. Fails with [FileProblemKind.locked] when it needs a
  /// [password]. Requires [FileCapability.zip].
  Future<FileEntry> extract(
    ResourceId id,
    ResourceId folder, {
    String? password,
    FileTransfer? transfer,
  }) => _unsupported();

  /// Packs [items] into a new ZIP file in [folder], called [name] or the
  /// nearest free name. Requires [FileCapability.zip].
  Future<FileEntry> compress(
    List<ResourceId> items,
    ResourceId folder,
    String name, {
    FileTransfer? transfer,
  }) => _unsupported();

  Future<TrashTicket> trash(ResourceId id) => _unsupported();

  Future<FileEntry> restore(TrashTicket ticket) => _unsupported();

  /// Items in this source's trash, most recent first.
  Future<List<TrashTicket>> trashed() => _unsupported();

  /// Removes a trashed item for good.
  Future<void> purge(TrashTicket ticket) => _unsupported();

  Future<void> delete(ResourceId id) => _unsupported();

  /// Reads up to [maxBytes] of a text file, replacing invalid UTF-8.
  Future<String> readText(ResourceId id, {int maxBytes = 512 * 1024}) async {
    final bytes = <int>[];
    await for (final chunk in openRead(id)) {
      bytes.addAll(chunk.take(maxBytes - bytes.length));
      if (bytes.length >= maxBytes) break;
    }
    return utf8.decode(bytes, allowMalformed: true);
  }

  static const _missing = FileProblem(FileProblemKind.unsupported);

  static Future<T> _unsupported<T>() => Future.error(_missing);
}
