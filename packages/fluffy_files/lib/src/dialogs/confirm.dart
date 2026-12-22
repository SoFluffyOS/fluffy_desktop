import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../l10n.dart';

Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
  bool destructive = false,
}) async {
  final ok = await DialogCard.show<bool>(
    context,
    builder: (context) => DesktopDialog(
      title: title,
      maxWidth: 440,
      actions: DialogActions(
        cancel: DialogActions.button(
          label: context.filesL10n.cancel,
          onPressed: () => Navigator.pop(context, false),
        ),
        primary: DialogActions.button(
          label: action,
          isPrimary: true,
          isDestructive: destructive,
          onPressed: () => Navigator.pop(context, true),
        ),
      ),
      child: Text(body, style: const TextStyle(fontWeight: FontWeight.w400)),
    ),
  );
  return ok ?? false;
}

void showNotice(BuildContext context, String message) {
  unawaited(
    DialogCard.show<void>(
      context,
      builder: (context) => DesktopDialog(
        maxWidth: 420,
        actions: DialogActions(
          primary: DialogActions.button(
            label: context.filesL10n.ok,
            isPrimary: true,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
    ),
  );
}
