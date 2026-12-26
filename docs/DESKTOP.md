# D-Bus and desktop reference

How other programs work with Gooseberry: how to start it, the D-Bus calls it
offers, and what it does when Kadunce, Tettegouche, Shuffle or Split Rock is
installed. It needs none of them, and looks for each while it runs.

- [Starting Gooseberry](#starting-gooseberry)
- [What it reads from the desktop](#what-it-reads-from-the-desktop)
- [Tettegouche: notes in Search](#tettegouche-notes-in-search), with [the quick
  note in Search](#the-quick-note-in-search), the `QuickNote` interface
- [Stuck notes on the bus](#stuck-notes-on-the-bus), the `StuckNotes` interface
- [Kadunce: cards and Spread](#kadunce-cards-and-spread)
- [Shuffle's bars](#shuffles-bars)
- [Split Rock](#split-rock)
- [Needs](#needs)

Kadunce shows windows as cards, and Spread is its view of all of them.
Tettegouche is the search app. Split Rock looks after the computer and has an
assistant. Shuffle for Plasma is the desktop that bundles them.

D-Bus names and dictionary keys use British spelling, such as `colour`. Copy
them exactly.

## Starting Gooseberry

Start Gooseberry by its desktop file, `io.github.carlsonjm.Gooseberry`, or by
command:

| To | Desktop file | Command |
| --- | --- | --- |
| Open the board, an ordinary window | The entry, or its `Board` action, All notes | `gooseberry` or `gooseberry --board` |
| Open the quick note | Its `Capture` action, New note | `gooseberry --capture` |
| Start with nothing on screen | The autostart entry | `gooseberry --background` |

- Gooseberry starts at sign-in and keeps running. Every later start reaches that
  copy.
- The quick note is a layer, not a window. A program that waits for an app's
  window to appear shouldn't wait for this one.
- To show the quick note in your own window, use the interface in § The quick
  note in Search.

## What it reads from the desktop

Gooseberry needs nothing from Kadunce, Tettegouche or Shuffle. On any Plasma
desktop it reads two things from the desktop itself: the window in front, which
a new note is stuck to by default, and the current workspace's name, whose
folder a new note is kept in. It also notices a window opening
on a document, for "next time this opens", and shows reminders through the
desktop's standard notifications (`org.freedesktop.Notifications` on the
session bus), so whatever shows notifications on that desktop shows them. Both
come from Plasma's own window list, which Plasma opens to Gooseberry because
its desktop file asks for it. Plasma's own shell, its panels, dock and their
menus, never counts as the window in front: New note from a dock icon's menu
sticks to the window that was in front before the menu opened. Where the
desktop says nothing, a note starts stuck to nothing, in the workspace's folder
or Inbox.

## Tettegouche: notes in Search

Search finds notes in three ways:

- **As files.** Notes are plain files, so KDE's file index finds them by name,
  and by content where indexing allows.
- **As notes among its results.** Search calls `Find` with the words typed. It
  lists each note with its color and its folder or window, and opens it with
  `OpenNote`.
- **In its Notes mode,** a board of every note, from `Find` with no words. A
  note chosen there, or started with the words typed, opens on Gooseberry's card
  with `OpenOnCard`, and Search closes. The card then has **‹ Notes** on its top
  strip, which sends `Back`.

Tettegouche's quick note island on the panel starts a quick note, keeps the
pinned note in sight (`Pinned`), and draws the dot for the window in use (§
Stuck notes on the bus).

### The quick note in Search

A search can draw the quick note in its own window, using this interface.
Gooseberry keeps the note, and the search loads none of its code. Tettegouche
does this with a Gooseberry that has no `OpenOnCard`.

| | |
| --- | --- |
| Service | `io.github.carlsonjm.gooseberry` |
| Object | `/QuickNote` |
| Interface | `io.github.carlsonjm.Gooseberry.QuickNote` |
| Version | `ProtocolVersion()` returns `1` |

- **Starting:** a call starts Gooseberry if it isn't running, and gets its reply
  once Gooseberry is ready.
- **Version:** use the interface only if you know the number. A new method or
  key that you can ignore doesn't raise it; any other change does. § Added
  within version 1 lists what an older Gooseberry may lack.
- **One open note:** the note open through this interface is separate from the
  note on Gooseberry's card.
- **Saving:** every method that changes the note saves it before it returns.
- **Errors:** the `Set…` methods return a D-Bus error if no note is open, or if
  a value isn't valid.

#### The note's state

Most methods return the open note as a dictionary of strings to variants
(`a{sv}`):

| Key | Type | What it is |
| --- | --- | --- |
| `open` | `b` | A note is open |
| `id` | `s` | The note's id. Empty until it has text and is saved |
| `kept` | `b` | The note is saved in the folder |
| `pinned` | `b` | The note is the pinned one |
| `text` | `s` | The note's text |
| `colour` | `s` | Its color: one of the five names, or `#RRGGBB` |
| `colours`, `colourHexes` | `as`, `as` | The person's color list in order, and the same colors as `#RRGGBB`. It starts as the five named colors, has at most twelve, and may be empty. Entries may be names or `#RRGGBB` |
| `folder` | `s` | Its folder's name. Empty for Inbox |
| `folderLabel` | `s` | That folder in the words the card shows |
| `folders` | `av` | The folders to offer, in the card's order: the workspace's, Inbox, then the rest. Each has `name` (empty for Inbox), `label`, `chosen` (`b`) and `workspace` (`b`, it's the workspace's own) |
| `stuck` | `b` | The note is stuck to `window` |
| `windows` | `av` | The windows to offer, in the card's order: the note's own window if it's closed, then the open ones, the one in front first. Each has `window`, `app`, `label` and `chosen` (`b`) |
| `window`, `app` | `s` | The window the note is stuck to, or was last stuck to, and its application |
| `workspace` | `s` | The workspace the note was written on |
| `readOnly` | `b` | A newer Gooseberry wrote the note or folder, so it can't be changed here |
| `problem` | `s` | Why the last change couldn't be saved. Empty when it was |
| `remind` | `s` | The reminder: an ISO 8601 time with its offset, `opens` for the next time the note's window opens, or empty |
| `remindLabel` | `s` | The reminder in the words the card shows, such as "Tomorrow 9:00 AM". Empty for none |
| `remindChoices` | `av` | The times to offer, in the card's order. Each has `kind` (`later`, `evening`, `tomorrow`, `opens` or `pick`), `label`, and `time` (ISO 8601 for the first three, otherwise empty). `opens` is there only for a note that is or was stuck to a window. `pick` stands for your own way to choose a day and time |
| `checklist` | `b` | The note is a checklist |
| `lines` | `av` | Every line in order. Each has `text` (without the box), `item` (`b`, it has a box) and `checked` (`b`) |
| `belongs`, `project`, `choices` | `s`, `s`, `av` | For callers from before folders. `belongs` is `window` when stuck, otherwise `project` in a folder and `loose` in Inbox. `project` is the folder. `choices` offers the window, Inbox as `loose`, and each folder as a `project`. Each has `kind`, `label`, `project` and `chosen` (`b`) |

#### Writing a note

| Method | What it does |
| --- | --- |
| `ProtocolVersion() → u` | Returns the version, `1` |
| `Start() → a{sv}` | Starts a note, stuck to nothing, in the workspace's folder. If the last `Start` note isn't finished, it resumes that one |
| `Edit(s noteId) → a{sv}` | Makes an existing note the open one, and finishes the one open before. Error if the note isn't there |
| `State() → a{sv}` | Returns the open note |
| `SetText(s text) → a{sv}` | Sets the text. Call it at each pause in typing. The first text saves the note |
| `SetColour(s name) → a{sv}` | Sets one of the five colors by name, or any color as `#RRGGBB`. Anything else is an error |
| `SetFolder(s name) → a{sv}` | Moves the note to that folder, and makes the folder if it's new. Empty is Inbox. A name that can't be a folder's is an error |
| `SetStuck(s window, s app) → a{sv}` | Sticks the note to that window, as `windows` names it. An empty window unsticks it. The folder doesn't change |
| `SetReminder(s when) → a{sv}` | Sets an ISO 8601 time or `opens`, or clears the reminder if empty. It replaces the old one and is shown once. `opens` is an error for a note that was never stuck to a window, and so is anything that isn't a time |
| `SetChecklist(b on) → a{sv}` | Turns the text into a checklist, or back into plain text |
| `SetLineChecked(u line, b checked) → a{sv}` | Ticks or unticks a line, counted from 0 as in `lines`. A line that isn't an item is an error |
| `SetBelongs(s kind, s project) → a{sv}` | For callers from before folders. `window` sticks the note to its window. `project` puts it in that folder, made if new; `workspace` in the workspace's folder; `loose` in Inbox. Those three also unstick it |
| `Done() → a{sv}` | Finishes the note. An empty one goes to the trash. The next `Start` begins a new note |
| `TuckAway() → a{sv}` | Tucks the note away and finishes it. Does nothing to a note that isn't saved yet |
| `Remove() → a{sv}` | Moves the note to the desktop's trash and finishes it |
| `UndoRemove() → a{sv}` | Brings back the note that `Remove` sent to the trash. `restored` in the reply says whether it did |

#### Finding and opening notes

| Method | What it does |
| --- | --- |
| `Find(s words, u limit) → av` | Finds notes (below). Changes and opens nothing |
| `OpenBoard(s noteId, s requestToken) → b` | Opens the board on the place that note is in, or on Today for an empty id |
| `OpenNote(s noteId) → b` | Opens the note on Gooseberry's card. If it's already open as a Card window, that window comes forward. False if the note isn't there |
| `OpenOnCard(a{sv} request) → b` | Opens Gooseberry's card (below) |
| `RemindOnCard(a{sv} request) → b` | Opens the card on a new note with `text` and a reminder at `remind`, an ISO 8601 time. The note is saved, and the person can change the time on the card. Takes `back`, as `OpenOnCard` does. False, with nothing opened or saved, if there is no text or the time isn't valid |
| `ToggleCard()` | Does what the `Capture` action does: opens the card on a new note. If the card is up, brings it forward, or closes it when it's in use |

`Find` looks in the notes' text, their folder's name and the window they're
stuck to. It includes tucked-away notes. No words, or only spaces, gives every
note. Results come most recently changed first, at most `limit` of them (0 for
all). Each is a dictionary:

- `id` and `title` (the first words)
- `excerpt`: the line with the words. Empty if they're in the title
- `colour`, `colourHex`, `folder`, `folderLabel`
- `stuck` (`b`), with `window` and `app` when stuck
- `tucked` (`b`), `changed` (ISO 8601), `remind` (as in the state above) and
  `done` (`b`)

`OpenOnCard` takes these keys, all optional:

- `id` opens that note. If it's open as a Card window, that window comes
  forward. The call returns false if the note isn't there.
- `text`, without an `id`, starts a new note with those words.
- `back` adds a button with those words to the card's top strip. Tapping it, or
  `Esc`, sends `Back` and closes the card.

`OpenNote` and `OpenOnCard` finish a note that is open through `Start` or
`Edit`.

#### The pin and the assistant

| Method | What it does |
| --- | --- |
| `SetPinned(b on) → a{sv}` | Pins or unpins the open note. Only one note is pinned, so this unpins any other. Error if the note isn't saved yet |
| `Pinned() → a{sv}` | Returns the pinned note's `id`, `title`, `colour` and `colourHex`, or an empty dictionary |
| `Read(s noteId) → a{sv}` | Returns the whole note: `id`, `title`, `text` (Markdown), `folder`, `folderLabel` and `changed`. Empty dictionary if it isn't there. Changes and opens nothing |
| `Create(s text, s folder) → a{sv}` | Saves a new note in one call, stuck to nothing, and returns `id` and `title` |

For `Create`:

- `folder` matches a folder's name in any mix of capitals. An empty name or
  `Inbox` is Inbox.
- Open notes are left alone, and no `Changed` signal is sent for them.
- If nothing was saved, the reply has `problem`, in plain words. That happens
  with no text, a folder that doesn't exist (it's never made), or notes written
  by a newer Gooseberry.

#### Signals

| Signal | When |
| --- | --- |
| `Changed(a{sv})` | The open note changed other than by a call here: on the board, on Gooseberry's card, or in its file. This includes reminders and ticks |
| `BoardShown(s requestToken)` | The board that `OpenBoard` asked for with that token has drawn its first frame |
| `PinnedChanged(a{sv})` | A note was pinned or unpinned, or the pinned note's first words or color changed. Tucking away or removing a note unpins it. Carries what `Pinned()` returns |
| `Back()` | The person took the way back that `back` asked for. Show what the note was opened from |

#### Added within version 1

An older Gooseberry returns an unknown-method error for a method it lacks, and
leaves out keys it lacks. Old callers keep working.

| Added | Since | What a caller should do |
| --- | --- | --- |
| Keys `remind`, `remindLabel`, `remindChoices`, `checklist`, `lines`; methods `SetReminder`, `SetChecklist`, `SetLineChecked` | Before 1.1 | Offer Remind and Checklist only if the keys are there |
| Keys `folder`, `folderLabel`, `folders`, `stuck`, `windows`, `app`; methods `SetFolder`, `SetStuck` | Before 1.1 | Use these in place of `SetBelongs` |
| `Find` with words, `OpenNote` | Before 1.1 | Call `Find` only while Gooseberry is running, without starting it, and never wait on the reply |
| `Find` with no words, and its keys `remind` and `done`; `Edit`, `OpenOnCard`, `Back`; the key `pinned`, `SetPinned`, `Pinned`, `PinnedChanged` | 1.1 | Without `OpenOnCard`, draw the quick note yourself |
| `RemindOnCard` | 1.1.2 | Without it, send the words to `OpenOnCard`. If they name a day, the note offers the reminder |
| `ToggleCard` | 1.1.14 | Call it only while Gooseberry runs, so the panel shows no app starting. Without it, run the `Capture` action |
| `Read`, `Create` | 1.1 | The installed tool file says they exist (§ Split Rock) |

#### Using it from a search

- **Checklists:** a box calls `SetLineChecked`. Send words typed in an item with
  `SetText`, keeping the text's `- [ ] ` and `- [x] ` markers.
- **Reminders:** send the chosen `time`, or `opens`, with `SetReminder`.
  Gooseberry shows the reminder itself.
- **Folder:** offer `folders` and a field for a new name, and send `SetFolder`.
- **Window:** offer `windows` and a choice for none. The card calls that "Not
  stuck to a window". Send `SetStuck`.
- **All notes:** call `OpenBoard` with a token and wait for `BoardShown` with
  that token. The board's window, with the application id
  `io.github.carlsonjm.Gooseberry`, is then on screen, and Kadunce can put it in
  the card's place.

## Stuck notes on the bus

Gooseberry tells the desktop which open windows have notes, and the desktop
draws them:

- **A dot** for a window with notes. Tettegouche's quick note island on the
  panel draws it for the window in use; in Shuffle that's in the Actions Panel.
  A title bar can draw one too, but Shuffle's doesn't.
- **The notes on each card** in Kadunce's Spread.

Without one of these, nothing brings a window's notes up over it. They're still
on the board under the window's name. Callers store no notes. They draw what
this interface last reported.

| | |
| --- | --- |
| Service | `io.github.carlsonjm.gooseberry` |
| Object | `/StuckNotes` |
| Interface | `io.github.carlsonjm.Gooseberry.StuckNotes` |
| Version | `ProtocolVersion()` returns `1`, with the same rule as the quick note's |

- Don't start Gooseberry for this. Watch for the service name, and draw nothing
  while it's absent.
- Inside the compositor, such as in a window decoration or an effect, make only
  asynchronous calls. Never wait for a reply while drawing.

There is one entry for each open window with at least one stuck note that isn't
tucked away. It's a dictionary of strings to variants:

| Key | Type | What it is |
| --- | --- | --- |
| `windowIds` | `as` | The window's ids in Plasma's window list. On Wayland, the compositor's UUID in braces. On X11, the window id in decimal |
| `caption` | `s` | The window's title now |
| `app` | `s` | Its application, by desktop file name without `.desktop` |
| `window` | `s` | The document the notes are stuck to, as in a note's `window` header |
| `count` | `u` | How many notes are stuck to it |
| `colour`, `colourHex` | `s`, `s` | The top note's color, by name (or hex, if it has no name) and as `#RRGGBB` |
| `notes` | `av` | Its notes, the last changed first. Each has `id`, `title`, `text`, `colour`, `colourHex`, and `x`, `y`, `width`, `height` (`d`) |
| `shown` | `b` | Its notes are up. This stays true while the window is behind another or Spread is open |
| `folded` | `b` | Always false in this version. It meant that the notes were up but folded into a dot |

| Method | What it does |
| --- | --- |
| `ProtocolVersion() → u` | Returns the version, `1` |
| `Windows() → av` | Returns every entry, in no set order |
| `Toggle(s windowId, s caption, s app) → b` | Shows the window's notes over it, or puts them away if they're up. Returns whether they're up now. False if no window with notes matches |
| `Show(s windowId, s caption, s app) → b` | Shows the window's notes, and changes nothing if they're up. False if no window with notes matches |
| `Hide()` | Puts away every window's notes |
| `Write(s noteId, s windowId, s caption, s app) → b` | Shows the window's notes with that note ready to type on, and the on-screen keyboard up. During a pause, it waits for the pause to end. False if the window isn't found or the note isn't stuck to it |
| `NewOn(s windowId, s caption, s app) → b` | Opens the quick note on a new note stuck to that window. False if no open window matches or notes can't be written |
| `StickTo(s noteId, s windowId, s caption, s app) → b` | Sticks the note to that window. Its folder doesn't change. False if the note or window isn't found, or the note can't be changed |
| `Pause(b paused)` | While paused, notes that are up aren't drawn, and typing on them ends and is saved. They return when the pause ends. Kadunce pauses while Spread is open and while a window is carried |
| `DrawFolded(b drawn)` | Says that the caller draws folded notes itself. It has no visible effect in this version, because notes don't fold. It ends with false, or when the caller leaves the bus |

| Signal | When |
| --- | --- |
| `WindowsChanged(av windows)` | Any entry came, went or changed. Carries every entry, as `Windows()` returns them |

`NewOn` is meant for a + beside the dot, shown while the window's notes are up.
Nothing in Shuffle, Tettegouche or Kadunce draws one today.

**Matching a window.** The methods find a window by `windowId` if it's given and
open, otherwise by `caption` and `app`.

- If you know the compositor's id for a window, match on `windowIds`.
- If you know only its title and class, match on `caption`. First take any
  ` <2>`-style ending off both sides, which the compositor adds to tell windows
  apart.
- Use `app` only to choose between entries with the same caption. Compare
  without case. It also matches when either name ends with the other after a
  dot.

**Where a note is.**

- `x` and `y` are the top-left corner as shares of the window's width and
  height, from 0 to 1. They're negative if the note was never placed.
- `width` and `height` are in the desktop's pixels, so resizing a window sends
  nothing new. They're negative if the note was never resized. Draw it at the
  size every note starts at.
- Spread draws a placed note at that spot on the card, scaled with it, and the
  others in the corner stack. If you ignore these keys, draw every note in the
  stack.
- Gooseberry saves them as `place` and `size` ([FORMAT.md](FORMAT.md)).

**Notes over a window.** Gooseberry draws them on a layer exactly over the
window, and the layer follows the window. It never moves or resizes the window.

- A note that was never placed starts at the top right, with the newest on top.
- Taps outside the notes reach the window.
- The layer asks for the keyboard only while a note is typed on or its words are
  selected. The desktop gives it back to whatever you tap next.
- Typing ends, saved, with `Esc`, a tap elsewhere, Spread opening, or another
  window's notes coming up. The notes stay up.
- They go away with `Toggle` or `Hide`, when the window closes, or when its last
  note leaves.
- They aren't drawn while the window is behind another, during a pause, or while
  the quick note is up. A note that is open as a Card isn't drawn over its
  window either.
- While they're up, they stay with the window when its title changes, such as at
  a browser's next page.

## Kadunce: cards and Spread

Kadunce publishes a read-only snapshot of the workspace on the session bus (its
`docs/TETTEGOUCHE-CONTEXT.md`, version 1). Gooseberry reads it for one purpose:
to place the quick note. Windows for sticking come from Plasma's list, with or
without Kadunce. Kadunce's `docs/TERMINOLOGY.md` defines its terms, such as
Spread, Active card and Stack.

### The quick note in Spread

Kadunce lets an app hold the center of Spread as a companion guest (its
`docs/TETTEGOUCHE-CONTEXT.md` § Companion guests, protocol 1). Each time the
card opens, Gooseberry reads the snapshot:

| Kadunce shows | What the card does |
| --- | --- |
| Spread (`cardStage.presentation` is `cardLine`) | Asks for the center, if `companionGuestProtocolVersion()` is exactly `1`. If it gets it, the card is drawn at the reply's `card` rectangle, and taps outside it go to Spread |
| An Active card (`active`), anything else, an older Kadunce, or none | Asks for nothing and opens in its usual place |

1. The card asks with
   `beginCompanionGuest(<its unique bus name>, "/CompanionGuest", "io.github.carlsonjm.Gooseberry.CompanionGuest")`.
2. If another guest takes the center, Kadunce calls `dismissGuest()` there. The
   card closes with the note saved, and makes no call back.
3. If the card closes for any other reason, such as `Esc`, its close button, All
   notes, or a card chosen in Spread, it calls `endLauncherGuest()` once.

All notes closes the card and opens the board as an ordinary window, in Spread
and everywhere else. Gooseberry doesn't use `setLauncherGuestExpanded` or
`prepareLauncherGuestLaunch`. A board placed in the card's space covered
Shuffle's top panel.

### Limits

- **No room beside a card.** Kadunce makes room on the Active card for the
  on-screen keyboard only. Gooseberry shows notes over the window instead.
- **No stacking on request.** Kadunce can open an app at a point (its
  `docs/REQUESTS.md`), but can't be asked to stack a window with a card. You can
  stack a Gooseberry window by hand, or drag it to an edge.
- **No lasting card id.** A card's id lasts as long as its window. To bring
  notes back, Gooseberry stores the app and the document's name, from the
  window's title.

## Shuffle's bars

The quick note's layer covers the whole display, so Gooseberry asks Shuffle
where its bars are. It reads both as the card opens, for the display the card is
on:

| Bar | Service | Method |
| --- | --- | --- |
| Context Bar, along the top | `co.goodinput.ContextBar` | `clockExtent` |
| Dock, along the bottom | `co.goodinput.BottomSurface`, object `/BottomSurface` | `dockExtent` |

The card stays between the bars. With the on-screen keyboard up, it keeps
a 10 px gap below the Context Bar and above the keyboard. A bar that isn't on the
bus, or isn't showing on that display, counts as 0.

## Split Rock

Where Split Rock is installed and set up, the assistant can find notes, read
one, and add one when you ask. It says when it reads one. Gooseberry has no
assistant of its own.

Gooseberry describes its tools in `notes.json`, installed in
`good-input/capabilities` under the system's data folder (`/usr/share` for a
package) and removed with Gooseberry:

| Tool | Call | Changes something |
| --- | --- | --- |
| `notes.search` | `Find` | No |
| `notes.read` | `Read` | No |
| `notes.create` | `Create` | Yes, so Split Rock's broker asks you first |

- Split Rock defines the file's layout. A test here checks that every tool names
  a real call, with its arguments in order.
- Split Rock's broker reads the file and lists these tools. It has been tested
  only with a stand-in for Gooseberry, not with real notes.
- Split Rock draws the card that asks before a note is added, and says what was
  read.
- Not built yet: "next step" from a note. It will send only that note and offer
  a checklist, a reminder or a better folder. Nothing changes until you choose.

## Needs

What we'd like from the other parts. Gooseberry works without all of it. Each
project decides on its own changes, in the open.

| Component | Need | What it would allow |
| --- | --- | --- |
| Kadunce | Accept a note dragged to the top edge: open Spread, and say which card it was dropped on | Sticking a note to a card by dragging it there |
| Kadunce | A request to stack a window with a card | Stacking without a hand gesture |
| Split Rock | A check of the notes tool with the real Gooseberry | The assistant finding, reading and adding notes |
