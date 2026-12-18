# Shell widgets for other hosts

Some hosts have windows of their own: a mirror of a phone where Android draws and manages the windows, or a native compositor. They want Fluffy Desktop's dock, launcher, window switcher and notification panel, but not its window manager. These four pieces used to be private to `FluffyDesktop` and read `DesktopController`'s windows, so no other host could use them.

This note moves them into a package of their own that takes plain data, so every host draws the same widgets. Ferret's Desktop mode ([ferret#46](https://github.com/SoFluffyOS/ferret/issues/46)) was the first to ask; it now gives each phone app its own window and uses the whole desktop, so these widgets serve it either way.

## Where they live

A new package, `packages/fluffy_shell`, in this repository.

- **Not in sofluffy_ui.** sofluffy_ui is the general kit every SoFluffy app uses, published on pub.dev. A dock and a launcher are parts of a desktop: they carry desktop settings (dock edge, size, magnify), `DesktopLook` and their own strings. In sofluffy_ui every app would carry them, and each dock change would wait on a sofluffy_ui release. The rule in [AGENTS.md](../../AGENTS.md) already keeps desktop parts out of it.
- **Not in `fluffy_desktop`.** A host that only wants the dock shouldn't pull in the window manager, the file manager and liquid glass.

```
fluffy_desktop_core   (pure Dart: AppId, Application, DesktopNotification)
fluffy_design         (look, palette, buttons, glass panel)
        \           /
        fluffy_shell     <- dock, launcher, switcher, notification panel
             |
        fluffy_desktop   (window manager, frames, Settings, Files)
```

`fluffy_shell` depends on `fluffy_desktop_core`, `fluffy_design`, `fluffy_l10n` and sofluffy_ui only.

## What the widgets take

Each widget takes data and callbacks, never a controller:

- **Items.** An app or window as the shell shows it: an id, a title, an icon, and whether it's pinned, running (how many windows) and active.
- **Actions.** Callbacks: open, activate, close, pin. Menus take extra items from the host, which is how Ferret adds **Open in its own window**.
- **Look.** From `DesktopLook` and the palette, as now, plus the values that used to come from `DesktopPreferences` (glass on or off, dock size and edge), passed as fields.
- **Notifications.** `NotificationProvider` moves to `fluffy_shell`. `fluffy_desktop` exports it as before, so hosts don't change.

`fluffy_desktop` builds the same widgets from its windows. Ferret builds them from Android's tasks. Neither copies them.

## Strings

The pieces' strings move with them, into `fluffy_shell`'s own catalog (`shell_en.arb`, `shell_vi.arb`), read with `context.shellL10n` and `shellL10n()`, as [l10n.md](l10n.md) describes. A host registers the delegate beside the others.

## Customization

Ferret#46 asks that the desktop not be bound to one design system. Moving the pieces apart is the first step: a host can use the dock and draw its own launcher, or the other way round, and `FluffyDesktop` keeps its builders (`launcherBuilder`, `systemTrayBuilder`, `iconBuilder`) to swap a piece. Whole different looks, such as a taskbar, come later as other widgets in this package that take the same items.

## Order

One piece per change, each with its tests moved and passing, and `fluffy_desktop` on the new widget before the next:

1. The window switcher.
2. The notification panel, with `NotificationProvider`.
3. The launcher.
4. The dock, the largest: its lane, magnify and menus. Hiding when a window covers it stays in `fluffy_desktop`, which tells the dock through a flag, as Ferret will when an app fills the screen.

All four now live in `fluffy_shell`. `fluffy_desktop` keeps thin adapters: `_dock` in `dock.dart`, `_launcherPanel` in `menus.dart`, the switcher in `switcher.dart`, and the panel in `workspace.dart`. Each has a test in `fluffy_shell` that uses it with plain data and no window manager.
