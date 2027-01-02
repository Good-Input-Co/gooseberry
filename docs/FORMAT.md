# Note format

How Gooseberry stores notes on disk: where the folder is, what is in it, and
what each note's file looks like. Read this if your program reads or syncs the
folder.

- **Folder format:** 2
- **Note format:** 2

Both are versioned, and a change that breaks readers raises the number.
Gooseberry still reads version 1 of each and updates it (§ Updating a version 1
folder).

## Where the folder is

Notes are in a folder named `Gooseberry` in the person's Documents folder. On
most systems that is `~/Documents/Gooseberry`. If the desktop sets another
Documents folder, Gooseberry uses that one.

Gooseberry makes the folder when it first saves a note, and makes it again if
it's gone. A new folder with no format marker and no note in it starts with one
welcome note ([DECISIONS.md](DECISIONS.md)).

To try things without touching your notes, set the environment variable
`GOOSEBERRY_FOLDER` to another folder.

**Why there:**

- It's a visible folder, so the desktop's file index finds notes by name and by
  what they say. The index skips hidden folders.
- A person, a file manager or a sync tool can find it without being told.
- It's separate from the notebook about the computer that Split Rock keeps.

**We decided against** a hidden folder under `~/.local/share`, which the file
index and search would skip. We also decided against asking where to keep notes,
which puts a question before the first note.

## What is in the folder

| Name | What it is |
| --- | --- |
| `.gooseberry` | The folder format, as the line `format: 2` |
| `.workspaces` | The folder for each workspace's new notes, if any workspace has one |
| `<id>.md` | One note in Inbox: the header, then the note's text |
| `<id>.svg` | A drawing beside its note. Gooseberry writes none. If one is there, it moves and goes to the trash with its note |
| `<folder>/` | One folder, by name, with its notes and drawings as above |

- **The id** is when the note was started, in local time, then four letters to
  tell apart notes from the same second: `2026-10-04-144112-k3fm`. The letters
  come from `abcdefghjkmnpqrstuvwxyz23456789`. Gooseberry never renames a note's
  file. The title is the note's first words.
- **Gooseberry leaves everything else alone:** other files, hidden folders such
  as a sync tool's, and anything more than one folder down.
- **A Markdown file with no header,** put there by another program, is a note in
  that folder, stuck to nothing. Gooseberry adds a header the first time it
  changes the note.

## Folders

Each note is in one folder. **Inbox** is the notes folder itself. Every other
folder is a visible folder inside it, one level deep, with the name the person
gave it. A folder made, renamed or removed in a file manager shows on the board
within moments.

- **The folder is where the file is.** No header key records it. To move a note,
  Gooseberry moves its file in one step, with its drawing, and updates
  `changed`.
- **A folder stays until it's removed,** even when it's empty. Removing it moves
  its notes and drawings to Inbox. Anything else in it, such as a sync tool's
  files, goes to the desktop's trash with the folder.
- **If the same note is in two folders,** such as a copy made by hand,
  Gooseberry reads one: Inbox first, then the folders in alphabetical order.

A folder's name:

- has no slash and doesn't start with a dot
- isn't "Inbox", in any mix of capitals
- is at most 200 bytes in UTF-8
- has spaces at its ends removed, and runs of spaces inside reduced to one

**`.workspaces`** has one line for each workspace (a Plasma virtual desktop)
with a folder: the workspace's name, then the folder's, both in double quotes,
such as `"Desk": "Garden"`. A workspace with no line, or whose folder is gone,
puts new notes in Inbox. Renaming a folder updates its lines, and removing it
removes them.

## A note

```markdown
---
gooseberry: 2
created: 2026-10-04T14:41:12-05:00
changed: 2026-10-04T14:43:05-05:00
colour: butter
stuck: true
window: "SpreadGesture.qml"
app: "org.kde.kate"
workspace: "Desk"
place: 0.712 0.084
tucked: false
remind: 2026-10-05T09:00:00-05:00
---
Flick threshold feels short. Measure the real velocity before touching
1400.
```

The header is at the very top, between two lines of `---`, as other Markdown
programs write front matter.

- It's Gooseberry's header only if it has the `gooseberry` key. Another
  program's front matter, or a note that opens with a rule, is part of the
  note's text. Gooseberry adds its header above that the first time the note
  changes.
- Each line is one `key: value`. Any other line, such as a comment or an
  indented line, is kept as written, like a key this version doesn't know.
- Text values are in double quotes, with `\"` for a quote and `\\` for a
  backslash.
- Times are ISO 8601 with their offset from UTC, to the second.

| Key | Required | Value |
| --- | --- | --- |
| `gooseberry` | yes | The note format: `2` |
| `created` | yes | When the note was started |
| `changed` | yes | When the person last changed the note (below) |
| `colour` | yes | `butter`, `rhyolite`, `lake`, `lichen` or `stone`, or any color as `#RRGGBB` |
| `stuck` | no | `true` when the note is stuck to its `window`. Left out otherwise |
| `window` | no | The document or window the note is stuck to, or was last stuck to |
| `app` | no | That window's application, by its desktop file name |
| `workspace` | no | The workspace the note was written on |
| `place` | no | Where the note sits on its window: its top-left corner as two fractions, of the window's width and height, from 0 to 1, to three places. Left out if it was never placed |
| `size` | no | The note's size over its window: width and height in the desktop's pixels, whole numbers from 80 to 4000. Left out if it was never resized |
| `tucked` | yes | `true` when tucked away, otherwise `false` |
| `pinned` | no | `true` for the one note a panel keeps in sight. Left out otherwise |
| `remind` | no | The reminder: a time, or `opens` for the next time a window opens on the note's `window` in its `app`. A time also puts the note on the planner that day |
| `reminded` | no | When the reminder was shown |
| `done` | no | When the note was marked done on the planner |

**The text** follows the closing `---` exactly as it was written: UTF-8, with
line feeds. The first words are the title. There is no title key.

### What updates `changed`

| Updates it | Doesn't |
| --- | --- |
| Text, color, folder, window, tucked away, setting or clearing a reminder, marking done | Pinning, place, size, a reminder being shown, a note following its window to a new title |

### Color

The color is for the person's own sorting. Gooseberry shows a value it can't
read as butter and keeps it as written.

### Notes on a window

- **Stuck** is separate from the folder. Moving the note to another folder
  leaves it stuck, and unsticking it leaves it in its folder.
- **The name is in the file.** A note stuck to a window keeps that window's or
  document's name in `window`, in the note's own file. Anyone who can read the
  file can read the name.
- `window` and `app` stay after it's unstuck, so "next time this opens" still
  has a window to wait for.
- A note stuck to a window with no name isn't stuck.
- While a note is up over its window, `window` follows the window's title, such
  as a browser's next page.
- **`place`** keeps the note's position in proportion when the window is
  resized. Sticking the note to another window removes it.
- **`size`** stays when the note is stuck to another window. The note is never
  drawn larger than its window.
- A `place` or `size` this version can't read is kept as written, and the note
  is drawn as if it had none.

### Reminders

A reminder is due when `remind` has come and the note has no `reminded` and no
`done`. Gooseberry writes `reminded` into the note before it shows the reminder.
A restart, or another program reading the folder, then never shows it again.

Setting a new reminder removes `reminded` and `done`. A `remind` this version
can't read is kept as written and does nothing.

### Checklists

A checklist is Markdown task lines in the text: `- [ ] oats` for an item,
`- [x] oats` for a ticked one. Any other line is plain text. The first line,
above the items, is the list's heading.

## How notes are kept

**When it saves:**

| What happens | When it's written |
| --- | --- |
| The first text in a note | At once |
| Typing after that | When typing pauses for half a second, and at least every three seconds |
| Any other change, finishing the note, signing out or quitting | At once |

A crash loses at most the typing since the last save, never the note. A quick
note closed with nothing in it leaves no file.

- **Whole files only.** Gooseberry writes a new file beside the note, then puts
  it in the note's place in one step. A crash never leaves a half-written note.
- **When a save fails,** as on a full disk, Gooseberry holds the note's words in
  memory, closed or open, and tries again every five seconds, at the next change
  and when the note closes. A held note isn't removed until its words are saved,
  because the trash would have no file with them.
- **Removed notes go to the trash,** with their drawings, as the freedesktop.org
  trash specification describes: the file goes in `Trash/files` in the person's
  data folder, with a `.trashinfo` record of where it came from. The desktop's
  trash can put it back. A note that is emptied and closed goes there too.
  Nothing is deleted outright.
- **Changes from other programs** are read within moments. A file caught while
  it's being written is read again once it stops changing. If a change would
  empty a note, or cuts its header short, Gooseberry waits a second to see that
  it lasts, and keeps the note's words until then. A note emptied that way isn't
  sent to the trash when its card closes.
- **Two versions.** Another program may change a note's words while Gooseberry
  is saving typing in the same note. Gooseberry then saves its own version and
  keeps the other as a new note in the same folder. Any other outside change,
  such as a move, a resize, a new color or tucking away, is kept when the
  waiting typing is written.

## Versions

- Adding a key that a reader can ignore doesn't raise the version. When a reader
  changes a note, it keeps the keys it doesn't know, in order.
- Changing what a key means, what is required, or the folder layout raises the
  version.
- A reader that finds a newer version than it knows shows the notes and changes
  nothing. For a note's version, that means that note. For the folder's, it
  means the whole folder.

| Version | What changed | Raised the version? |
| --- | --- | --- |
| 1 | The first format | |
| 1 | Added `remind`, `reminded`, `done` and checklists | No |
| 2 | Added folders, one level down, with Inbox as the notes folder itself, and `.workspaces`. `stuck` replaces the required `belongs`. `project` is gone, because the folder is the project | Yes |
| 2 | Added `place` | No |
| 2 | Added `size` | No |
| 2 | Added `pinned`, in release 1.1 | No |

## Updating a version 1 folder

When Gooseberry opens a folder whose `.gooseberry` says `format: 1`, it does
this:

1. Each note that belonged to a project moves, with its drawing, into a folder
   with the project's name. A slash in the name becomes a hyphen. If the name
   can't be a folder's, the note stays in Inbox. The moved note's header is
   written in version 2 at once, and `changed` stays the same.
2. A note that belonged to a window counts as stuck to it. A note that belonged
   to the workspace, or was Loose, is in Inbox. Their headers are written in
   version 2 the next time each note changes.
3. `.gooseberry` then says `format: 2`.

An older Gooseberry that opens the folder afterwards finds a newer version and
changes nothing in it.
