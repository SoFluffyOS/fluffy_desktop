import 'package:fluffy_desktop/fluffy_desktop.dart';

/// Small fixture trees. The viewer sees opaque keys with no directory
/// information. Nothing here reads storage or opens a network connection.
class SampleFiles implements FileProvider {
  SampleFiles.local() {
    _index(null, const <String, Object>{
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
  }

  SampleFiles.paired() {
    _index(null, const <String, Object>{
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
  }

  final _folders = <ResourceId?, List<Entry>>{};
  final _texts = <ResourceId, String>{};
  int _serial = 0;
  Object? failNext;

  void _index(ResourceId? parent, Map<String, Object> tree) {
    final entries = <Entry>[];
    for (final MapEntry(key: name, value: contents) in tree.entries) {
      final id = ResourceId('entry-${++_serial}');
      final directory = contents is Map<String, Object>;
      entries.add((id: id, name: name, folder: directory));
      if (directory) {
        _index(id, contents);
      } else {
        _texts[id] = contents as String;
      }
    }
    _folders[parent] = List.unmodifiable(entries);
  }

  @override
  Set<Capability> get capabilities => const {
    Capability.browse,
    Capability.preview,
  };

  @override
  Future<List<Entry>> list(ResourceId? parent) async {
    final error = failNext;
    failNext = null;
    if (error != null) throw error;
    return _folders[parent] ?? (throw StateError('Unknown folder'));
  }

  @override
  Future<String> open(ResourceId id) async =>
      _texts[id] ?? (throw StateError('Unknown file'));
}
