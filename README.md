<p align="center">
  <img src="assets/readme/hero-1226.jpg" alt="A yellow note reading &quot;ask about the late checkout&quot; open beside a cabin booking page" width="100%">
</p>

<h1><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/name-dark.png"><img src="assets/readme/name-light.png" alt="Gooseberry" width="388"></picture></h1>

Notes, checklists and a day planner for KDE Plasma. Tap once and start typing:
there's no title, folder or save to deal with first. Your notes are plain
Markdown files in your Documents folder, with no account and no cloud. Made for
touch, and it works with a mouse and keyboard too.

<p>
  <a href="#install"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-install-dark.png"><img src="assets/readme/pill-install-light.png" alt="Install" width="88"></picture></a>
  <a href="#controls"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-controls-dark.png"><img src="assets/readme/pill-controls-light.png" alt="Controls" width="106"></picture></a>
  <a href="docs/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-docs-dark.png"><img src="assets/readme/pill-docs-light.png" alt="Docs" width="80"></picture></a>
  <a href="https://shuffleplasma.com"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/pill-shuffle-dark.png"><img src="assets/readme/pill-shuffle-light.png" alt="Shuffle for Plasma" width="189"></picture></a>
</p>

Free and open source, for KDE Plasma 6.4 or newer and Qt 6.9 or newer. Tested on
every Plasma release since 6.7. Works on its own; part of Shuffle for Plasma.

## What you get

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/features/capture-1226.jpg" alt="A new note being typed over a web page, with the keyboard up"><br><b>Capture</b><br>New note opens a page with the cursor already in it. It's saved as you type, from the first letter.</td>
    <td width="50%" valign="top"><img src="assets/readme/features/planner-1225.jpg" alt="The board with today's planner beside the ideas that need no date"><br><b>Planner</b><br>Give a note a time and it goes on the planner and reminds you. Notes without a time wait beside it as ideas.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/features/folders-1226.jpg" alt="Notes in Search, with the folders Inbox, Cabin trip and Make in a row above them"><br><b>Folders</b><br>Each note is kept in a folder, Inbox unless you choose. The same folders are on Gooseberry's board and in Tettegouche's Search, shown here.</td>
    <td width="50%" valign="top"><img src="assets/readme/features/find-1226.jpg" alt="Search for &quot;gooseberry&quot; listing files, photos and, last, a note from the Cabin trip folder"><br><b>Find</b><br>Type a word on the board to find a note. With Tettegouche, a separate search app, your notes turn up in Search too, as here.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/features/beside-1226.jpg" alt="The booking page scrolled down to the sauna times while the note stays open beside it"><br><b>Beside the work</b><br>Keep a note open next to the page you are using. This one is open as a window, side by side with the browser.</td>
    <td width="50%" valign="top"><b>Stuck to a window</b><br>Stick a note to a window and it comes back with the document in it. A dot shows that a window has notes. With <a href="https://github.com/Good-Input-Co/kadunce">Kadunce</a>, which Shuffle includes, they're also on the window's card. The note's own file keeps the name of that window or document.<br><br><b>Plain files</b><br>Each note is a Markdown file that any editor can open. A note you remove goes to the desktop's trash, and Undo brings it back.</td>
  </tr>
</table>

<details>
<summary>What it doesn't do</summary>

- Sync between computers. You can point a folder sync tool at the notes folder.
- Run on a phone.
- Take handwriting from a pen.
- Share notes with other people.
- Format long documents.

The full list is in [docs/LIMITATIONS.md](docs/LIMITATIONS.md).

</details>

## Controls

"Gooseberry" in this table is its icon in your launcher, panel or dock. With a
mouse, right-click where it says hold.

<table>
  <tr><th>Task</th><th>Touch</th><th>Keyboard</th></tr>
  <tr><td><b>Capture a note</b></td><td>Hold Gooseberry, then tap New note</td><td>None yet</td></tr>
  <tr><td><b>Put the note away</b></td><td>Tap its close button</td><td><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/key-esc-dark.png"><img src="assets/readme/key-esc-light.png" alt="Esc" width="33" height="22"></picture></td></tr>
  <tr><td><b>Open the board</b></td><td>Tap Gooseberry, or hold it and tap All notes</td><td>None yet</td></tr>
  <tr><td><b>Set a reminder</b></td><td>Tap Remind</td><td>Tab to it, then Enter</td></tr>
  <tr><td><b>Bring up a window's notes</b></td><td>Tap the window's notes dot</td><td>None yet</td></tr>
  <tr><td><b>Copy words from a note</b></td><td>Hold a word</td><td><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/key-ctrl-c-dark.png"><img src="assets/readme/key-ctrl-c-light.png" alt="Ctrl+C" width="47" height="22"></picture></td></tr>
</table>

The notes dot is in the panel that comes with Shuffle or Tettegouche. On a plain
Plasma desktop, it's on the window itself. With Kadunce, you can also open Spread,
its view of all your windows, and tap the notes on a card.

Every tap and key, and what happens, is in [docs/INPUT.md](docs/INPUT.md).

## Install

**Quick start** for Arch Linux or CachyOS with Plasma 6.4 or newer. Paste this
into Konsole, Plasma's terminal:

```bash
sudo pacman -Syu --needed base-devel git cmake extra-cmake-modules python dbus qt6-base qt6-declarative kcoreaddons kdbusaddons ki18n kservice sonnet hunspell hunspell-en_us kwindowsystem kirigami layer-shell-qt plasma-workspace
git clone https://github.com/Good-Input-Co/gooseberry.git
cd gooseberry && ./install.sh
```

It asks for your password, builds the app, runs its tests and installs it. If the
first line updated Plasma or the kernel, restart the computer. Then open
**Gooseberry** from your application launcher. It also starts out of sight each
time you sign in.

<details>
<summary>Step by step</summary>

Gooseberry is built on your computer from the code on this page, so you type a
few commands into **Konsole**, Plasma's terminal. Open it from the application
launcher.

### 1. What you need

Check your Plasma version. It must say 6.4 or higher:

```bash
plasmashell --version
```

Bring the computer up to date. If you just did this for another Good Input app,
skip it:

```bash
sudo pacman -Syu
```

Restart if that updated `kwin`, `plasma-workspace` or the kernel (`linux`, or
`linux-cachyos` on CachyOS). Gooseberry is built for the versions you have
installed, so those need to be the ones that are running.

Then install what the build needs. Type your password when asked, and answer
`Y`:

```bash
sudo pacman -S --needed base-devel git cmake extra-cmake-modules python dbus qt6-base qt6-declarative kcoreaddons kdbusaddons ki18n kservice sonnet hunspell hunspell-en_us kwindowsystem kirigami layer-shell-qt plasma-workspace
```

If pacman says a package **is up to date -- skipping**, or **there is nothing
to do**, that is normal: it is already installed.

### 2. Download

This puts the code in a folder called `gooseberry` in your home folder. Use
`git`, not GitHub's Download ZIP, because the installer's checks read the Git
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

The installer checks the code, builds it and runs every test. Then it asks for
your password, to install Gooseberry for every account on the computer. Nothing
shows as you type the password. It ends with **Gooseberry installed**.

### 4. Finish

There is nothing to turn on. Gooseberry is in the application launcher now. From
your next sign-in it starts out of sight, ready for a note.

### 5. Check it worked

1. Open the application launcher, type **Gooseberry** and open it. The board
   of notes opens.
2. Tap **New note** and type a line. It's saved as you type.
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

It asks for your password and ends with **Gooseberry removed**. If Gooseberry is
open, it keeps running until you sign out.

Your notes stay in Documents › Gooseberry, and your color list stays in
`~/.config/gooseberry`. Delete those folders yourself if you want them gone. To
delete the download too, run `rm -rf ~/gooseberry`.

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

Gooseberry works on any Plasma desktop. More happens when these are installed:

- **[Kadunce](https://github.com/Good-Input-Co/kadunce)**, windows as cards: each
  card shows the notes stuck to its window.
- **[Tettegouche](https://github.com/Good-Input-Co/tettegouche)**, search from the
  panel: your notes turn up in Search, and a dot in the panel shows when the window
  you're using has notes.
- **[Shuffle for Plasma](https://shuffleplasma.com)**, a desktop for any PC,
  especially tablets, with all the parts set up to work together. It calls
  Gooseberry **Notes**.

What each one adds is in [docs/DESKTOP.md](docs/DESKTOP.md).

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

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/readme/good-input-white.png"><img src="assets/readme/good-input-ink.png" alt="Good Input" width="140"></picture><br><i>Good software starts with good input.</i></p>
