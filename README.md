<p align="center">
  <img src="assets/readme/hero-dec.jpg" alt="A checklist note open over the desktop" width="100%">
</p>

<h1><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/name-dark.png"><img src="assets/readme/name-light.png" alt="Gooseberry" width="388"></picture></h1>

Notes, stickies and a planner for a touchscreen Linux desktop. Write a thought
down in one tap, keep it beside the work it belongs to, or put it on the
planner when it has a time. Nothing asks for a title, a folder or a save first.

<p>
  <a href="#install"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-install-dark.png"><img src="assets/readme/pill-install-light.png" alt="Install" width="88"></picture></a>
  <a href="#controls"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-controls-dark.png"><img src="assets/readme/pill-controls-light.png" alt="Controls" width="106"></picture></a>
  <a href="docs/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-docs-dark.png"><img src="assets/readme/pill-docs-light.png" alt="Docs" width="80"></picture></a>
  <a href="https://shuffleplasma.com"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-shuffle-dark.png"><img src="assets/readme/pill-shuffle-light.png" alt="Shuffle for Plasma" width="189"></picture></a>
</p>

For KDE Plasma 6.4 or newer with Qt 6.9, tested on Plasma 6.8.3. Free and open source.

## What you get

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/features/capture-live.jpg" alt="A new note with the cursor already in it"><br><b>Capture</b><br>New note opens a page with the cursor already in it. It is saved as you type, from the first letter.</td>
    <td width="50%" valign="top"><img src="assets/readme/features/find-live.jpg" alt="Notes listed in Search"><br><b>Find</b><br>A note turns up when you search the board, or Search where Tettegouche is installed.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><b>Folders</b><br>Each note is kept in a folder, Inbox unless you choose. Start a folder before any work exists, or give one to a workspace.</td>
    <td width="50%" valign="top"><b>Stuck to the work</b><br>A note can be stuck to a window. Its notes come up over it to type on, move, resize or copy from, and fold into a small dot when you go back to the window.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/features/planner-1225.jpg" alt="The board with today's planner beside the ideas that need no date"><br><b>Planner</b><br>A note with a time goes on the planner and reminds you. Everything else is an idea, and waits without a date.</td>
    <td width="50%" valign="top"><b>Never lost</b><br>Nothing asks for a title or a folder first. A removed note goes to the desktop's trash, and Undo brings it back.</td>
  </tr>
</table>

Capture, the board, the planner, folders, notes stuck to windows and notes in
Search are all built. The idea behind it is in [docs/CONCEPT.md](docs/CONCEPT.md).

<details>
<summary>What it never does</summary>

- Ask for a title or a folder before a note is kept.
- Lose a note. A note you remove goes to the desktop's trash first.
- Take up room you did not ask it to.

</details>

## Controls

<table>
  <tr><th>Task</th><th>Touch</th><th>Keyboard</th></tr>
  <tr><td><b>Capture a note</b></td><td>Hold Gooseberry, then tap New note</td><td>None yet</td></tr>
  <tr><td><b>Put the note away</b></td><td>Tap its close button</td><td><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/key-esc-dark.png"><img src="assets/readme/key-esc-light.png" alt="Esc" width="33" height="22"></picture></td></tr>
  <tr><td><b>Open the board</b></td><td>Tap Gooseberry, or hold it and tap All notes</td><td>None yet</td></tr>
  <tr><td><b>Set a reminder</b></td><td>Tap Remind</td><td>None yet</td></tr>
  <tr><td><b>Bring up a window's notes</b></td><td>Tap the window's notes dot</td><td>None yet</td></tr>
  <tr><td><b>Copy words from a note</b></td><td>Hold a word</td><td><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/key-ctrl-c-dark.png"><img src="assets/readme/key-ctrl-c-light.png" alt="Ctrl+C" width="47" height="22"></picture></td></tr>
</table>

Every tap and key, and what happens, is in [docs/INPUT.md](docs/INPUT.md).

## Install

**Quick start** for Arch Linux or CachyOS with Plasma 6.4 or newer, in Konsole:

```bash
sudo pacman -Syu
git clone https://github.com/Good-Input-Co/gooseberry.git
cd gooseberry && ./install.sh
```

Gooseberry starts by itself from your next sign-in. Every step, explained, is below.

<details>
<summary>Step by step</summary>

These steps are for Arch Linux or CachyOS running KDE Plasma 6.4 or newer.
Gooseberry is built on your computer from this page's code, so you type a few
commands into **Konsole**, Plasma's terminal. Open it from the application
launcher.

### 1. What you need

Check your Plasma version. It must say 6.4 or higher:

```bash
plasmashell --version
```

Bring the computer up to date. If you just did this for another part of the
suite, skip it:

```bash
sudo pacman -Syu
```

Restart the computer only if that update installed a new `kwin`,
`plasma-workspace` or kernel (`linux`, or `linux-cachyos` on CachyOS): Gooseberry is built against what is
installed, so that has to be what is running.

Then install what the build needs. Type your password when asked, and answer
`Y`:

```bash
sudo pacman -S --needed base-devel git cmake extra-cmake-modules python dbus qt6-base qt6-declarative kcoreaddons kdbusaddons ki18n kservice sonnet hunspell hunspell-en_us kwindowsystem kirigami layer-shell-qt plasma-workspace
```

If pacman says a package **is up to date -- skipping**, or **there is nothing
to do**, that is normal: it is already installed.

### 2. Download

This puts the code in a folder called `gooseberry` in your home folder. Use
`git`, not GitHub's Download ZIP: the installer's checks read the download's
history.

```bash
cd ~
git clone https://github.com/Good-Input-Co/gooseberry.git
cd gooseberry
```

### 3. Install

```bash
./install.sh
```

The installer checks the code, builds it and runs every test. Then it asks for your password in Konsole (nothing shows as you
type) to install Gooseberry for every account on the computer. It ends with
**Gooseberry installed**.

### 4. Finish

There is nothing to turn on. Gooseberry is in the application launcher now,
and from your next sign-in it starts by itself, out of sight.

### 5. Check it worked

1. Open the application launcher, type **Gooseberry** and open it. The board
   of notes opens.
2. Tap **New note** and type a line. It is kept as you type; there is no save.
3. Open **Documents** in Dolphin: a `Gooseberry` folder holds the note as a
   Markdown file.

### 6. Update

To get a newer Gooseberry:

```bash
cd ~/gooseberry
git pull
./install.sh
```

### 7. Uninstall

```bash
cd ~/gooseberry
./uninstall.sh
```

It asks for your password and ends with **Gooseberry removed**. A Gooseberry
already running keeps running until you sign out. Your notes stay in
Documents › Gooseberry; delete that folder yourself if you want them gone. To
delete the download too, run `rm -rf ~/gooseberry`.

<details>
<summary>With cards and Search</summary>

Gooseberry works on any KDE Plasma desktop. Where the Kadunce card workspace is
running, the quick note opened in Spread takes its centre, and each card shows
its window's notes where they stand. Where Tettegouche's Search is
installed, notes are found there too, and Search can host the quick note
itself. Where the desktop shows Gooseberry's dot, a window with notes shows
one; in Shuffle the dot sits on the quick note island in the Actions Panel
while that window is in use, and the title bar draws none. What each adds, and what it needs, is in
[docs/DESKTOP.md](docs/DESKTOP.md). Inside Shuffle, Gooseberry is called Notes;
its notes folder keeps the name `Gooseberry`.

</details>

</details>

## For developers

<details>
<summary>Working in this repository</summary>

Read [AGENTS.md](AGENTS.md) before working here. The documentation index is
[docs/README.md](docs/README.md). Run `tests/verify.sh` before proposing a change:
it checks public text and that every on-screen word can be translated, builds,
and runs the tests.

| Folder | What is in it |
| --- | --- |
| `src/` | The program: `core` keeps notes, `desktop` talks to the desktop, `app` starts it |
| `qml/` | The quick-note card, the board, the planner and stuck notes |
| `data/` | The launcher entry, autostart entry, bus service and icon |
| `tests/` | The automated checks |
| `tools/` | Keeps every on-screen word translatable |

</details>

## Part of Shuffle

Gooseberry works on its own. Shuffle calls it Notes.
[Shuffle for Plasma](https://shuffleplasma.com) is a touch-first desktop with
the parts already set up to work together.

<p align="center">
<a href="https://github.com/Good-Input-Co/kadunce"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-kadunce-dark.png"><img src="assets/readme/dock-kadunce-light.png" alt="Kadunce" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/tettegouche"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-tettegouche-dark.png"><img src="assets/readme/dock-tettegouche-light.png" alt="Tettegouche" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/temperance"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-temperance-dark.png"><img src="assets/readme/dock-temperance-light.png" alt="Temperance" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/gooseberry"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-gooseberry-dark.png"><img src="assets/readme/dock-gooseberry-light.png" alt="Gooseberry" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/split-rock"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-split-rock-dark.png"><img src="assets/readme/dock-split-rock-light.png" alt="Split Rock" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/shuffle-keyboard"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-shuffle-keyboard-dark.png"><img src="assets/readme/dock-shuffle-keyboard-light.png" alt="Shuffle Keyboard" width="112"></picture></a> <a href="https://github.com/Good-Input-Co/output-browser"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/dock-output-dark.png"><img src="assets/readme/dock-output-light.png" alt="Output Browser" width="112"></picture></a>
</p>

## Help and bugs

Report a bug in this repository's [Issues](../../issues).

## License

Gooseberry is licensed under GPL-2.0-or-later. See [LICENSE](LICENSE).

The project names and marks are not covered by that licence. See
[docs/TRADEMARKS.md](docs/TRADEMARKS.md).

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/good-input-white.png"><img src="assets/readme/good-input-ink.png" alt="Good Input" width="140"></picture><br><i>Good software starts with good input.</i></p>
