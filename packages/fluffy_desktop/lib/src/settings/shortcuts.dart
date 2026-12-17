part of 'settings.dart';

class _ShortcutProfiles extends StatelessWidget {
  const _ShortcutProfiles(this.keys);
  final DesktopKeymap keys;

  @override
  Widget build(BuildContext context) => SettingsField(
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

/// What the recorder edits: one desktop or app command's shortcut.
class _Binding {
  const _Binding({
    required this.title,
    required this.current,
    required this.fallback,
    required this.prompt,
    required this.chordOf,
    required this.describe,
    required this.problem,
    required this.apply,
    required this.choices,
    required this.ownerOf,
  });

  factory _Binding.desktop(DesktopKeymap keys, DesktopCommand command) =>
      _Binding(
        title: command.label,
        current: keys.binding(command),
        fallback: command.defaultBinding(keys.profile),
        prompt: 'Press a Ctrl shortcut or choose one below.',
        chordOf: DesktopKeymap.chord,
        describe: DesktopKeymap.describe,
        problem: (chord) {
          if (DesktopKeymap.reserved(chord)) {
            return 'Reserved shortcut. Choose another combination.';
          }
          return switch (keys.owner(chord, except: command)) {
            final other? => 'Already used by $other',
            null => null,
          };
        },
        apply: (chord) {
          if (chord == null) {
            keys.unbind(command);
            return true;
          }
          return keys.assign(command, chord);
        },
        choices: DesktopKeymap.choices,
        ownerOf: (chord) => keys.owner(chord),
      );

  factory _Binding.app(
    DesktopKeymap keys,
    AppShortcuts app,
    AppShortcut command,
  ) => _Binding(
    title: command.label,
    current: keys.appBindings(command).firstOrNull,
    fallback: command.defaults.isEmpty
        ? null
        : KeyChords.normalize(command.defaults.first),
    prompt: 'Press a shortcut or choose one below.',
    chordOf: KeyChords.of,
    describe: KeyChords.describe,
    problem: (chord) => keys.appProblem(app, command, chord),
    apply: (chord) {
      if (chord == null) {
        keys.unbindApp(command);
        return true;
      }
      return keys.assignApp(app, command, chord);
    },
    choices: KeyChords.choices,
    ownerOf: (chord) =>
        keys.lookup(chord)?.label ?? keys.appCommand(app, chord)?.label,
  );

  final String title;
  final String? current, fallback;
  final String prompt;
  final String? Function(KeyEvent event) chordOf;
  final String Function(String chord) describe;

  /// Why a chord can't be used, or null when it can.
  final String? Function(String chord) problem;

  /// Sets the shortcut, or takes it away for null. False when refused.
  final bool Function(String? chord) apply;
  final List<String> choices;
  final String? Function(String chord) ownerOf;
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({
    required this.binding,
    required this.label,
    required this.custom,
  });

  /// Made when the row is pressed, so the recorder starts from now.
  final _Binding Function() binding;
  final String label;
  final bool custom;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final title = binding().title;
    return Semantics(
      hint: custom ? 'Edit custom shortcut' : 'Edit shortcut',
      child: DesktopButton(
        onPressed: () => DialogCard.show<void>(
          context,
          builder: (_) => _Recorder(binding: binding()),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final name = Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: custom ? colors.primary : colors.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                  final keys = Text(
                    label,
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
                      children: [name, const SizedBox(height: 3), keys],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: name),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: keys,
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

/// Heads an app's commands on the Shortcuts page.
class _ShortcutGroup extends StatelessWidget {
  const _ShortcutGroup(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(14, 16, 14, 4),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: context.palette.secondaryText,
        ),
      ),
    ),
  );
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
          'Remove your changes to the ${selected.label} profile and to app shortcuts. Other profiles keep their shortcuts.',
        ),
      ),
    );
    if (reset == true && context.mounted && selected == keys.profile) {
      keys.reset();
      for (final app in keys.apps) {
        keys.resetApps(app);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Button(
        variant: ButtonVariant.ghost,
        onPressed: keys.customized || keys.apps.any(keys.appsCustomized)
            ? () => _confirm(context)
            : null,
        icon: const Icon(LucideIcons.rotateCcw, size: 16),
        label: 'Reset shortcuts',
      ),
    ),
  );
}

class _Recorder extends StatefulWidget {
  const _Recorder({required this.binding});
  final _Binding binding;
  @override
  State<_Recorder> createState() => _RecorderState();
}

class _RecorderState extends State<_Recorder> {
  _Binding get binding => widget.binding;
  late String? _pending = binding.current;
  String? _error;
  bool _changed = false;

  void _capture(String? candidate) {
    setState(() {
      _pending = candidate;
      _error = candidate == null ? null : binding.problem(candidate);
      _changed = _error == null && candidate != binding.current;
    });
  }

  void _apply() {
    if (!_changed) return;
    if (!binding.apply(_pending)) {
      _capture(_pending);
      return;
    }
    Navigator.pop(context);
  }

  KeyEventResult _record(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    final plain =
        !keyboard.isControlPressed &&
        !keyboard.isMetaPressed &&
        !keyboard.isAltPressed;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape && plain) {
      Navigator.pop(context);
      return KeyEventResult.handled;
    }
    // Tab moves between the dialog's buttons.
    if (key == LogicalKeyboardKey.tab && plain) return KeyEventResult.ignored;
    if (!node.hasPrimaryFocus) {
      // A focused button keeps the keys that press it.
      if (plain) return KeyEventResult.ignored;
    } else if (key == LogicalKeyboardKey.enter &&
        plain &&
        !keyboard.isShiftPressed) {
      _apply();
      return KeyEventResult.handled;
    }
    final chord = binding.chordOf(event);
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
        title: binding.title,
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
              binding.prompt,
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
                  : ShortcutCaps(binding.describe(_pending!)),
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
                for (final chord in binding.choices)
                  MenuEntry(
                    label: binding.describe(chord),
                    shortcut: binding.ownerOf(chord),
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
                  onPressed: () => _capture(binding.fallback),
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
