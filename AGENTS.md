# AGENTS.md

Guidance for agents working in this repository. `CLAUDE.md` is a symlink to this file: edit this one.

## Project

Fluffy Desktop is a desktop shell made of Flutter widgets: windows, dock, launcher, notifications, Settings, a file manager and small tools. Otter and Ferret are its two hosts, and each mounts its own desktop. See [README.md](README.md) for the package graph and the public API.

## Commands

```sh
flutter pub get --enforce-lockfile
./scripts/check.sh            # format, analyze, every member's tests (check.ps1 on Windows)
cd packages/fluffy_desktop && flutter test --timeout 60s
cd examples/playground && flutter run -d windows   # or linux, chrome
```

Always run tests with a per-test limit (`--timeout`) and an outer one on the command, so a hung test can't stall a run.

## Conventions

- Conventional commits: `feat(dock): …`, `fix(files): …`. Never reword published history.
- Widgets only: `flutter/widgets.dart` and sofluffy_ui. No Material or Cupertino.
- `packages/sofluffy_ui` and `packages/fluffy_file_tree` are shared submodules. Put desktop-specific shapes and helpers in `fluffy_design`, not in sofluffy_ui.
- Build with sofluffy_ui and fluffy_design components. When one is missing, add it to fluffy_design rather than writing a one-off.
- Dispose every controller, listener, subscription and timer. Wrap a future you mean not to await in `unawaited(...)`.
- Keep to the style of the code around you, and keep files small and split by responsibility.
- Every visible change gets a test that pins it: geometry (sizes, padding, radii) for layout, the preference round-trip for a new setting.
- Docs speak to one reader in plain words, with no marketing words (seamless, effortless, unlock, blazing).
- Screenshots in `docs/` are retaken only when a release is published, never during development.

## Design rules

The desktop follows Apple's design language: continuous corners, nested curves, even spacing and quiet chrome. Check every new or changed surface against these rules, with islands on and off, in light and dark, on a phone and a desktop.

### Shape

1. **Every rounded corner is a superellipse.** Decorate with `roundedDecoration(radius, color:, side:, shadows:)` from fluffy_design, clip with `ClipRSuperellipse`, and paint with `canvas.drawRSuperellipse(RSuperellipse.fromRectAndRadius(…))`. Never use `BoxDecoration(borderRadius:)`, `ClipRRect`, `RoundedRectangleBorder` or `drawRRect`. Circles stay circles (`BoxShape.circle`).
2. **Corners nest.** A rounded shape inside another takes the outer radius minus the gap between them, and the gap is the same on every side they share. An island's radius is `DesktopLook.islandRadius` (the window's radius minus the spacing). A highlight around a tile has the tile's radius plus the inset.
3. **Radii and spacing come from the look.** Window radii from `DesktopLook.radii`, gaps from `DesktopLook.spacings`, everything else on a 4-point grid. Read the user's choice with `DesktopLook.of(context)`; never hard-code a window radius or gap.
4. **App icons are tiles.** `AppTile`: radius `size × .27`, glyph `size × .63`, the same visual size in the dock, the launcher and the title bar. A control that sits among tiles, such as the dock's launcher button, is drawn as a tile too.

### Islands and borders

5. **Islands are the default.** A window's parts sit apart as rounded islands on the window's glass (`DesktopIsland`, or a `WindowSurface` with `islands: true` that lays out its own).
6. **With islands, there are no borders.** Gaps and shadows set surfaces apart: no window outline, no hairline around cards or groups, no divider under the title bar or beside a sidebar. Draw a border or divider only when `DesktopLook.of(context).islands` is false.
7. **State is the exception.** Focus rings, the selected item's outline and an error outline always show. Draw them in a `foregroundDecoration`, so they never change a size.

### Spacing and layout

8. **Even padding.** A strip, panel or button has the same padding on all sides. Items in one row or strip share one size.
9. **A row ending in actions has exactly one `Expanded`**, holding all the text that may shrink, so the actions stay at the row's end. Pin it with a test.
10. **Nothing jumps.** Hover, selection, focus and loading never change the size or position of anything. Keep sizes fixed and draw state over them.
11. **Windows keep their gaps.** When the keyboard or another inset shrinks the work area, floating windows keep their gaps above and below and shrink instead (`Bounds.squeeze`).

### Colour, glass and motion

12. **Colours come from `context.palette`.** Don't hard-code a colour; add a palette entry if one is missing.
13. **Glass follows the preferences.** Windows use liquid glass, the dock and popovers `GlassPanel`. With **Transparency** or **Glass windows** off, they fall back to solid palette colours.
14. **Quiet indicators.** An open app has a 4-point dot under its icon. Only the active app's mark grows, up to the length the user picks.
15. **Short motion.** Hover and state changes take 120–200 ms. With **Reduce motion** on, they change at once.

### Controls

16. **One primary button** per dialog or card, for the real next step. Other actions are quiet (ghost) buttons.

### Touch

17. **Fingers get room.** On a phone or tablet's small screen (shortest side under 540), or with **Touch mode** on, targets are at least 40 points and the title bar is 44. A computer gets the mouse's compact sizes until the person turns Touch mode on: it's never turned on for them, and a small window is never taken for a phone.

### Text

18. **Tooltips are a name and its keys**, like "Close (Ctrl+W)". Gestures and tricks go in the docs, not in tooltips.
19. **Never build a sentence from pieces** (`'Delete ' + name + '?'`, or a plural made with `count == 1`). Use one message with arguments, so it can be translated.

## Strings and languages

Every string comes from a catalog. The design is [docs/design/l10n.md](docs/design/l10n.md).

- Strings live in each package's `lib/l10n/arb/<name>_en.arb`, with `_vi.arb` beside it. After editing one, run `flutter gen-l10n` in that package and commit the generated code.
- Read them with `context.desktopL10n` (or `context.designL10n`) in widgets, and `desktopL10n()` outside them.
- Never type English into a widget. `test/strings_test.dart` fails on it, and on a translation missing a key or placeholder.
- Never keep translated text in a model or a field built once. Keep an id or enum and look the text up when it shows; enum labels are getters.
- The file manager lives in `fluffy_files`, one folder per part of the window, with its own strings (`context.filesL10n`). It never imports `fluffy_desktop` or `fluffy_shell`: what only a desktop can do comes in through a scope, such as `FileWallpaperScope`.
- Lower packages (`fluffy_desktop_core`, `fluffy_window_manager`, `fluffy_local_files`) hold no text a person reads; their labels live in `fluffy_desktop/lib/src/labels.dart`.
- Every count is an ICU plural. Add a `@key` description when a word could be a verb or a noun, and for every placeholder.
- Dates, numbers and lists go through `intl` with `FluffyL10n.current`, and `FluffyL10n.join`.
- A new key gets its Vietnamese translation in the same change, following Ferret's word list. In `fluffy_desktop`, `fluffy_files`, `fluffy_shell` and `fluffy_design`, which Ferret uses in its 18 languages, it gets all of them: machine-assisted from Ferret's own wording is fine, and `@@x-translation` says so. `fluffy_game_controls` has English and Vietnamese until Ferret takes it.
