# Game controls: playing touch games with a keyboard and mouse

Status, January 2027: everything in the first version is built, in `packages/fluffy_game_controls`, and Otter uses it. Ferret comes next.

Many Android games only know fingers. This is how a keyboard and a mouse could play them: you put controls on top of the game's own buttons, give each one a key, and the app turns keys into touches. Two apps need it, so it belongs here and not in either of them:

- **Otter** shows an Android app in a window on the phone or its monitor.
- **Ferret** shows the phone on a computer, over scrcpy.

## What others do

| | Controls | Editor | Sharing |
|---|---|---|---|
| [Google Play Games on PC](https://support.google.com/googleplay/answer/16263766?hl=en) | Tap and Joystick only | Drag onto the game's button, press a key, give it a label, drag a corner for the size. F12 shows or hides the labels | A text file. Not offered for games with controls of their own |
| [LDPlayer](https://www.ldplayer.net/support/introduction-to-keyboard-mapping.html) | Tap, repeated tap, move, view, skill, cursor key, fire, free look, macro | Drag icons onto the game, or click anywhere and type a key | [A share code](https://www.ldplayer.net/support/cloud-service-and-sharing-feature-for-keymaps-and-scripts.html), after signing in |
| [BlueStacks](https://www.bluestacks.com/features/moba-mode.html) | The same families, plus a MOBA pad (right click walks) and a skill pad with manual, quick and automatic casting | Drag and drop, many fields behind a gear | Not checked: its help pages refuse automated reading |
| [QtScrcpy](https://github.com/barry-ran/QtScrcpy/blob/dev/docs/KeyMapDes.md) | Tap, double tap, several taps, drag, steering wheel, mouse look | None: a JSON file written by hand. Others built [an editor for it](https://github.com/w4po/ScrcpyKeyMapper) | Files pasted in issues |
| [scrcpy-mask](https://github.com/AkiChase/scrcpy-mask) | 13 kinds, scripts included | Visual | Files |
| [XtMapper](https://xtr126.github.io/XtMapper-docs/guides/about) | Tap, pad, aim, swipe, pinch, macros | On the phone, over the game | Profiles per app |

All of them come down to the same few controls. Google ships two. The rest is depth for shooters and MOBA games.

## What people say

From the projects' own issue trackers, which anyone can read and check. Reading the Play Store and Reddit by machine didn't work, so there is no count of reviews here, and the paid phone apps are covered thinly.

**They want it, and they want it visual.** "Custom keyboard mapping" has been open at scrcpy [since 2019, with 70 thumbs up](https://github.com/Genymobile/scrcpy/issues/712). An early reply describes the whole feature: open an overlay, click where you want a button, assign a letter. People who got a JSON file instead ask others [to write it for them](https://github.com/barry-ran/QtScrcpy/issues/492).

**Stuck keys are the worst failure.** The character keeps walking, and the way out is to restart the tool or tap the phone ([QtScrcpy 271](https://github.com/barry-ran/QtScrcpy/issues/271), [433](https://github.com/barry-ran/QtScrcpy/issues/433), [344](https://github.com/barry-ran/QtScrcpy/issues/344)). One person offered $10 for a fix.

**Looking around with the mouse goes wrong in many ways:**
- The finger runs across the screen and presses the game's buttons on the way. They want [a limited area](https://github.com/barry-ran/QtScrcpy/issues/1257).
- The view [spins when the finger starts over](https://github.com/AkiChase/scrcpy-mask/issues/69) at the edge.
- Firing [interrupts the turn](https://github.com/AkiChase/scrcpy-mask/issues/24), because one finger did both.
- Up and down [don't match left and right](https://github.com/barry-ran/QtScrcpy/issues/270), and the speed [changes with the window's size](https://github.com/barry-ran/QtScrcpy/issues/443), which "messes your muscle memory".

**Movement pads differ from game to game.** Some games take a jump to the edge for a tap, so the finger has to [slide there](https://github.com/Xtr126/XtMapper/issues/10) or [wait first](https://github.com/barry-ran/QtScrcpy/issues/352). In others the pad appears where the finger lands, so it must [go back to the middle and not lift](https://github.com/barry-ran/QtScrcpy/issues/285). Shooters need [a key to walk and not run](https://github.com/barry-ran/QtScrcpy/issues/1132).

**Typing collides with playing.** Chat types into the game's keys. They asked for [a pause key, then for an automatic pause](https://github.com/Xtr126/XtMapper/issues/18) when a text field opens.

**The app's own shortcuts bite.** Ctrl+W [made the window disappear](https://github.com/barry-ran/QtScrcpy/issues/1037).

**Real touches and a mouse don't mix on Android.** One [stops the other](https://github.com/Xtr126/XtMapper/issues/13). While controls are on, everything has to go in as fingers.

**Setup is a chore on phone apps.** Search summaries of reviews for Octopus and Mantis mention ads after paying, plugins, and a service that drops out. I couldn't open the reviews, so take this as a hint.

## Bans

Some games forbid this, and it is the person's account on the line.

- Supercell says prohibited third-party software means [a permanent ban](https://supercell.com/en/safe-and-fair-play/). It names bots, automation and mods, and says nothing about keyboards.
- PUBG Mobile players are told [in a community answer](https://www.answeroverflow.com/m/1267434123077615690), not an official one, that a keyboard and mouse are only fine in the official PC emulator. Its own terms, and those of Free Fire, Call of Duty: Mobile and Genshin Impact, could not be read for this. Check them before naming any of these games in a text or a picture.

So:

- One key is one finger. No macros, no recoil scripts, no rapid fire in the first version.
- Nothing that hides what it is. scrcpy-mask adds random offsets and jitter to its touches; we don't.
- Say it once, in plain words, when someone first turns controls on: some online games don't allow this and may ban the account.
- No ready-made layouts for games that forbid it.

## Proposal

A package here, `fluffy_game_controls`. Ferret already has this repository as a submodule, so nothing needs copying, and both apps get the same look, languages and files.

### The split

**The engine** is plain Dart without widgets: a layout and the keys go in, fingers come out. It is tested without a device.

**The widgets** are the labels over the game, the editor, and a settings panel.

**The app** gives four things:

| The app gives | Otter | Ferret |
|---|---|---|
| A place for fingers: id, phase, position from 0 to 1 | `AndroidLink.touch`, which takes several fingers already | `MirrorControl.pointer` with ids from 1 up (0 is the mouse). Its pressed buttons are shared by all pointers, which needs a look |
| Mouse movement while the pointer is held | `HeldMouse`, made for Windows games | Code in `ferret_remote_input` holds the pointer on macOS and Windows. Linux is to check |
| The app's id, and when a text field opens | The window's package. The text field is to find out | The package of a window with an app of its own. On the whole phone's picture, the app in front |
| A place to keep layouts | App files | App files |

### Controls

First version:

| Control | Does | Settings |
|---|---|---|
| **Tap** | The finger is down while the key is | Key, whether it opens the chat |
| **Move** | Four keys, eight directions, one finger that slides from the middle | Keys, size, walk key |
| **Look** | The mouse turns the view | Speed, area, the key that takes the mouse. Up and down apart if people ask |

Firing is a Tap on the left mouse button, with a finger of its own, so a turn never stops for it.

Then, if people ask: **Skill** (hold a key, aim with the mouse, let go to cast; another key cancels), **Swipe**, and a gamepad as another source for the same controls. Left out on purpose: scripts, macros and repeated taps.

### Rules that come from the complaints

1. Every finger lifts when the window loses focus, the layout changes, the controls turn off, the link drops, or the app closes. One test for each.
2. Look has its own area, away from the game's buttons. At its edge the finger lifts and lands again in the middle, and that jump never counts as movement: what the mouse went further goes on from the middle.
3. Look's speed is in the game's own units, not in the window's pixels, and the same both ways.
4. While the controls are on, the mouse goes in as a finger and never as a mouse. Shortcuts of ours that a game would hit, such as Ctrl+W, wait.
5. F12 turns the controls off for typing, and on again. A Tap can say that it opens the chat: its key opens it, keys write until Enter or Escape, and then they play again. They can't pause by themselves, as Android's keyboard service ignores the text fields of a display that never takes the focus, and the controls need such a display. Escape always gives the pointer back.
6. A layout says where a button is from its nearest edge, measured by the picture's height. Games keep their buttons at the edges, so this should survive another window size better than fractions of the width. To be tried on real games before the file format is fixed.

### The labels and the editor

- A label is a small key cap over the game's button: clear, faint or hidden. It lights up while its key is down, and never takes a click.
- **Game controls** in the window's menu opens the editor. The game stays visible and gets no input. Once a game has controls, a button in the title bar turns them off and on.
- Click the game's button, press a key: that's a Tap. Move and Look come from a small bar, and so do the mouse's buttons, as a click there is a click on the game.
- A control is dragged into place, and its corner gives the size. Two controls on one key say so at once. Each change can be undone.
- It starts with W, A, S and D, with what a shooter has, or empty.

### Files

One JSON file per game: a version number, how strong the labels are, and the controls. Keys go by their place on the keyboard, so W, A, S and D stay under the same fingers in any layout. It holds no account, phone name or anything else about the person. Export and import are files, in the bar's menu (`GameLayoutFiles`), so sharing needs no server and no sign-in. The same file opens in Otter and Ferret. QtScrcpy's files could be imported later, since people already have them.

## Order of work

1. The engine with Tap and Move, and its tests.
2. Otter: labels and the editor, tried in a game that allows it.
3. Look, with the pointer held.
4. Files in and out.
5. Ferret takes the package.

## To find out first

- Does a game on a display of its own get several fingers at 60 moves a second without falling behind?
- Does a phone's refresh rate or a slow link make Look unusable? One scrcpy user [couldn't play with the delay](https://github.com/Genymobile/scrcpy/issues/712).
- Which games have keyboard controls of their own? Those need nothing from us, and the controls should stay off.
