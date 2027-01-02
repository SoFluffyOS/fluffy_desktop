import 'dart:async';

import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'l10n.dart';
import 'labels.dart';
import 'media.dart';
import 'media_control.dart';
import 'sound.dart';
import 'notifications.dart';

/// A full-height column beside the right edge. It lists the host's
/// notifications, newest first, and the quick settings the host supports.
/// What plays shows at its top, then the ongoing notifications, apart from
/// the others.
class NotificationPanel extends StatefulWidget {
  const NotificationPanel({
    super.key,
    required this.notifications,
    required this.appIcon,
    required this.onOpen,
    required this.onClose,
    this.system,
    this.sound,
    this.onScreenshot,
    this.screenshotKeys,
    this.onSettings,
    this.settingsKeys,
    this.media,
    this.appTitle,
    this.glass = true,
  });

  final NotificationProvider notifications;

  /// What plays, shown at the top. Null takes the one a
  /// [DesktopMediaScope] above gives, if any.
  final MediaProvider? media;

  /// The phone's or computer's battery, shown beside Do Not Disturb.
  final SystemStatus? system;

  /// The device's sound here: its volume, and where it plays.
  final SoundOutput? sound;

  /// Takes a picture of the desktop, from a camera beside the gear.
  final VoidCallback? onScreenshot;

  /// The keys that take one, for the camera's tooltip.
  final String? screenshotKeys;

  /// Opens the desktop's Settings, from a gear beside the close button.
  final VoidCallback? onSettings;

  /// The keys that open Settings, for the gear's tooltip.
  final String? settingsKeys;

  /// An app's icon at a size in points.
  final Widget Function(AppId app, double size) appIcon;

  /// An app's name, or null to use the name the notification carries.
  final String? Function(AppId app)? appTitle;

  /// Called when a notification is pressed, to open what it's about.
  final ValueChanged<DesktopNotification> onOpen;

  /// Called by the panel's close button.
  final VoidCallback onClose;

  /// Whether the panel is frosted glass, or solid.
  final bool glass;

  @override
  State<NotificationPanel> createState() => _NotificationPanelState();
}

class _NotificationPanelState extends State<NotificationPanel> {
  NotificationProvider get provider => widget.notifications;

  final _drafts = <NotificationId, TextEditingController>{};
  final _sending = <NotificationId>{};
  final _failed = <NotificationId>{};

  /// Apps whose notifications show all, not stacked behind the newest.
  final _expanded = <AppId>{};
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

  static List<List<DesktopNotification>> _byApp(
    List<DesktopNotification> items,
  ) {
    final groups = <AppId, List<DesktopNotification>>{};
    for (final item in items) {
      (groups[item.app] ??= []).add(item);
    }
    return [...groups.values];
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
    final apps = {for (final item in items) item.app};
    _expanded.retainWhere(apps.contains);
  }

  /// Whether a reply is under way on [item]: typed, sending or failed. It
  /// stays in sight when the app's notifications stack.
  bool _replying(DesktopNotification item) =>
      (_drafts[item.id]?.text.trim().isNotEmpty ?? false) ||
      _sending.contains(item.id) ||
      _failed.contains(item.id);

  /// An app's notifications, newest first, as the panel shows them: all,
  /// or the newest with the others stacked behind it, but for those with
  /// a reply under way.
  List<DesktopNotification> _shown(List<DesktopNotification> group) {
    if (group.length == 1 || _expanded.contains(group.first.app)) {
      return group;
    }

    return [group.first, ...group.skip(1).where(_replying)];
  }

  Widget _card(DesktopNotification item, DateTime now) => Padding(
    key: ValueKey(item.id.value),
    padding: const EdgeInsets.only(bottom: 10),
    child: _NotificationCard(
      item: item,
      appTitle: _appTitle(item),
      icon: widget.appIcon(item.app, 20),
      time: notificationAgeLabel(notificationAge(item.time, now)),
      draft: item.canReply
          ? (_drafts[item.id] ??= TextEditingController())
          : null,
      sending: _sending.contains(item.id),
      failed: _failed.contains(item.id),
      onOpen: () => widget.onOpen(item),
      onDismiss: item.ongoing ? null : () => provider.dismiss(item.id),
      onAction: (action) => provider.perform(item.id, action),
      onSend: () => _send(item),
    ),
  );

  /// Under an app's notifications: how many more it has, or Show less.
  Widget? _stackButton(List<DesktopNotification> group, int shown) {
    final app = group.first.app;
    final expanded = _expanded.contains(app);
    final hidden = group.length - shown;
    if (group.length == 1 || (!expanded && hidden == 0)) return null;

    final label = expanded
        ? shellL10n().notificationsShowLess
        : shellL10n().notificationsMoreFrom(hidden, _appTitle(group.first));
    return Padding(
      key: ValueKey('stack:${app.value}'),
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: DesktopButton(
          onPressed: () => setState(() {
            if (!_expanded.remove(app)) _expanded.add(app);
          }),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          color: context.palette.primary,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              Icon(
                expanded ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                size: 15,
              ),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _appTitle(DesktopNotification item) =>
      widget.appTitle?.call(item.app) ?? item.appName ?? item.app.value;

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
      blur: widget.glass,
      child: FocusScope(
        node: _scope,
        child: Semantics(
          container: true,
          explicitChildNodes: true,
          label: shellL10n().notifications,
          child: ListenableBuilder(
            listenable: Listenable.merge([provider, ?widget.system, ?_media]),
            builder: _content,
          ),
        ),
      ),
    ),
  );

  MediaProvider? get _media =>
      widget.media ?? DesktopMediaScope.maybeOf(context);

  Widget _content(BuildContext context, Widget? _) {
    final items = provider.notifications;
    _prune(items);
    final ongoing = [
      for (final item in items)
        if (item.ongoing) item,
    ];
    final news = [
      for (final item in items)
        if (!item.ongoing) item,
    ];
    final media = _media;
    final playing = media?.nowPlaying != null;
    final colors = context.palette;
    final now = DateTime.now();
    final tiles = _QuickTiles(
      provider: provider,
      battery: widget.system?.battery,
      sound: widget.sound,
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
                  shellL10n().notifications,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
              if (news.isNotEmpty)
                DesktopButton(
                  onPressed: provider.clear,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  color: colors.primary,
                  child: Text(
                    shellL10n().notificationsClearAll,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              if (widget.onScreenshot case final onScreenshot?)
                DesktopIconButton(
                  label: shellL10n().takeScreenshot,
                  tooltip: switch (widget.screenshotKeys) {
                    final keys? => shellL10n().withKeys(
                      shellL10n().takeScreenshot,
                      keys,
                    ),
                    null => null,
                  },
                  icon: LucideIcons.camera,
                  onPressed: onScreenshot,
                ),
              if (widget.onSettings case final onSettings?)
                DesktopIconButton(
                  label: shellL10n().panelSettings,
                  tooltip: switch (widget.settingsKeys) {
                    final keys? => shellL10n().withKeys(
                      shellL10n().panelSettings,
                      keys,
                    ),
                    null => null,
                  },
                  icon: LucideIcons.settings,
                  size: 32,
                  iconSize: 17,
                  onPressed: onSettings,
                ),
              DesktopIconButton(
                label: shellL10n().notificationsClose,
                icon: LucideIcons.x,
                size: 32,
                iconSize: 17,
                onPressed: widget.onClose,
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
              if (media != null && playing) ...[
                MediaControl(
                  media: media,
                  appIcon: widget.appIcon,
                  appTitle: widget.appTitle,
                ),
                const SizedBox(height: 10),
              ],
              if (ongoing.isNotEmpty) ...[
                _SectionHeading(shellL10n().notificationsOngoing),
                for (final item in ongoing) _card(item, now),
              ],
              if (items.isEmpty && !playing)
                const _EmptyNotifications()
              else
                // An app's notifications together, where its newest is.
                for (final group in _byApp(news))
                  if (_shown(group) case final shown) ...[
                    for (final item in shown) _card(item, now),
                    ?_stackButton(group, shown.length),
                  ],
            ],
          ),
        ),
        if (items.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Text(
              shellL10n().notificationsOpenHere,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: colors.secondaryText),
            ),
          ),
      ],
    );
  }
}

/// The name of a part of the list, such as Ongoing.
class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
    child: Semantics(
      header: true,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: context.palette.secondaryText,
        ),
      ),
    ),
  );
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
            shellL10n().notificationsEmpty,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            shellL10n().notificationsEmptyHint,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: colors.secondaryText),
          ),
        ],
      ),
    );
  }
}

/// The quick settings in one row, as a Control Center's: Do Not Disturb
/// and the battery as squares, then the sound across the rest. Do Not
/// Disturb is a square to click, filled while it's on; the battery is its
/// level, with what it does in its tooltip.
class _QuickTiles extends StatelessWidget {
  const _QuickTiles({
    required this.provider,
    required this.battery,
    required this.sound,
  });
  final NotificationProvider provider;
  final BatteryStatus? battery;
  final SoundOutput? sound;

  /// Every tile's height, and a square's side.
  static const height = 52.0;

  bool get visible =>
      provider.doNotDisturb != null || battery != null || sound != null;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final quiet = provider.doNotDisturb;
    final level = battery;
    final sound = this.sound;
    final quietLabel = switch ((quiet, provider.source)) {
      (true, final String device) => shellL10n().doNotDisturbSilencing(device),
      (true, null) => shellL10n().doNotDisturbOn,
      (false, final String device) => shellL10n().doNotDisturbOffOn(device),
      _ => shellL10n().doNotDisturbOff,
    };
    return SizedBox(
      height: height,
      child: Row(
        spacing: 8,
        children: [
          if (quiet != null)
            Semantics(
              toggled: quiet,
              child: DesktopButton(
                key: const ValueKey('do not disturb'),
                tooltip: '${shellL10n().doNotDisturb} · $quietLabel',
                semanticLabel: shellL10n().doNotDisturb,
                width: height,
                height: height,
                radius: 14,
                background: quiet ? colors.primary : colors.well,
                onPressed: () => provider.setDoNotDisturb(!quiet),
                child: Icon(
                  LucideIcons.moon,
                  size: 20,
                  color: quiet ? FluffyColors.white : null,
                ),
              ),
            ),
          if (level != null)
            Semantics(
              container: true,
              label: shellL10n().batteryLabel(level.level, level.description),
              excludeSemantics: true,
              child: FluffyTooltip(
                message: level.description,
                child: Container(
                  key: const ValueKey('battery'),
                  width: height,
                  height: height,
                  decoration: roundedDecoration(
                    BorderRadius.circular(14),
                    color: colors.well,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 2,
                    children: [
                      Icon(
                        batteryIcon(level),
                        size: 18,
                        color: !level.charging && level.level < 20
                            ? colors.error
                            : null,
                      ),
                      Text(
                        shellL10n().batteryLevel(level.level),
                        maxLines: 1,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (sound != null) Expanded(child: _SoundRow(sound: sound)),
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
  final VoidCallback onOpen, onSend;

  /// Null for an ongoing notification, which can't be dismissed.
  final VoidCallback? onDismiss;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final summary = item.summary;
    final spoken = [
      appTitle,
      for (final line in item.lines)
        [line.title, line.body].where((part) => part.isNotEmpty).join(': '),
      if (item.progress?.fraction case final fraction?)
        shellL10n().notificationProgress((fraction * 100).round())
      else if (item.progress != null)
        shellL10n().notificationInProgress,
      time,
    ].join(', ');
    final draft = this.draft;
    final dismiss = onDismiss;
    final progress = item.progress;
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
                padding: EdgeInsets.fromLTRB(
                  12,
                  10,
                  dismiss == null ? 12 : 40,
                  12,
                ),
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
                      if (progress != null) ...[
                        const SizedBox(height: 10),
                        DesktopProgressBar(
                          key: const ValueKey('notification progress'),
                          value: progress.fraction,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (dismiss != null)
                Positioned(
                  top: 5,
                  right: 4,
                  child: DesktopIconButton(
                    label: shellL10n().notificationDismiss,
                    icon: LucideIcons.x,
                    size: 28,
                    iconSize: 15,
                    onPressed: dismiss,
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
                          label: shellL10n().notificationReplyTo(appTitle),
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
                          label: shellL10n().notificationSend,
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
                        shellL10n().notificationSendFailed,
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

/// The device's sound: a speaker that plays it here or leaves it on the
/// device, when the host can change that, or turns it off, its volume, and
/// the device's own list of where it can play.
class _SoundRow extends StatelessWidget {
  const _SoundRow({required this.sound});
  final SoundOutput sound;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: sound,
    builder: (context, _) {
      final colors = context.palette;
      final here = sound.playsHere;
      final silent = here == false || sound.volume == 0;
      final muted = switch (sound) {
        final MutableSound sound when here == null => sound.muted,
        _ => null,
      };
      final choose = switch (sound) {
        final RoutedSound sound => sound.chooseOutput,
        _ => null,
      };
      return Container(
        key: const ValueKey('sound'),
        height: _QuickTiles.height,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: roundedDecoration(
          BorderRadius.circular(14),
          color: colors.well,
        ),
        child: Row(
          spacing: 8,
          children: [
            Semantics(
              toggled: here ?? muted,
              child: DesktopIconButton(
                label: muted == null
                    ? shellL10n().soundPlayHere
                    : shellL10n().soundMute,
                icon: silent ? LucideIcons.volumeX : LucideIcons.volume2,
                size: 32,
                iconSize: 18,
                onPressed: switch ((here, sound)) {
                  (final here?, _) => () => sound.setPlaysHere(!here),
                  (_, final MutableSound sound) => () => sound.setMuted(
                    !sound.muted,
                  ),
                  _ => null,
                },
              ),
            ),
            Expanded(
              child: Semantics(
                label: shellL10n().soundVolume,
                child: FluffySlider(
                  value: sound.volume,
                  onChanged: sound.setVolume,
                ),
              ),
            ),
            if (choose != null)
              DesktopIconButton(
                label: shellL10n().soundChooseOutput,
                icon: LucideIcons.monitorSpeaker,
                size: 32,
                iconSize: 18,
                onPressed: choose,
              ),
          ],
        ),
      );
    },
  );
}
