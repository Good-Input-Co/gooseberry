# Documentation index

Paths are from the repository root.

**Using it**

| Path | What it is for |
| --- | --- |
| `README.md` | What Gooseberry is, and how to install it |
| `docs/INPUT.md` | Every tap and key, and what each one does |
| `docs/LIMITATIONS.md` | What Gooseberry doesn't do yet, and what it won't do |

**Understanding it**

| Path | What it is for |
| --- | --- |
| `docs/CONCEPT.md` | Who Gooseberry is for, what it does, its rules, and what it relies on |
| `docs/DECISIONS.md` | Why it works the way it does, and what we tried or turned down |

**Building on it**

| Path | What it is for |
| --- | --- |
| `docs/FORMAT.md` | The notes folder and each note's file, for programs that read them |
| `docs/DESKTOP.md` | The D-Bus calls, and how Gooseberry works with Kadunce, Tettegouche, Shuffle and Split Rock |

**Working on it**

| Path | What it is for |
| --- | --- |
| `AGENTS.md` | The rules for contributors |
| `CLAUDE.md` | How Claude Code reports to the product owner |
| `docs/TESTING.md` | What the tests cover, and what to check by hand after installing |
| `topbar/README.md` | The window bar shared with other Good Input apps. Its files are sealed by checksum, so don't edit them here |
| `install.sh` | Builds, tests and installs Gooseberry for every account on the computer |
| `uninstall.sh` | Removes what `install.sh` installed. Notes and the color list stay |
| `tests/verify.sh` | Runs every check: the four scripts below, the build and the tests |
| `tests/verify-public.py` | Checks that public text is fit to publish and the controls table matches its sections. The other Good Input repositories use the same script |
| `tests/verify-plain-text.py` | Checks that on-screen text can't be read as formatting, and that headings have a name for screen readers |
| `tests/verify-mouse.py` | Checks that no mouse wheel or drag is handled for a mouse alone, because Wayland often reports one as a touchpad |
| `tools/messages.py` | Checks that every on-screen word can be translated |

**Legal**

| Path | What it is for |
| --- | --- |
| `LICENSE` | GPL-2.0-or-later |
| `docs/TRADEMARKS.md` | What the license doesn't cover: the names and marks |
