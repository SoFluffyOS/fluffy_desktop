part of 'settings.dart';

class _ShortcutProfiles extends StatelessWidget {
  const _ShortcutProfiles(this.keys);
  final DesktopKeymap keys;

  @override
  Widget build(BuildContext context) => SettingsField(
    title: context.desktopL10n.shortcutsProfile,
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
              ? context.desktopL10n.shortcutsStandardHint
              : context.desktopL10n.shortcutsNavigationHint,
          style: TextStyle(fontSize: 12, color: context.palette.secondaryText),
        ),
      ],
    ),
  );
}

/// What the recorder edits: one desktop or app command's shortcut.
class _Binding {
  const _Binding({
    required this._title,
    required this.current,
    required this.fallback,
    this.app,
    required this.chordOf,
    required this.describe,
    required this.problem,
    required this.apply,
    required this.choices,
    required this.ownerOf,
    required this.reserved,
    required this.release,
    this.bindings,
    this.add,
    this.remove,
  });

  factory _Binding.desktop(DesktopKeymap keys, DesktopCommand command) =>
      _Binding(
        title: () => command.label,
        current: keys.binding(command),
        fallback: command.defaultBinding(keys.profile),
        chordOf: DesktopKeymap.chord,
        describe: DesktopKeymap.describe,
        problem: (chord) => keys.problem(command, chord),
        apply: (chord) {
          if (chord == null) {
            keys.unbind(command);
            return true;
          }
          return keys.assign(command, chord);
        },
        choices: DesktopKeymap.choices,
        ownerOf: (chord) => keys.owner(chord)?.name,
        reserved: DesktopKeymap.reserved,
        release: keys.release,
      );

  factory _Binding.app(
    DesktopKeymap keys,
    AppShortcuts app,
    AppShortcut command,
  ) => _Binding(
    title: () => command.label,
    current: keys.appBindings(command).firstOrNull,
    fallback: command.defaults.isEmpty
        ? null
        : KeyChords.normalize(command.defaults.first),
    app: app,
    chordOf: KeyChords.of,
    bindings: () => keys.appBindings(command),
    add: (chord) => keys.addApp(app, command, chord),
    remove: (chord) => keys.removeApp(command, chord),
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
    reserved: KeyChords.reserved,
    release: keys.release,
  );

  /// The command's name, looked up each time it shows.
  final String Function() _title;
  String get title => _title();
  final String? current, fallback;

  /// The app whose command is being edited, or null for a desktop
  /// command.
  final AppShortcuts? app;
  final String? Function(KeyEvent event) chordOf;
  final String Function(String chord) describe;

  /// Why a chord can't be used, or null when it can.
  final ShortcutProblem? Function(String chord) problem;

  /// Sets the shortcut, or takes it away for null. False when refused.
  final bool Function(String? chord) apply;
  final List<String> choices;
  final String? Function(String chord) ownerOf;

  /// Whether a chord is kept from this kind of command altogether.
  final bool Function(String chord) reserved;

  /// Takes a chord from whatever command has it.
  final void Function(String chord) release;

  /// For a command that can have several shortcuts: all of them now, and
  /// how to add or take away one.
  final List<String> Function()? bindings;
  final bool Function(String chord)? add;
  final void Function(String chord)? remove;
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
      hint: custom
          ? context.desktopL10n.shortcutsEditCustom
          : context.desktopL10n.shortcutsEdit,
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
      builder: (context) {
        final l10n = context.desktopL10n;
        return DesktopDialog(
          title: l10n.shortcutsResetTitle,
          actions: DialogActions(
            cancel: DialogActions.button(
              label: l10n.cancel,
              onPressed: () => Navigator.pop(context, false),
            ),
            primary: DialogActions.button(
              label: l10n.settingsReset,
              isPrimary: true,
              onPressed: () => Navigator.pop(context, true),
            ),
          ),
          child: Text(l10n.shortcutsResetBody(selected.label)),
        );
      },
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
        label: context.desktopL10n.shortcutsReset,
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
  ShortcutProblem? _error;
  bool _changed = false;

  void _capture(String? candidate) {
    setState(() {
      _pending = candidate;
      _error = candidate == null ? null : binding.problem(candidate);
      _changed = _error == null && candidate != binding.current;
    });
  }

  /// The command's shortcuts beside the one being recorded, when it can
  /// have several.
  List<String> get _all => binding.bindings?.call() ?? const [];

  bool get _canAdd =>
      binding.add != null &&
      _pending != null &&
      _error == null &&
      _all.isNotEmpty &&
      !_all.contains(_pending);

  void _add() {
    if (!_canAdd) return;
    if (!binding.add!(_pending!)) {
      _capture(_pending);
      return;
    }
    Navigator.pop(context);
  }

  /// Another command has the chord just pressed, and could give it up.
  bool get _taken =>
      _pending != null && _error != null && !binding.reserved(_pending!);

  void _moveHere() {
    final chord = _pending;
    if (chord == null || !_taken) return;
    binding.release(chord);
    if (!binding.apply(chord)) {
      _capture(chord);
      return;
    }
    Navigator.pop(context);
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
    final l10n = context.desktopL10n;
    return Focus(
      autofocus: true,
      onKeyEvent: _record,
      child: DesktopDialog(
        title: binding.title,
        actions: DialogActions(
          cancel: DialogActions.button(
            label: l10n.cancel,
            onPressed: () => Navigator.pop(context),
          ),
          secondary: binding.add == null || _all.isEmpty
              ? null
              : DialogActions.button(
                  label: l10n.shortcutsAdd,
                  onPressed: _canAdd ? _add : null,
                ),
          primary: DialogActions.button(
            label: l10n.shortcutsApply,
            isPrimary: true,
            onPressed: _changed ? _apply : null,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _all.isNotEmpty
                  ? l10n.shortcutsPromptMany
                  : binding.app == null
                  ? l10n.shortcutsPromptDesktop
                  : l10n.shortcutsPromptApp,
              style: TextStyle(color: colors.secondaryText, fontSize: 13),
            ),
            if (binding.remove != null && _all.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final chord in _all)
                    _HeldShortcut(
                      label: binding.describe(chord),
                      onRemove: () => setState(() => binding.remove!(chord)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
              decoration: roundedDecoration(
                BorderRadius.circular(12),
                color: colors.well,
                side: BorderSide(
                  color: _error == null ? colors.primary : colors.error,
                ),
              ),
              alignment: Alignment.center,
              child: _pending == null
                  ? Text(l10n.shortcutsUnassigned)
                  : ShortcutCaps(binding.describe(_pending!)),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          _error!.message(within: binding.app),
                          style: TextStyle(fontSize: 13, color: colors.error),
                        ),
                      ),
                    ),
                    if (_taken)
                      Button(
                        variant: ButtonVariant.ghost,
                        onPressed: _moveHere,
                        label: l10n.shortcutsMoveHere,
                      ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            DesktopMenuButton(
              label: l10n.shortcutsChoose,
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
              child: Row(
                children: [
                  const Icon(LucideIcons.keyboard, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.shortcutsChoose)),
                  const Icon(LucideIcons.chevronDown, size: 18),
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
                  label: l10n.shortcutsUnassign,
                ),
                Button(
                  variant: ButtonVariant.ghost,
                  onPressed: () => _capture(binding.fallback),
                  label: l10n.shortcutsUseDefault,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One of a command's shortcuts in the recorder, with a button that takes
/// it away at once.
class _HeldShortcut extends StatelessWidget {
  const _HeldShortcut({required this.label, required this.onRemove});
  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Container(
      padding: const EdgeInsets.only(left: 8),
      decoration: roundedDecoration(
        BorderRadius.circular(10),
        color: colors.well,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ShortcutCaps(label),
          DesktopIconButton(
            label: context.desktopL10n.shortcutsRemove(label),
            icon: LucideIcons.x,
            size: 28,
            color: colors.secondaryText,
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

/// Says which shortcuts run more than one command, with a way to change
/// each.
class _ShortcutConflicts extends StatelessWidget {
  const _ShortcutConflicts({required this.keys, required this.conflicts});
  final DesktopKeymap keys;
  final List<KeyConflict> conflicts;

  /// The recorder for the command a person most likely set last: an app's
  /// over the desktop's.
  _Binding _change(KeyConflict conflict) {
    if (conflict.apps.isNotEmpty) {
      final (app, command) = conflict.apps.last;
      return _Binding.app(keys, app, command);
    }
    return _Binding.desktop(keys, conflict.desktop.last);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final l10n = context.desktopL10n;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 10, 10, 4),
        padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
        decoration: roundedDecoration(
          BorderRadius.circular(12),
          color: colors.well,
          side: BorderSide(color: colors.error),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(LucideIcons.triangleAlert, size: 16, color: colors.error),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.shortcutsConflictsTitle(conflicts.length),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            for (final conflict in conflicts)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.shortcutsConflictLine(
                          KeyChords.describe(conflict.chord),
                          FluffyL10n.join(conflict.owners.map((o) => o.name)),
                        ),
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.secondaryText,
                        ),
                      ),
                    ),
                    Button(
                      variant: ButtonVariant.ghost,
                      label: l10n.shortcutsChange,
                      onPressed: () => DialogCard.show<void>(
                        context,
                        builder: (_) => _Recorder(binding: _change(conflict)),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
