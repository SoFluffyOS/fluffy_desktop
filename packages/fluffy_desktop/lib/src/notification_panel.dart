part of '../fluffy_desktop.dart';

/// A full-height column beside the right edge. It lists the host's
/// notifications, newest first, and the quick settings the host supports.
class _NotificationPanel extends StatefulWidget {
  const _NotificationPanel({required this.shell});
  final _DesktopState shell;

  @override
  State<_NotificationPanel> createState() => _NotificationPanelState();
}

class _NotificationPanelState extends State<_NotificationPanel> {
  _DesktopState get shell => widget.shell;
  NotificationProvider get provider => shell.widget.notifications!;

  final _drafts = <NotificationId, TextEditingController>{};
  final _sending = <NotificationId>{};
  final _failed = <NotificationId>{};
  final _scroll = ScrollController();
  final _scope = FocusScopeNode(debugLabel: 'Notifications');
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    // Relative times only need to advance while the panel is open.
    _clock = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
    // Take focus from the window behind, so Escape and the shell's shortcuts
    // reach the desktop even when no control in the panel is focused yet.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_scope.hasFocus) _scope.requestFocus();
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    for (final draft in _drafts.values) {
      draft.dispose();
    }
    _scroll.dispose();
    _scope.dispose();
    super.dispose();
  }

  /// Release drafts for notifications the host has removed.
  void _prune(List<DesktopNotification> items) {
    final live = {for (final item in items) item.id};
    final stale = _drafts.keys.where((id) => !live.contains(id)).toList();
    for (final id in stale) {
      final draft = _drafts.remove(id)!;
      WidgetsBinding.instance.addPostFrameCallback((_) => draft.dispose());
    }
    _sending.retainWhere(live.contains);
    _failed.retainWhere(live.contains);
  }

  String _appTitle(DesktopNotification item) =>
      shell.controller.provider.applications
          .where((app) => app.id == item.app)
          .firstOrNull
          ?.title ??
      item.appName ??
      item.app.value;

  Future<void> _send(DesktopNotification item) async {
    final draft = _drafts[item.id];
    final text = draft?.text.trim() ?? '';
    if (draft == null || text.isEmpty || _sending.contains(item.id)) return;
    setState(() {
      _sending.add(item.id);
      _failed.remove(item.id);
    });
    try {
      await provider.reply(item.id, text);
      if (!mounted) return;
      setState(() {
        _sending.remove(item.id);
        if (draft.text.trim() == text) draft.clear();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sending.remove(item.id);
        _failed.add(item.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 12, 12, 0),
    child: GlassPanel(
      radius: DesktopLook.of(context).radius,
      blur: shell.preferences.translucent,
      child: FocusScope(
        node: _scope,
        child: Semantics(
          container: true,
          explicitChildNodes: true,
          label: desktopL10n().notifications,
          child: ListenableBuilder(
            listenable: Listenable.merge([provider, ?shell.widget.system]),
            builder: _content,
          ),
        ),
      ),
    ),
  );

  Widget _content(BuildContext context, Widget? _) {
    final items = provider.notifications;
    _prune(items);
    final colors = context.palette;
    final now = DateTime.now();
    final tiles = _QuickTiles(
      provider: provider,
      battery: shell.widget.system?.battery,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 10, 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  desktopL10n().notifications,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
              if (items.isNotEmpty)
                DesktopButton(
                  onPressed: provider.clear,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  color: colors.primary,
                  child: Text(
                    desktopL10n().notificationsClearAll,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              DesktopIconButton(
                label: desktopL10n().notificationsClose,
                icon: LucideIcons.x,
                size: 32,
                iconSize: 17,
                onPressed: shell.toggleNotifications,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
            children: [
              if (tiles.visible) ...[tiles, const SizedBox(height: 10)],
              if (items.isEmpty)
                const _EmptyNotifications()
              else
                for (final item in items)
                  Padding(
                    key: ValueKey(item.id.value),
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _NotificationCard(
                      item: item,
                      appTitle: _appTitle(item),
                      icon: shell.icon(item.app, 20),
                      time: notificationAgeLabel(
                        notificationAge(item.time, now),
                      ),
                      draft: item.canReply
                          ? (_drafts[item.id] ??= TextEditingController())
                          : null,
                      sending: _sending.contains(item.id),
                      failed: _failed.contains(item.id),
                      onOpen: () => shell.openNotification(item),
                      onDismiss: () => provider.dismiss(item.id),
                      onAction: (action) => provider.perform(item.id, action),
                      onSend: () => _send(item),
                    ),
                  ),
            ],
          ),
        ),
        if (items.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Text(
              desktopL10n().notificationsOpenHere,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: colors.secondaryText),
            ),
          ),
      ],
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
      child: Column(
        children: [
          Icon(LucideIcons.bellOff, size: 30, color: colors.secondaryText),
          const SizedBox(height: 10),
          Text(
            desktopL10n().notificationsEmpty,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            desktopL10n().notificationsEmptyHint,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: colors.secondaryText),
          ),
        ],
      ),
    );
  }
}

/// Do Not Disturb and battery, when the host supports them.
class _QuickTiles extends StatelessWidget {
  const _QuickTiles({required this.provider, required this.battery});
  final NotificationProvider provider;
  final BatteryStatus? battery;

  bool get visible => provider.doNotDisturb != null || battery != null;

  @override
  Widget build(BuildContext context) {
    final quiet = provider.doNotDisturb;
    final source = provider.source;
    final level = battery;
    final tiles = [
      if (quiet != null)
        _Tile(
          icon: LucideIcons.moon,
          title: desktopL10n().doNotDisturb,
          subtitle: switch ((quiet, source)) {
            (true, final String device) => desktopL10n().doNotDisturbSilencing(
              device,
            ),
            (true, null) => desktopL10n().doNotDisturbOn,
            (false, final String device) => desktopL10n().doNotDisturbOffOn(
              device,
            ),
            (false, null) => desktopL10n().doNotDisturbOff,
          },
          trailing: SwitchToggle(
            value: quiet,
            onChanged: provider.setDoNotDisturb,
            size: SwitchToggleSize.compact,
            semanticLabel: desktopL10n().doNotDisturb,
          ),
        ),
      if (level != null)
        _Tile(
          icon: _batteryIcon(level),
          title: desktopL10n().battery,
          subtitle: level.description,
          trailing: Text(
            desktopL10n().batteryLevel(level.level),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ),
    ];
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth < 300 || tiles.length == 1
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: tiles,
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [for (final tile in tiles) Expanded(child: tile)],
              ),
            ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });
  final IconData icon;
  final String title, subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
      decoration: roundedDecoration(
        BorderRadius.circular(14),
        color: colors.well,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, size: 18), const Spacer(), trailing]),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: colors.secondaryText),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.appTitle,
    required this.icon,
    required this.time,
    required this.draft,
    required this.sending,
    required this.failed,
    required this.onOpen,
    required this.onDismiss,
    required this.onAction,
    required this.onSend,
  });

  final DesktopNotification item;
  final String appTitle, time;
  final Widget icon;
  final TextEditingController? draft;
  final bool sending, failed;
  final VoidCallback onOpen, onDismiss, onSend;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final summary = item.summary;
    final spoken = [
      appTitle,
      for (final line in item.lines)
        [line.title, line.body].where((part) => part.isNotEmpty).join(': '),
      time,
    ].join(', ');
    final draft = this.draft;
    return Container(
      decoration: roundedDecoration(
        BorderRadius.circular(14),
        color: colors.well,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              DesktopButton(
                onPressed: onOpen,
                semanticLabel: spoken,
                radius: 14,
                padding: const EdgeInsets.fromLTRB(12, 10, 40, 12),
                child: ExcludeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          icon,
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                text: appTitle,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                                children: [
                                  if (summary != null)
                                    TextSpan(
                                      text: '  ·  $summary',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: colors.secondaryText,
                                      ),
                                    ),
                                ],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                      for (final line in item.lines) ...[
                        const SizedBox(height: 8),
                        if (line.title.isNotEmpty)
                          Text(
                            line.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        if (line.body.isNotEmpty)
                          Text(
                            line.body,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 5,
                right: 4,
                child: DesktopIconButton(
                  label: desktopL10n().notificationDismiss,
                  icon: LucideIcons.x,
                  size: 28,
                  iconSize: 15,
                  onPressed: onDismiss,
                ),
              ),
            ],
          ),
          if (draft != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 6,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Semantics(
                          container: true,
                          enabled: true,
                          label: desktopL10n().notificationReplyTo(appTitle),
                          child: InputText(
                            controller: draft,
                            hintText: item.replyHint,
                            kind: InputKind.text,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => onSend(),
                          ),
                        ),
                      ),
                      ValueListenableBuilder(
                        valueListenable: draft,
                        builder: (context, value, _) => Button(
                          variant: ButtonVariant.primary,
                          label: desktopL10n().notificationSend,
                          enable: !sending && value.text.trim().isNotEmpty,
                          onPressed: onSend,
                        ),
                      ),
                    ],
                  ),
                  if (failed)
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        desktopL10n().notificationSendFailed,
                        style: TextStyle(fontSize: 12, color: colors.error),
                      ),
                    ),
                ],
              ),
            ),
          if (item.actions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final action in item.actions)
                    Button(
                      variant: ButtonVariant.secondary,
                      label: action.label,
                      onPressed: () => onAction(action.id),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
