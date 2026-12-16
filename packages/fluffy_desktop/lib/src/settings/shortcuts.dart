part of 'settings.dart';

class _ShortcutProfiles extends StatelessWidget {
  const _ShortcutProfiles(this.keys);
  final DesktopKeymap keys;

  @override
  Widget build(BuildContext context) => _Field(
    title: 'Keymap profile',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            for (final profile in ShortcutProfile.values)
              ChoiceChip(
                selected: keys.profile == profile,
                label: Text(profile.label),
                onSelected: (_) => keys.profile = profile,
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          keys.profile == ShortcutProfile.standard
              ? 'Use letters and numbers. Select any command to edit it.'
              : 'Use the arrow keys for snapping and Page Up or Page Down for switching.',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.secondaryText,
          ),
        ),
      ],
    ),
  );
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({required this.keys, required this.command});
  final DesktopKeymap keys;
  final DesktopCommand command;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final custom = keys.isCustom(command);
    return Semantics(
      button: true,
      hint: custom ? 'Edit custom shortcut' : 'Edit shortcut',
      child: InkWell(
        onTap: () => showDialog<void>(
          context: context,
          builder: (context) => _Recorder(keys: keys, command: command),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final title = Text(
                      command.label,
                      style: TextStyle(
                        fontSize: 14,
                        color: custom ? colors.primary : colors.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                    final label = Text(
                      keys.label(command),
                      style: TextStyle(
                        color: colors.secondaryText,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                    if (box.maxWidth < 282 ||
                        MediaQuery.textScalerOf(context).scale(14) > 17) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [title, const SizedBox(height: 3), label],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: title),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: label,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                custom ? Icons.edit_rounded : Icons.edit_outlined,
                size: 16,
                color: custom ? colors.primary : colors.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResetShortcuts extends StatelessWidget {
  const _ResetShortcuts(this.keys);
  final DesktopKeymap keys;
  Future<void> _confirm(BuildContext context) async {
    final selected = keys.profile;
    final reset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset shortcuts?'),
        content: Text(
          'Remove your changes to the ${selected.label} profile. Other profiles keep their shortcuts.',
        ),
        scrollable: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (reset == true && context.mounted && selected == keys.profile) {
      keys.reset();
    }
  }

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: TextButton.icon(
      onPressed: keys.customized ? () => _confirm(context) : null,
      icon: const Icon(Icons.restart_alt_rounded, size: 18),
      label: const Text('Reset shortcuts'),
    ),
  );
}

class _Recorder extends StatefulWidget {
  const _Recorder({required this.keys, required this.command});
  final DesktopKeymap keys;
  final DesktopCommand command;
  @override
  State<_Recorder> createState() => _RecorderState();
}

class _RecorderState extends State<_Recorder> {
  DesktopKeymap get keys => widget.keys;
  DesktopCommand get command => widget.command;
  late String? _pending = keys.binding(command);
  String? _error;
  bool _changed = false;

  void _capture(String? candidate) {
    final owner = keys.lookup(candidate);
    setState(() {
      _pending = candidate;
      _error = switch (candidate) {
        null => null,
        _ when DesktopKeymap.reserved(candidate) =>
          'Reserved shortcut. Choose another combination.',
        _ when owner != null && owner != command =>
          'Already used by ${owner.label}',
        _ => null,
      };
      _changed = _error == null && candidate != keys.binding(command);
    });
  }

  void _apply() {
    if (!_changed) return;
    if (_pending == null) {
      keys.unbind(command);
    } else if (!keys.assign(command, _pending!)) {
      _capture(_pending);
      return;
    }
    Navigator.pop(context);
  }

  KeyEventResult _record(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      Navigator.pop(context);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter && node.hasPrimaryFocus) {
      _apply();
      return KeyEventResult.handled;
    }
    final chord = DesktopKeymap.chord(event);
    if (chord == null) return KeyEventResult.ignored;
    _capture(chord);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Focus(
      autofocus: true,
      onKeyEvent: _record,
      child: Dialog(
        insetPadding: const EdgeInsets.all(14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 384),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  command.label,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Press a Ctrl shortcut or choose one below.',
                  style: TextStyle(color: colors.secondaryText, fontSize: 13),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.well,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _error == null ? colors.primary : colors.error,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: _pending == null
                      ? const Text('Unassigned')
                      : ShortcutCaps(DesktopKeymap.describe(_pending!)),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        _error!,
                        style: TextStyle(fontSize: 13, color: colors.error),
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                PopupMenuButton<String>(
                  tooltip: 'Choose shortcut',
                  initialValue: _pending,
                  onSelected: _capture,
                  itemBuilder: (_) => [
                    for (final chord in DesktopKeymap.choices)
                      PopupMenuItem(
                        value: chord,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DesktopKeymap.describe(chord),
                              style: const TextStyle(fontSize: 13),
                            ),
                            if (keys.lookup(chord) case final existing?)
                              Text(
                                existing.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: colors.secondaryText,
                                ),
                              ),
                          ],
                        ),
                      ),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.keyboard_alt_outlined,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Choose shortcut',
                            style: TextStyle(
                              fontSize: 14,
                              color: colors.primary,
                            ),
                          ),
                        ),
                        const Icon(Icons.expand_more_rounded, size: 18),
                      ],
                    ),
                  ),
                ),
                Wrap(
                  spacing: 2,
                  children: [
                    TextButton(
                      onPressed: _pending == null ? null : () => _capture(null),
                      child: const Text('Unassign'),
                    ),
                    TextButton(
                      onPressed: () =>
                          _capture(command.defaultBinding(keys.profile)),
                      child: const Text('Use default'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Divider(),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: _changed ? _apply : null,
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
