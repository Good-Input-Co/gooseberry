<p align="center">
  <img src="assets/readme/banner.webp" alt="Gooseberry. A green shopping list, and a yellow note for a cabin weekend." width="100%">
</p>

Gooseberry is a notes app for KDE Plasma, with checklists, reminders and a day
planner. Open it and type: there's no title, folder or save to deal with first.
Your notes are plain Markdown files in your Documents folder, with no account and no
cloud.

<p>
  <a href="#install"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-install-dark.png"><img src="assets/readme/pill-install-light.png" alt="Install" width="88"></picture></a>
  <a href="docs/INPUT.md"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-controls-dark.png"><img src="assets/readme/pill-controls-light.png" alt="Controls" width="106"></picture></a>
  <a href="docs/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-docs-dark.png"><img src="assets/readme/pill-docs-light.png" alt="Docs" width="80"></picture></a>
  <a href="https://shuffleplasma.com"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-shuffle-dark.png"><img src="assets/readme/pill-shuffle-light.png" alt="Shuffle for Plasma" width="189"></picture></a>
</p>

Free and open source, for KDE Plasma 6.4 or newer and Qt 6.9 or newer. You don't need
a touchscreen.

## Write a note

A new note opens over whatever you're doing, with the cursor in it. It's saved as you
type, from the first letter.

<img src="assets/readme/features/note.webp" alt="A green note over the desktop, with a checklist for Saturday's soup." width="100%">

| To | Touch or mouse | Keys |
| --- | --- | --- |
| Start a note | Hold Gooseberry's icon, or right-click it, then choose **New note** | |
| Put it away | Tap or click its close button | `Esc` |
| Change its color | Tap or click the dot at the top left | |
| Make it a checklist | Tap or click the checklist icon | |
| Open it in its own window | Tap or click **Open as Card**, at the top right | |

"Gooseberry's icon" is the one in your launcher, panel or dock.

## The board

The board has all your notes. **Today** is the planner: the notes with a time, then
the days ahead. Beside it are the ideas you wrote that day, with no date needed. Folders
keep the ones that go together.

<img src="assets/readme/features/board.webp" alt="The board on Today: a planner with lunch at 12:00 and two more days, beside a list of ideas with no date." width="100%">

| To | Touch or mouse | Keys |
| --- | --- | --- |
| Open the board | Tap or click Gooseberry's icon | |
| Find a note | Tap or click the field at the top | Type a word |
| Put a note in a folder | Hold it, then drop it on the folder | |
| Plan a note for a day | Hold it, then drop it on the day at the top | |
| Mark a planned note done | Tap or click the circle at the end of its row | |

## Reminders

Write "tomorrow" or "tonight", and Gooseberry offers to remind you then. You can also
tap the bell on the note and pick a time. The reminder comes as an ordinary notification, and
the note goes on that day in the planner.

<img src="assets/readme/features/remind.webp" alt="A yellow note that ends with the word tomorrow, and a button under it that offers to remind you tomorrow at 9:00." width="100%">

A note stuck to a window can also remind you the next time you open that document.

## Stick a note to a window

Stick a note to a window, and it comes back when you open the same document or page
again. A dot shows you that the window has notes.

<img src="assets/readme/features/stuck.webp" alt="A small yellow note at the top right of a web page about a cabin." width="100%">

| To | Touch or mouse |
| --- | --- |
| Stick a note to a window | Tap or click the small note beside the folder's name, under the note, then choose the window |
| Bring up a window's notes | Tap or click the window's notes dot |
| Move or resize a note there | Drag it, or drag its bottom corner |

[docs/INPUT.md](docs/INPUT.md) has every gesture and key.

## Your notes are files

Each note is a Markdown file in `Documents/Gooseberry`, and any editor can open it. A
note you remove goes to the desktop's Trash, and **Undo** brings it back.

Gooseberry doesn't sync between computers, but you can point a folder sync tool at
that folder. It has no phone app, handwriting or shared notes.

## Before you install

- **You need Qt 6.9 or newer.** Current Arch Linux and CachyOS have it.
- **It starts out of sight each time you sign in,** so a new note opens at once.
- **We test on Arch Linux and CachyOS.**

[Known limits](docs/LIMITATIONS.md) has the rest.

## Install

These steps are for Arch Linux and CachyOS. Gooseberry is built on your computer from
the code on this page. Type the commands into Konsole, Plasma's terminal.

1. Check your Plasma version. It must say 6.4 or higher.

   ```bash
   plasmashell --version
   ```

2. Update your computer, install what the build needs, and download Gooseberry. Type
   your password when asked, and answer `Y`.

   ```bash
   sudo pacman -Syu --needed base-devel git cmake extra-cmake-modules python dbus qt6-base qt6-declarative kcoreaddons kdbusaddons ki18n kservice sonnet hunspell hunspell-en_us kwindowsystem kirigami layer-shell-qt plasma-workspace
   cd ~ && git clone https://github.com/Good-Input-Co/gooseberry.git
   ```

   If that updated Plasma or the kernel, restart the computer now.

3. Install it. It asks for your password after the tests, and ends with **Gooseberry
   installed**.

   ```bash
   cd ~/gooseberry && ./install.sh
   ```

4. Open **Gooseberry** from your application launcher, then tap **New note** and type
   a line.

<details>
<summary>Update or remove it</summary>

To get a newer Gooseberry:

```bash
cd ~/gooseberry && git pull && ./install.sh
```

To remove it, run this. Your notes stay in `Documents/Gooseberry`, and your colors in
`~/.config/gooseberry`.

```bash
cd ~/gooseberry && ./uninstall.sh
```

</details>

## For developers

<details>
<summary>Working in this repository</summary>

Start with [AGENTS.md](AGENTS.md), the rules for working here, and
[docs/CONCEPT.md](docs/CONCEPT.md), the idea behind the app.
[docs/README.md](docs/README.md) lists every other page. Run `tests/verify.sh`
before you propose a change. It checks the text, builds the app and runs the
tests.

| Folder | What is in it |
| --- | --- |
| `src/` | The program: `core` keeps notes, `desktop` talks to the desktop, `app` starts it |
| `qml/` | The quick-note card, the board, the planner and stuck notes |
| `data/` | The launcher entry, autostart entry, bus service and icon |
| `tests/` | The automated checks |
| `topbar/` | The bar along the top of the board's window, shared with other Good Input apps |
| `po/` | The translations |
| `tools/` | The check that every on-screen word can be translated |

</details>

## Part of Shuffle

Gooseberry works on its own, and does more with two of the parts below:

- **[Tettegouche](https://github.com/Good-Input-Co/tettegouche),** search from the
  panel: your notes turn up in it.
- **[Kadunce](https://github.com/Good-Input-Co/kadunce),** windows as cards: each card
  shows the notes stuck to its window.

In [Shuffle for Plasma](https://shuffleplasma.com), a desktop for any PC, especially
tablets, Gooseberry is called Notes and is already set up with these:

<p align="center">
<a href="https://github.com/Good-Input-Co/kadunce"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-kadunce-dark.png"><img src="assets/readme/dock-kadunce-light.png" alt="Kadunce" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/tettegouche"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-tettegouche-dark.png"><img src="assets/readme/dock-tettegouche-light.png" alt="Tettegouche" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/temperance"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-temperance-dark.png"><img src="assets/readme/dock-temperance-light.png" alt="Temperance" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/gooseberry"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-gooseberry-dark.png"><img src="assets/readme/dock-gooseberry-light.png" alt="Gooseberry" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/split-rock"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-split-rock-dark.png"><img src="assets/readme/dock-split-rock-light.png" alt="Split Rock" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/shuffle-keyboard"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-shuffle-keyboard-dark.png"><img src="assets/readme/dock-shuffle-keyboard-light.png" alt="Shuffle Keyboard" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/output-browser"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-output-dark.png"><img src="assets/readme/dock-output-light.png" alt="Output Browser" width="112"></picture></a>
</p>

## Help and bugs

Report a bug in this repository's [Issues](../../issues). Say what you did, what
happened, and your Plasma version (`plasmashell --version`).

## License

Gooseberry is licensed under GPL-2.0-or-later. See [LICENSE](LICENSE).

The project names and marks are not covered by that license. See
[docs/TRADEMARKS.md](docs/TRADEMARKS.md).

## Photo credits

The website in the picture is made up. The cabin photo is by
[Lisa Hupp, U.S. Fish and Wildlife Service](https://commons.wikimedia.org/wiki/File:Dolly_Varden_Public_Use_Cabin_in_the_snow_(51080238666).jpg),
and is in the public domain.

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/good-input-white.png"><img src="assets/readme/good-input-ink.png" alt="Good Input" width="140"></picture><br><i>Good software starts with good input.</i></p>
