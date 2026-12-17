import 'dart:convert';

import 'package:fluffy_desktop/fluffy_desktop.dart';

/// Small read-only fixture trees. Item IDs are opaque keys; paths such as
/// `/Trips/Seaside` are made from names, so the location bar can be typed
/// in. Nothing here reads storage or opens a network connection.
class SampleFiles extends FileSource {
  SampleFiles.local()
    : id = const SourceId('samples'),
      label = 'Sample files',
      kind = SourceKind.app {
    _index(root, const <String, Object>{
      'Documents': <String, Object>{
        'Ideas.txt': 'Try a split view with Files and Notes.\nCustomize shortcuts in Settings.',
        'Project brief.txt': 'Make a workspace for planning short trips.\n\nKeep maps, notes and train times together.',
        'Reading list.txt': 'Local railway history\nA field guide to shorebirds\nStreet photography after dark',
      },
      'Trips': <String, Object>{
        'Seaside': <String, Object>{
          'Itinerary.txt': 'Walk from the pier to the lighthouse.\nCatch the last ferry across the bay.',
        },
        'Tickets.txt': 'Saturday\nOutbound 08:40\nReturn 18:30',
      },
      'Recipes': <String, Object>{
        'Lemon tea.txt': 'Brew two cups of black tea. Stir in honey and the juice of half a lemon. Serve over ice.',
        'Groceries.txt': 'Lemons\nBread\nCheese\nApples',
      },
      'Archive': <String, Object>{},
      'Welcome.txt': 'Welcome to Otter\n\nThese files are local examples. Open a folder or edit a copy of a text file. Your original stays unchanged.',
      'Packing list.txt': 'Pack for the coast\n\nCamera and spare battery\nLight rain jacket\nNotebook\nWater bottle',
      'Field notes.txt': 'Low tide\n\nLook for herons under the rail bridge. The rocks are easiest to reach in the early afternoon.',
      'Shortcuts.txt': 'Arrange your windows\n\nDrag a window to the side of the screen or use its menu to snap it in place. Find keyboard shortcuts in Settings.',
    });
    places = [
      FilePlace('Documents', _named('Documents'), icon: PlaceIcon.documents),
      FilePlace('Trips', _named('Trips')),
    ];
  }

  SampleFiles.paired()
    : id = const SourceId('pixel'),
      label = 'Pixel 9',
      kind = SourceKind.remote {
    _index(root, const <String, Object>{
      'Downloads': <String, Object>{
        'Trip notes.txt': 'Train at 08:40\nMeet by the station café.',
        'Hours.txt': 'The visitor center opens at ten on Saturdays.',
      },
      'From phone': <String, Object>{
        'Places.txt': 'North pier\nOld market\nLighthouse',
        'To read.txt':
            'A short history of the coast\nSand dunes of the estuary',
      },
      'Shared': <String, Object>{
        'Directions.txt':
            'Take the footpath past the boat house and turn left.',
      },
      'Archive': <String, Object>{},
      'Device info.txt': 'Pixel 9\n\nThis is a simulated device. The playground uses an offline file tree.',
      'Meetup.txt': 'Bring a camera. We plan to meet by the ticket office.',
      'Rail schedule.txt':
          'Departures\n08:40 Local\n09:15 Express\n10:30 Local',
    });
    places = [
      FilePlace('Downloads', _named('Downloads'), icon: PlaceIcon.downloads),
    ];
  }

  @override
  final SourceId id;
  @override
  final String label;
  @override
  final SourceKind kind;
  @override
  late final List<FilePlace> places;

  @override
  Set<FileCapability> get capabilities => const {
    FileCapability.browse,
    FileCapability.read,
    FileCapability.paths,
  };

  @override
  String? pathOf(ResourceId id) {
    if (!_entries.containsKey(id)) return null;
    final names = <String>[];
    for (var at = id; at != root; at = _parents[at]!) {
      names.add(_entries[at]!.name);
    }
    return '/${names.reversed.join('/')}';
  }

  @override
  Future<ResourceId?> resolve(String path) async {
    var at = root;
    for (final name in path.split('/').where((p) => p.isNotEmpty)) {
      final next = _children[at]?.where((c) => _entries[c]!.name == name);
      if (next == null || next.isEmpty) return null;
      at = next.first;
    }
    return at;
  }

  @override
  ResourceId get root => const ResourceId('root');

  final _entries = <ResourceId, FileEntry>{};
  final _children = <ResourceId, List<ResourceId>>{};
  final _parents = <ResourceId, ResourceId>{};
  final _texts = <ResourceId, List<int>>{};
  int _serial = 0;

  /// The next list fails with this error, to show the browser's states.
  Object? failNext;

  void _index(ResourceId parent, Map<String, Object> tree) {
    if (parent == root) {
      _entries[root] = FileEntry(id: root, name: label, folder: true);
    }
    final children = <ResourceId>[];
    for (final MapEntry(key: name, value: contents) in tree.entries) {
      final id = ResourceId('entry-${++_serial}');
      final folder = contents is Map<String, Object>;
      final bytes = folder ? null : utf8.encode(contents as String);
      _entries[id] = FileEntry(
        id: id,
        name: name,
        folder: folder,
        size: bytes?.length,
        modified: DateTime(
          2026,
          11,
          3 + _serial % 20,
          9 + _serial % 9,
          _serial * 7 % 60,
        ),
      );
      _parents[id] = parent;
      children.add(id);
      if (folder) {
        _index(id, contents);
      } else {
        _texts[id] = bytes!;
      }
    }
    _children[parent] = children;
  }

  ResourceId _named(String name) =>
      _entries.values.firstWhere((e) => e.name == name).id;

  FileEntry _entry(ResourceId id) =>
      _entries[id] ?? (throw FileProblem(FileProblemKind.notFound, id));

  @override
  Future<FileEntry> stat(ResourceId id) async => _entry(id);

  @override
  Future<List<FileEntry>> list(ResourceId folder) async {
    final error = failNext;
    failNext = null;
    if (error != null) throw error;
    final children =
        _children[folder] ??
        (throw FileProblem(FileProblemKind.notFound, folder));
    return [for (final id in children) _entries[id]!];
  }

  @override
  Future<List<FileEntry>> ancestors(ResourceId id) async {
    final trail = <FileEntry>[_entry(id)];
    for (var at = _parents[id]; at != null; at = _parents[at]) {
      trail.insert(0, _entries[at]!);
    }
    return trail;
  }

  @override
  Stream<List<int>> openRead(ResourceId id) async* {
    yield _texts[id] ?? (throw FileProblem(FileProblemKind.notFound, id));
  }
}
