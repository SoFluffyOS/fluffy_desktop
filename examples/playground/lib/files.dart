part of 'demo.dart';

class SampleFiles implements FileProvider {
  SampleFiles(this.remote);
  final bool remote;
  @override
  Set<Capability> get capabilities => const {
    Capability.browse,
    Capability.preview,
  };
  @override
  Future<List<Entry>> list(ResourceId? parent) async {
    if (parent == null) {
      return [
        (
          id: const ResourceId('a8'),
          name: remote ? 'Downloads' : 'Documents',
          folder: true,
        ),
        (id: const ResourceId('b2'), name: 'Archive', folder: true),
        (
          id: const ResourceId('c3'),
          name: remote ? 'Device info.txt' : 'Welcome.txt',
          folder: false,
        ),
      ];
    }
    if (parent.value == 'b2') return [];
    return [
      (
        id: const ResourceId('d1'),
        name: remote ? 'Trip notes.txt' : 'Ideas.txt',
        folder: false,
      ),
    ];
  }

  @override
  Future<String> open(ResourceId id) async => switch (id.value) {
    'c3' =>
      remote ? 'Pixel 9 • Simulated device\nNo network connection is used.' : 'Welcome to Otter.\nOpen Notes from the dock to write a draft. Use the window menu to arrange your workspace.',
    'd1' => remote ? 'Train at 08:40\nMeet by the station café.' : 'Try a split view with Files and Notes.\nCustomize shortcuts in Settings.',
    _ => throw StateError('Unknown resource'),
  };
}

class _Browser extends StatefulWidget {
  const _Browser({required this.provider, required this.remote});
  final FileProvider provider;
  final bool remote;
  @override
  State<_Browser> createState() => _BrowserState();
}

class _BrowserState extends State<_Browser> {
  final path = <Entry>[];
  late Future<Object> request = load();
  Future<Object> load() async {
    final item = path.lastOrNull;
    if (item != null && !item.folder) return widget.provider.open(item.id);
    return widget.provider.list(item?.id);
  }

  void refresh() => setState(() {
    request = load();
  });
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: path.isEmpty
              ? Icon(
                  widget.remote ? Icons.phone_android : Icons.storage,
                  color: colors.primary,
                )
              : IconButton(
                  tooltip: 'Back',
                  onPressed: () {
                    path.removeLast();
                    refresh();
                  },
                  icon: const Icon(Icons.arrow_back),
                ),
          title: Text(
            path.lastOrNull?.name ??
                (widget.remote ? 'Pixel 9' : 'On this device'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            widget.remote ? 'Simulated paired files' : 'Local demo files',
          ),
          trailing: IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: refresh,
          ),
        ),
        const Divider(),
        FutureBuilder(
          future: request,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const LinearProgressIndicator();
            }
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: refresh,
                  child: const Text('Load failed · Retry'),
                ),
              );
            }
            final data = snapshot.data;
            if (data is String) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: SelectableText(data),
              );
            }
            final entries = data as List<Entry>;
            if (entries.isEmpty) {
              return const ListTile(title: Text('This folder is empty'));
            }
            return Column(
              children: [
                for (final e in entries)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    leading: Icon(
                      e.folder
                          ? Icons.folder_rounded
                          : Icons.description_outlined,
                      color: e.folder
                          ? const Color(0xffeda644)
                          : colors.primary,
                    ),
                    title: Text(e.name),
                    trailing: e.folder ? const Icon(Icons.chevron_right) : null,
                    onTap:
                        e.folder ||
                            widget.provider.capabilities.contains(
                              Capability.preview,
                            )
                        ? () {
                            path.add(e);
                            refresh();
                          }
                        : null,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
