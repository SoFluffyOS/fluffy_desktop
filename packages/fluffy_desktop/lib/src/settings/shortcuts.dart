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
          runSpacing: 6,
          children: [
            for (final profile in ShortcutProfile.values)
              ChoicePill(
                selected: keys.profile == profile,
                label: profile.label,
                onPressed: () => keys.profile = profile,
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          keys.profile == ShortcutProfile.standard
              ? 'Use letters and numbers. Select any command to edit it.'
              : 'Use the arrow keys for snapping and Page Up or Page Down for switching.',
          style: TextStyle(fontSize: 12, color: context.palette.secondaryText),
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
    final colors = context.palette;
    final custom = keys.isCustom(command);
    return Semantics(
      hint: custom ? 'Edit custom shortcut' : 'Edit shortcut',
      child: DesktopButton(
        onPressed: () => DialogCard.show<void>(
          context,
          builder: (_) => _Recorder(keys: keys, command: command),
        ),
        scales: false,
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
              custom ? LucideIcons.pencilLine : LucideIcons.pencil,
              size: 16,
              color: custom ? colors.primary : colors.secondaryText,
            ),
          ],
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
    final reset = await DialogCard.show<bool>(
      context,
      builder: (context) => DesktopDialog(
        title: 'Reset shortcuts?',
        actions: DialogActions(
          cancel: DialogActions.button(
            label: 'Cancel',
            onPressed: () => Navigator.pop(context, false),
          ),
          primary: DialogActions.button(
            label: 'Reset',
            isPrimary: true,
            onPressed: () => Navigator.pop(context, true),
          ),
        ),
        child: Text(
          'Remove your changes to the ${selected.label} profile. Other profiles keep their shortcuts.',
        ),
      ),
    );
    if (reset == true && context.mounted && selected == keys.profile) {
      keys.reset();
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Button(
        variant: ButtonVariant.ghost,
        onPressed: keys.customized ? () => _confirm(context) : null,
        icon: const Icon(LucideIcons.rotateCcw, size: 16),
        label: 'Reset shortcuts',
      ),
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
    final colors = context.palette;
    return Focus(
      autofocus: true,
      onKeyEvent: _record,
      child: DesktopDialog(
        title: command.label,
        actions: DialogActions(
          cancel: DialogActions.button(
            label: 'Cancel',
            onPressed: () => Navigator.pop(context),
          ),
          primary: DialogActions.button(
            label: 'Apply',
            isPrimary: true,
            onPressed: _changed ? _apply : null,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Press a Ctrl shortcut or choose one below.',
              style: TextStyle(color: colors.secondaryText, fontSize: 13),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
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
            DesktopMenuButton(
              label: 'Choose shortcut',
              color: colors.primary,
              entries: () => [
                for (final chord in DesktopKeymap.choices)
                  MenuEntry(
                    label: DesktopKeymap.describe(chord),
                    shortcut: keys.lookup(chord)?.label,
                    icon: chord == _pending ? LucideIcons.check : null,
                    onSelected: () => _capture(chord),
                  ),
              ],
              child: const Row(
                children: [
                  Icon(LucideIcons.keyboard, size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Choose shortcut')),
                  Icon(LucideIcons.chevronDown, size: 18),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Button(
                  variant: ButtonVariant.ghost,
                  onPressed: _pending == null ? null : () => _capture(null),
                  label: 'Unassign',
                ),
                Button(
                  variant: ButtonVariant.ghost,
                  onPressed: () =>
                      _capture(command.defaultBinding(keys.profile)),
                  label: 'Use default',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
