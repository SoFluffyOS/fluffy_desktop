# Security

Fluffy Desktop draws a desktop around a host's apps and files. A hole in it could let one window read another's content, or make the file manager touch files it shouldn't, so thank you for looking 🙏

## 🔒 Report a vulnerability privately

Please don't open a public issue for a security problem.

Use GitHub's private reporting instead: open the **Security** tab of this repository and click **Report a vulnerability**. Only the maintainers see it.

A good report has:

- What an attacker can do, and what they need first.
- The steps to reproduce it, on which platform and which commit.
- A proof of concept, if you have one.

I'll answer within a week, keep you posted while it gets fixed, and credit you in the changelog if you want.

## 🧭 What's in scope

- `fluffy_local_files` reaching outside the folder it was given: a path that escapes its root, a rename that replaces a file, a write that leaves a half-written file behind.
- One window or host seeing another's content, drafts, settings or layout.
- Text from a file, a notification or a window title being run or interpreted instead of shown.
- Layout records or preferences carrying content, credentials or handles they shouldn't.

## 🙅 Out of scope

- The host's own apps, storage, network and authentication: Fluffy Desktop has none of its own.
- Bugs in Flutter, the platforms, or the packages Fluffy Desktop depends on. Report those upstream.
