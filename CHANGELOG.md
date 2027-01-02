# Changelog

Fluffy Desktop has no releases yet: hosts pin a commit. This lists what the first public version holds.

## Unreleased

- 🎮 **Touch games with a keyboard**: a new package, `fluffy_game_controls`, puts keys over a game's own buttons, and W, A, S and D on its stick. A host shows its layer over the game and sends the fingers on. A window can now claim keys that would be a shortcut of the desktop, so a game gets them while you play. For shooters, a key takes the mouse to turn the view, its buttons fire, and Escape gives it back. A key can open the game's chat, and keys write there until Enter. A game's controls can be saved as a file and opened from one.
- 🍎 **Menus as on a Mac**: the row under the pointer or the keys fills with the accent, and choices sit in submenus: the wallpaper's **View** (icon sizes, show icons), **Arrange** and **Desktops**, and a window's **Snap** (halves, corners and thirds) and **Move to**.
- 🔑 **ZIP files with a password** open in Files once you type it, the old kind and AES alike.
- 📸 **Take a screenshot** of the desktop from the notification panel or with Ctrl + Shift + F5, where the host keeps the picture (`FluffyDesktop.onScreenshot`).
- 📌 **Keep on top** in a window's menu leaves it in front while you work in another, such as a video or a calculator. A host can put a window in the corner for it (`DesktopController.tuck`).
- 🏷️ A host that learns later which program a window belongs to can move it there (`DesktopController.giveTo`): it gets that app's icon, name and place in the dock.
- 🔇 A host whose sound always plays where it is can let the speaker in the notification panel mute it (`MutableSound`), and a button beside the volume can open the device's own list of speakers and headphones (`RoutedSound`).
- 📦 **7z files** open in Files too, with a password or without. What they hold comes out as 7-Zip packs it by default and at its strongest. Rare ways to pack, such as PPMd, don't open.
- 🪟 Windows that move, resize, snap to halves, quarters and thirds, share the line between them when you drag it, maximize and minimize, as rounded islands on glass, with several windows per app. A window minimized, or covered all over by another, tells its content to stop drawing.
- 🧭 A dock that floats clear of windows and docks to an edge when one covers it, a launcher, a window switcher, virtual desktops and a notification panel with inline replies, where each app's notifications stack behind its newest.
- 🗂️ **Task view** (Ctrl + Shift + D, or two fingers swiped up on the wallpaper): every window of this desktop as a card, minimized ones too, under a row of the desktops. Pick a card to bring its window back, drag it onto a desktop to move it there, or go to, add and close desktops. Two fingers swiped across the wallpaper go between desktops.
- 🔀 **The window switcher works as Alt + Tab does**: stepping through windows changes nothing until you let go, a minimized window comes back when chosen, arrows and Enter work, and Delete closes the chosen window. On a Mac, holding ⌥ alone keeps it open. It ends when the keys go up even over a window that takes every key, and shows just the chosen window's name.
- 🔢 **Desktop keys you can reach**: Ctrl + Shift + [ and ] go to the previous and next desktop, and Alt + 1 to 9 straight to one (⌃⌥ 1 to 9 on a Mac). **Name the desktop when switching** turns the desktop's name off.
- ⌨️ A window brought back from the dock, or from another desktop, has the keyboard where it was: you can type at once.
- ⌨️ On a touch screen, a window that comes back to the front keeps its cursor, and the on-screen keyboard waits until you tap in the text. After the launcher, the notification panel or task view, it comes back only if it was open before.
- 📱 A desktop that starts while another app's keyboard is still open gives its windows their normal size.
- ❌ A maximized window, or one snapped into the top-right corner, closes with a click in the corner itself.
- 🗂️ **Task view over a blurred wallpaper**: the windows make way for it, and each desktop's card shows its wallpaper and what its windows last showed.
- 🖼️ **Desktop icons**: **Add to desktop** in an app's menu puts it on the wallpaper. Double-click to open, drag to arrange, make them large, medium or small (Ctrl and the wheel too), and **Show desktop icons** hides them. **Refresh** (F5), first in the wallpaper's menu, pops them back with a ripple from the pointer.
- 🖥️ A host that moves the desktop between two screens can give the second one a wallpaper of its own, built-in or a picture.
- 📋 **Clipboard history** (Ctrl + Alt + Space), where the host keeps one: pick a text copied before to paste it where you were typing, remove one, or clear them all.
- 🧷 A host can keep an app out of the dock when it shows the app there itself, as a tray button.
- 🔘 Window content can put its title bar buttons at the start, before the window's own, or in the window menu.
- 📲 A host's app can open outside the desktop, such as full screen on a phone, in place of a window (`Application.onOpen`).
- 🔎 The launcher also finds an app by its other names, such as the command that starts it (`Application.keywordsOf`), and says where two apps with one name come from (`Application.source`).
- 🇻🇳 Vietnamese typed with Telex goes together in every search on Android, where the keyboard needs to suggest words for it. Nothing is corrected.
- 🖼️ Folders of photos show small pictures, made a few at a time as you scroll. Only those are kept in memory, never the photos.
- 🪟 A Windows program shows the icon it has in its file.
- 📂 A host can open Files with the tabs of the last time (`FileBrowserSession`).
- 🎬 A host can have pictures made of videos, songs, documents and apps (`FileSource.pictures`), for the tiles and the preview.
- 🖱️ The two buttons at a mouse's side go back and forward in Files.
- 🔎 Names are found without their accents, in the launcher, Settings and Files: `dep lao` finds "Dép Lào".
- 🔁 A host can start an app again in the window it had, such as after its device came back.
- 🖥️ A desktop that goes from one screen to another can put its open windows back where that screen had them (`DesktopController.arrange`).
- ⌨️ The desktop hears its shortcuts, and the switcher its arrows, before the window in front: they work over a terminal or another system's program too, which takes every key.
- 📐 A window never shows smaller than its content can be, where a program would hide its buttons (`WindowSurface.minimumSize`).
- 🏷️ A window's title doesn't name its program twice when the program calls itself something shorter: `song.mp3 - mpv`, not "mpv Media Player — song.mp3 - mpv".
- 📌 **Ongoing notifications** sit apart at the top of the notification panel, with a progress bar for a download. They can't be dismissed, Clear all leaves them, and the bell doesn't count them.
- 🖼️ **A host's own wallpapers**: `DesktopPreferences(wallpapers:)` takes the host's set in place of Fluffy's, and Settings, the desktop and Task view draw them. The built-in wallpapers are still glows of colour, drawn once: the shader that followed the pointer is gone, and nothing runs behind the windows.
- 🧭 **A host opens Settings on a page of its own**, such as from a notification, with `SettingsRoute`.
- ↔️ **Drag the dock's icons into the order you want** with the mouse, and drop an open app among the pinned ones to pin it there (`Dock.onReorder`). In the launcher, ← and → move through the results while you type; with Shift, ⌥ or ⌘ they edit the search.
- 🔘 **One status button in the dock**: the bell, the sound (`FluffyDesktop.sound`) and the battery, which shows its level only when low, so the button never changes size under the pointer. In the panel, Do Not Disturb and the battery are squares, beside the sound, in one row. It opens the panel, which has a ⚙ for Settings; without a panel, the dock keeps the ⚙. A host can put a row of its own at the top of the launcher (`launcherSection`).
- 🧩 **Widgets on the wallpaper**: **Widgets** in the wallpaper's menu adds media controls, a clock, this month's calendar and the battery. They take whole cells of the icons' grid, its cells stretched a little so it reaches both edges of the screen, on glass under the windows, starting at the top right. Drag one and it snaps to the cells outlined; drag any edge or corner and it grows or shrinks by cells, the other widgets and the icons making room as it goes, laying itself out for its size: the clock grows, the calendar goes from today to the month, the battery from a ring to a bar, and the media widget, over its blurred cover, from one row to cover, titles, buttons and a position bar you can drag. **Remove widget** in its menu takes it off. The icons keep clear of them. They're kept in `DesktopPreferences.desktopWidgets`.
- 🎵 **A media control** shows what plays, with its cover, previous, play or pause, next and where it is, at the top of the notification panel. A host passes a `MediaProvider` as `media`, and can place `MediaControl` elsewhere too. It is one of the wallpaper's widgets. Settings has the same switch (`DesktopSettings(allowMedia: true)`).
- 🏷️ **A title bar can say what its window has open**, such as the file in a program (`WindowSurface(titled:)`). A title with the app's name in it stands alone, in the switcher and task view too.
- 📎 **Files dragged out of Files**: a host's window can take them, with a `DragTarget<DraggedFiles>` that reads their paths (`DraggedFiles.paths`), and come to the front after (`WindowActions.activate`).
- 🗂️ `fluffy_files`: the file manager as a package of its own, for an app without the desktop too.
- 🧩 `fluffy_shell`: the dock, launcher, switcher and notification panel as widgets that take plain data, for hosts with windows of their own.
- ⚙️ Settings for the theme (light, dark or as the system), eight accent colours, wallpaper (built-in or a picture), glass, corners and spacing, the dock, and every shortcut, with profiles and conflict checks; hosts can add pages of their own.
- 🗂️ A file manager with tabs, several sources in one window, copy and move across them, conflicts, trash and undo, and a local disk source in `fluffy_local_files`.
- ⌨️ On a Mac, Option + Space opens the launcher, Option + Tab cycles windows and Control + Option + N opens notifications, and shortcuts show as the symbols on its keys (⌥Space).
- 👆 Phone layouts, touch targets, keyboard paths, and a screen reader can open, switch and reach every menu from the dock and the launcher.
- 👉 **Touch mode** in Settings gives a touch-screen computer finger-sized title bars, window controls and dock. It's off until you turn it on, and a small window on a computer keeps the mouse's sizes.
- 🌐 English and Vietnamese everywhere, and 16 more languages a host can show the whole desktop in.
