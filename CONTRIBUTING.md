# Contributing to Fluffy Desktop

Thanks for helping 👋 Fluffy Desktop is a small project, so every bug report, translation and pull request counts.

> TL;DR
> 1. Found a bug? Open an issue with the steps, the platform and a screenshot.
> 2. Want your language? See [Translate](#-translate).
> 3. Code? Read [AGENTS.md](AGENTS.md) for the conventions and design rules, run `scripts/check.sh`, open a pull request.

## 🐛 Report a bug

Open an issue and tell me:

- What you did, what you expected, and what happened instead.
- The platform (Windows, Linux, web, Android…), Flutter's version, and the commit you're on.
- A screenshot or a short video, if it shows something. The [playground](examples/playground/README.md) is the easiest place to reproduce a problem.

Found a security problem? Please don't open an issue. See [SECURITY.md](SECURITY.md).

## 🌐 Translate

Each package keeps its strings in `lib/l10n/arb/<name>_en.arb`. English is the source.

- The whole desktop speaks English and Vietnamese. A new language for the whole desktop goes in every package and in `FluffyL10n.languages`.
- The dock, launcher, switcher and notifications (`fluffy_shell`) and the shared controls (`fluffy_design`) also speak 16 more languages. Most of them were machine-assisted and wait for a native speaker: corrections are very welcome.

Copy the English file to `<name>_<language>.arb`, translate the values, keep every key and `{placeholder}`, and say who translated it in `@@x-translation`. Then run `flutter gen-l10n` in that package. The design is in [docs/design/l10n.md](docs/design/l10n.md).

## 💻 Write code

Set up once:

```sh
git clone --recurse-submodules https://github.com/SoFluffyOS/fluffy_desktop.git
cd fluffy_desktop
flutter pub get --enforce-lockfile
```

Then, for each change:

```sh
./scripts/check.sh               # format, analyze and every package's tests
./scripts/check.ps1              # the same on Windows
cd packages/fluffy_desktop && flutter test --timeout 60s
```

The checks also reject Material and Cupertino, English typed into a widget, translations that lack a key, and screenshots in `docs/` that aren't WebP. Add `--build-web --build-linux` (or `-BuildWeb -BuildWindows`) to build the playground too, and `--offline` (`-Offline`) with a filled Pub cache.

A good pull request:

- Does one thing, with a [conventional commit](https://www.conventionalcommits.org) subject: `feat(dock): …`, `fix(files): …`.
- Follows the [design rules](AGENTS.md#design-rules): continuous corners, islands without borders, colours from the palette, nothing that jumps on hover.
- Comes with a test that pins what changed: geometry for layout, the round trip for a new setting.
- Takes its strings from the catalogs, with the Vietnamese beside the English.
