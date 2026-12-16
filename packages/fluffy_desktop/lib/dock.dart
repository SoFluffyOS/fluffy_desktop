part of 'fluffy_desktop.dart';

class _Dock extends StatelessWidget {
  const _Dock({required this.shell});
  final _DesktopState shell;
  @override
  Widget build(BuildContext context) {
    final c = shell.c;
    final color = Theme.of(context).colorScheme;
    final apps = c.provider.applications;
    final available = c.access == Access.available;
    return LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxWidth < 560;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Material(
              elevation: 14,
              color: color.surface.withValues(alpha: .94),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: color.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: SizedBox(
                  height: 60,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Launcher',
                        onPressed: available ? shell.toggle : null,
                        icon: Icon(
                          shell.launcher ? Icons.close : Icons.apps_rounded,
                        ),
                      ),
                      if (available)
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: math.max(
                              100.0,
                              box.maxWidth - (compact ? 155 : 340),
                            ),
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                for (final app in apps) ...[
                                  if (!c.windows.any((w) => w.app.id == app.id))
                                    IconButton(
                                      tooltip: 'Open ${app.title}',
                                      icon: shell.icon(app.id, 34),
                                      onPressed: () => shell.launch(app.id),
                                    ),
                                  for (final w in c.windows.where(
                                    (w) => w.app.id == app.id,
                                  ))
                                    GestureDetector(
                                      onSecondaryTapUp: (d) => _menu(
                                        context,
                                        d.globalPosition,
                                        w,
                                        c,
                                        shell.widget.allowSnap,
                                      ),
                                      onLongPressStart: (d) => _menu(
                                        context,
                                        d.globalPosition,
                                        w,
                                        c,
                                        shell.widget.allowSnap,
                                      ),
                                      child: Stack(
                                        alignment: Alignment.bottomCenter,
                                        children: [
                                          IconButton(
                                            tooltip:
                                                '${app.title} · ${w.id.value}',
                                            isSelected: w.active,
                                            style: IconButton.styleFrom(
                                              backgroundColor: w.active
                                                  ? color.primaryContainer
                                                  : null,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                              ),
                                            ),
                                            onPressed: () {
                                              if (shell.launcher) {
                                                shell.toggle();
                                              }
                                              if (w.active) {
                                                c.minimize(w.id);
                                              } else {
                                                c.activate(w.id);
                                              }
                                            },
                                            icon: shell.icon(app.id, 34),
                                          ),
                                          IgnorePointer(
                                            child: AnimatedContainer(
                                              duration: DesktopStyle.motion,
                                              width: w.active ? 16 : 5,
                                              height: 3,
                                              decoration: BoxDecoration(
                                                color: w.active
                                                    ? color.primary
                                                    : color.outline,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      const VerticalDivider(indent: 14, endIndent: 14),
                      if (shell.widget.systemTrayBuilder != null)
                        shell.widget.systemTrayBuilder!(context),
                      if (shell.widget.showClock && !compact) const _Clock(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Clock extends StatefulWidget {
  const _Clock();
  @override
  State<_Clock> createState() => _ClockState();
}

class _ClockState extends State<_Clock> {
  late final Timer timer;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 10), (_) => setState(() {}));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        '${TimeOfDay.fromDateTime(now).format(context)}\n${MaterialLocalizations.of(context).formatShortDate(now)}',
        textAlign: TextAlign.end,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Launcher extends StatefulWidget {
  const _Launcher({
    required this.apps,
    required this.launch,
    required this.icon,
  });
  final Iterable<Application> apps;
  final ValueChanged<AppId> launch;
  final IconBuilder icon;
  @override
  State<_Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<_Launcher> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final results = widget.apps.where(
      (a) => a.title.toLowerCase().contains(query.toLowerCase()),
    );
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(14),
      children: [
        TextField(
          autofocus: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search apps',
          ),
          onChanged: (v) => setState(() => query = v),
          onSubmitted: (_) {
            if (results.isNotEmpty) widget.launch(results.first.id);
          },
        ),
        const Divider(),
        if (results.isEmpty) const ListTile(title: Text('No matching apps')),
        for (final app in results)
          ListTile(
            leading: widget.icon(app.id, 38),
            title: Text(app.title),
            trailing: const Icon(Icons.arrow_outward, size: 16),
            onTap: () => widget.launch(app.id),
          ),
      ],
    );
  }
}
