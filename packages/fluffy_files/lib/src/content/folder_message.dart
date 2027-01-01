import 'dart:async';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import '../browser/browser_tab.dart';
import '../browser/file_actions.dart';
import '../browser/file_browser.dart';
import '../common/message.dart';
import '../l10n.dart';
import '../workspace/source_status.dart';
import '../browser/file_commands.dart';

/// What [tab] shows in place of its items: why its source or folder can't be
/// read, that it is loading or that it is empty. Null when it has items.
/// [slow] shows the spinner, once loading takes a moment.
Widget? folderMessage(
  BuildContext context, {
  required FileBrowserState browser,
  required BrowserTab tab,
  required bool slow,
}) {
  final l10n = context.filesL10n;
  final status = browser.workspace.status(tab.source.id);
  if (!status.ready) {
    final access = status.state == SourceState.needsAccess;
    return FilesMessage(
      icon: access ? LucideIcons.lock : LucideIcons.smartphone,
      title: access
          ? l10n.filesNeedsPermission(tab.source.label)
          : l10n.filesNotConnected(tab.source.label),
      body: access ? l10n.filesAllowAccessHint : l10n.filesReconnectHint,
      actions: [
        if (status.fix != null)
          Button(
            variant: ButtonVariant.primary,
            label: status.fixLabel ?? l10n.filesFix,
            mainAxisSize: MainAxisSize.min,
            onPressed: status.fix,
          ),
        Button(
          variant: ButtonVariant.secondary,
          label: l10n.filesTryAgain,
          mainAxisSize: MainAxisSize.min,
          onPressed: () => unawaited(tab.refresh()),
        ),
      ],
    );
  }
  final problem = tab.problem;
  if (problem != null && !tab.loaded) {
    final (icon, title, body) = switch (problem.kind) {
      FileProblemKind.denied => (
        LucideIcons.lock,
        l10n.filesNoPermissionFolder,
        null,
      ),
      FileProblemKind.notFound => (
        LucideIcons.folder,
        l10n.filesFolderGone,
        l10n.filesFolderGoneHint,
      ),
      FileProblemKind.disconnected => (
        LucideIcons.smartphone,
        l10n.filesNotConnected(tab.source.label),
        null,
      ),
      FileProblemKind.unsupported => (
        LucideIcons.ban,
        l10n.filesCantBrowse,
        null,
      ),
      _ => (
        LucideIcons.circleAlert,
        l10n.filesCantOpenFolder,
        l10n.filesCantOpenFolderHint,
      ),
    };
    return FilesMessage(
      icon: icon,
      title: title,
      body: body,
      actions: [
        if (tab.canBack)
          Button(
            variant: ButtonVariant.secondary,
            label: l10n.filesGoBack,
            mainAxisSize: MainAxisSize.min,
            onPressed: tab.back,
          ),
        if (problem.kind == FileProblemKind.notFound &&
            tab.place.folder != tab.source.root)
          Button(
            variant: ButtonVariant.secondary,
            label: l10n.filesGoTo(tab.source.label),
            mainAxisSize: MainAxisSize.min,
            onPressed: () => browser.goToFolder(tab.source, tab.source.root),
          ),
        Button(
          variant: ButtonVariant.primary,
          label: l10n.filesTryAgain,
          mainAxisSize: MainAxisSize.min,
          onPressed: () => unawaited(tab.refresh()),
        ),
      ],
    );
  }
  if (!tab.loaded) {
    return Center(
      child: slow ? const FluffySpinner(size: 24) : const SizedBox.shrink(),
    );
  }
  if (tab.place.trash && tab.trashed.isEmpty) {
    return FilesMessage(
      icon: LucideIcons.trash2,
      title: l10n.filesTrashEmpty,
      body: l10n.filesTrashEmptyHint,
    );
  }
  if (!tab.place.trash && tab.entries.isEmpty) {
    if (tab.searching) {
      return FilesMessage(icon: LucideIcons.search, title: l10n.filesSearching);
    }
    if (tab.filter.isNotEmpty) {
      return FilesMessage(
        icon: LucideIcons.search,
        title: l10n.filesNoMatches(tab.filter),
      );
    }
    final hidden = tab.hiddenCount;
    return FilesMessage(
      icon: LucideIcons.folderOpen,
      title: l10n.filesFolderEmpty,
      body: hidden > 0 ? l10n.filesHiddenNotShown(hidden) : null,
      actions: [
        if (tab.source.can(FileCapability.createFolder))
          Button(
            variant: ButtonVariant.secondary,
            label: l10n.filesNewFolder,
            mainAxisSize: MainAxisSize.min,
            onPressed: () => unawaited(browser.newFolder()),
          ),
        if (browser.canPasteInto(tab.source))
          Button(
            variant: ButtonVariant.secondary,
            label: browser.pasteLabel(),
            mainAxisSize: MainAxisSize.min,
            onPressed: browser.paste,
          ),
        if (hidden > 0)
          Button(
            variant: ButtonVariant.ghost,
            label: l10n.filesShowHidden,
            mainAxisSize: MainAxisSize.min,
            onPressed: () =>
                browser.applySettings(tab.settings.copyWith(showHidden: true)),
          ),
      ],
    );
  }
  return null;
}
