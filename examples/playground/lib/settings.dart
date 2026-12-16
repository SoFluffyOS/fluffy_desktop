part of 'demo.dart';

class _Settings extends StatefulWidget {
  const _Settings({
    required this.keys,
    required this.dark,
    required this.desktop,
    required this.store,
  });
  final DesktopKeymap keys;
  final ValueNotifier<bool> dark;
  final DesktopController desktop;
  final MemoryLayout store;
  @override
  State<_Settings> createState() => _SettingsState();
}

class _SettingsState extends State<_Settings> {
  String query = '';
  bool matches(String text) => text.toLowerCase().contains(query.toLowerCase());
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([widget.keys, widget.dark]),
    builder: (context, _) {
      final items = <Widget>[
        if (matches('Appearance dark theme'))
          SwitchListTile(
            title: const Text('Dark theme'),
            value: widget.dark.value,
            onChanged: (v) => widget.dark.value = v,
          ),
        if (matches('Window layout'))
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save layout'),
                onPressed: () {
                  widget.desktop.saveLayout();
                  setState(() {});
                },
              ),
              TextButton(
                onPressed: widget.store.data == null
                    ? null
                    : widget.desktop.restoreLayout,
                child: const Text('Restore layout'),
              ),
            ],
          ),
        for (final command in DesktopCommand.values)
          if (matches('Keyboard shortcuts keymap ${command.label}'))
            ListTile(
              title: Text(command.label),
              subtitle: Text(widget.keys.label(command)),
              trailing: const Icon(Icons.edit_outlined, size: 18),
              onTap: () => showDialog<void>(
                context: context,
                builder: (_) => _Recorder(widget.keys, command),
              ),
            ),
        if (matches('Keyboard shortcuts keymap reset'))
          TextButton(
            onPressed: widget.keys.reset,
            child: const Text('Reset shortcuts'),
          ),
      ];
      return ListView(
        padding: const EdgeInsets.all(12),
        children: [
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search settings',
            ),
            onChanged: (v) => setState(() => query = v),
          ),
          const Divider(),
          if (items.isEmpty)
            const ListTile(title: Text('No matching settings')),
          ...items,
        ],
      );
    },
  );
}

class _Recorder extends StatefulWidget {
  const _Recorder(this.keys, this.command);
  final DesktopKeymap keys;
  final DesktopCommand command;
  @override
  State<_Recorder> createState() => _RecorderState();
}

class _RecorderState extends State<_Recorder> {
  String? pending;
  String? error;
  void save() {
    if (pending != null && widget.keys.assign(widget.command, pending!)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Focus(
    autofocus: true,
    onKeyEvent: (_, event) {
      if (event is! KeyDownEvent) return KeyEventResult.ignored;
      if (event.logicalKey == LogicalKeyboardKey.escape) {
        Navigator.pop(context);
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.enter) {
        save();
        return KeyEventResult.handled;
      }
      final key = DesktopKeymap.chord(event);
      if (key == null) return KeyEventResult.ignored;
      if (DesktopKeymap.reserved(key)) {
        setState(() {
          error = 'Reserved shortcut. Try another letter.';
          pending = null;
        });
        return KeyEventResult.handled;
      }
      final used = widget.keys.lookup(key);
      setState(() {
        error = used != null && used != widget.command
            ? 'Already used by ${used.label}'
            : null;
        pending = error == null ? key : null;
      });
      return KeyEventResult.handled;
    },
    child: AlertDialog(
      title: Text(widget.command.label),
      content: Text(
        error ??
            (pending == null
                ? 'Press Ctrl + Shift + a letter'
                : DesktopKeymap.describe(pending!)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: pending == null ? null : save,
          child: const Text('Apply'),
        ),
      ],
    ),
  );
}
