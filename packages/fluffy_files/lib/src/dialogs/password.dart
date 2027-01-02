import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';

/// Asks for the password of the archive [name], or returns null when nobody
/// gives one. [wrong] says that the last one wasn't right.
Future<String?> askPassword(
  BuildContext context,
  String name, {
  bool wrong = false,
}) => DialogCard.show<String>(
  context,
  builder: (context) => _PasswordDialog(name: name, wrong: wrong),
);

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog({required this.name, required this.wrong});

  final String name;
  final bool wrong;

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _password = TextEditingController();
  final _focus = FocusNode();
  bool _hidden = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _password.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit() {
    if (_password.text.isNotEmpty) Navigator.pop(context, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.filesL10n;
    return DesktopDialog(
      title: l10n.filesPasswordTitle(widget.name),
      maxWidth: 420,
      actions: ValueListenableBuilder(
        valueListenable: _password,
        builder: (context, value, _) => DialogActions(
          cancel: DialogActions.button(
            label: l10n.cancel,
            onPressed: () => Navigator.pop(context),
          ),
          primary: DialogActions.button(
            label: l10n.filesExtract,
            isPrimary: true,
            onPressed: value.text.isEmpty ? null : _submit,
          ),
        ),
      ),
      child: InputText(
        controller: _password,
        focusNode: _focus,
        hintText: l10n.filesPassword,
        errorText: widget.wrong ? l10n.filesProblemWrongPassword : null,
        obscureText: _hidden,
        kind: InputKind.code,
        textStyle: context.fluffyTheme.typography.base2,
        onSubmitted: (_) => _submit(),
        suffix: DesktopIconButton(
          label: _hidden ? l10n.filesPasswordShow : l10n.filesPasswordHide,
          icon: _hidden ? LucideIcons.eye : LucideIcons.eyeOff,
          size: 28,
          iconSize: 16,
          onPressed: () => setState(() => _hidden = !_hidden),
        ),
      ),
    );
  }
}
