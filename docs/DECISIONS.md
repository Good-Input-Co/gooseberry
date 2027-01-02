# Decisions

Why Gooseberry works the way it does, and what we tried or turned down. Look
here before you propose a different approach. Taps and keys are in
[INPUT.md](INPUT.md).

Kadunce shows windows as cards, and Spread is its view of all of them.
Tettegouche is the search app. Split Rock looks after the computer and has an
assistant. Shuffle for Plasma is the desktop that bundles them all.

## Writing a note

### Nothing comes before the note

You can start typing as soon as a note opens. Gooseberry saves from the first
letter and never asks for a title, a folder or a save first.

**Why:** a quick thought is easy to lose while you answer a question about where
to put it.

**We decided against** asking for a title or notebook first, as most notes apps
do.

### The quick note is a card the size of Search

The quick note opens over your work in Search's size and place:

| Measure | Value |
| --- | --- |
| Size | 840 px wide, at most 704 px high |
| Place | Centered between the desktop's bars, but no higher than just under a maximized window's tabs |
| Words | A centered column, at most 680 px wide |
| Bottom line | 44 px high |

It rises only as far as it must to stay above the on-screen keyboard, then gets
shorter. All notes closes it and opens the board. If you came from Search,
**‹ Notes** on the top strip goes back there.

**Why:** it matches Search, and on a tablet it covers neither the tabs nor the
dock.

**We decided against:**

- A sheet from the bottom of the screen: the on-screen keyboard covers it.
- Two thirds of the screen: twice Search's size on a large display.
- Growing the card into the board: it covered Shuffle's top panel and had no
  title bar.
- A larger page for one note: there would be nothing to browse there.
- A separate bar for ‹ Notes: it pushed the whole note down.

### The quick note offers what your words ask for

The quick note is mostly your words. When they ask for something, an offer
appears under the note, and one tap takes it:

| You write | It offers |
| --- | --- |
| A day, such as "tomorrow" | A reminder at 9 that morning |
| "tonight" | A reminder at 6 that evening. From 6 on, the next full hour that's at least an hour away, up to 11 PM. After 10 PM, nothing |
| Lines that start with `- ` | A checklist |
| A `#word` | To keep the note in that folder, made if it's new |

Everything else is a small control on the top strip or the bottom line. What a
saved note rarely needs is under More: Copy all, Pin, Tuck away and Remove. You
can pin one note at a time. Close or `Esc` closes the card, so there is no Done
button. Sizes and spacing follow
[Itasca](https://github.com/Good-Input-Co/kadunce/blob/main/docs/ITASCA-VISUAL-LANGUAGE.md),
the visual language all the parts share.

**Why:** an offer is quicker than looking for a control.

**We decided against:**

- A header with the app's name, the colors and rows of buttons.
- A page that offers nothing.
- A note alone over the work, with folders drawn as stacks of paper.

### The note's controls open as short lists

Folder, the pin, Remind and the color dot each open a short list, as More does.
The note doesn't move, and a tap beside the list only closes it. The pin names a
window only once the note is stuck to one. Nothing says "saved" or hints at
shortcuts.

**We decided against** rows of buttons above the bottom line. They pushed the
page around and looked cluttered.

### Spelling uses the desktop's checker

A word that Sonnet, KDE's spell checker, doesn't know gets a red line. Put the
cursor in it, and up to three fixes appear under the note, then Add to
dictionary. Checklists work the same way. A note over a window shows this only
while you type on it.

Fixes come from Sonnet's guesses and from words one slip away. Only the closest
are offered, ranked like this:

1. A stray letter, two swapped letters or a missing space
2. A neighboring key or a missing letter
3. Any other wrong letter

A word is split in two only if Sonnet suggests it.

Never marked:

- The word you're still typing
- A word with a digit, an underscore, or a capital after its first letter
- Links, addresses, paths and `#folders`
- Keys and serial numbers: a number anywhere in them, or same-length groups
  joined by dashes

**Why:** a slip should take one tap to fix. Every KDE app shares the language
and the added words, so you set them once.

**We decided against:**

- Fixes only in the right-click menu: a finger can't reach it.
- A separate checker with its own word list.
- Sonnet's QML highlighter: a note couldn't open where it's missing, and it
  offers nothing to a finger. The desktop's text box turns it on, so the note
  turns it off with `Kirigami.SpellCheck.enabled`.

### The quick note stays open beside your work

The card stays up while you read, select and copy in other windows. Taps beside
it reach those windows, and typing goes where you tapped last. It closes with
its close button, `Esc`, or New note pressed while you're using it. In another
window, New note brings the card forward instead. In Kadunce's Spread, the card
closes with Spread.

**We decided against** dimming the work, which puts it out of reach.

### A note can open as a Card

Open as Card moves a note into an ordinary window, named after its first line.
The window manager places it, stacks it and shows it in Spread like any other.
Back to quick note reverses it. Both write the same file, and opening a note
that is already a Card brings that window forward.

**We decided against** a new kind of card in Kadunce for one app.

## Where notes are kept

### Notes are plain files

Notes are a folder of Markdown files. Search shows them as notes.

**We decided against** a database, which no other app, file index or assistant
could read.

### Gooseberry's folder is separate from Split Rock's

Gooseberry's notes and Split Rock's notebook about the computer are in two
folders. Search shows both.

**We decided against** one shared folder, which would tie both apps to one
layout.

### A note is in one folder and may be stuck to a window

These are two separate choices.

- **Folder:** every note is in exactly one, Inbox unless you or the workspace
  choose another. A workspace (a Plasma virtual desktop) can have a folder that
  its new notes go into. You can make a folder before you have a note for it. It
  stays until you remove it, and then its notes go to Inbox.
- **Window:** a note can also be stuck to one window. It stays stuck when you
  change its folder.

Folders are one level deep and are real folders on disk, so file managers and
sync tools see the same ones.

A new note is stuck to nothing, because sticking it should be your choice. The
exception is one you start from a window's notes.

**We decided against:**

- One choice between window, project and workspace: a note had to pick between
  its project and its window.
- Projects that end with their last note: you couldn't start one early.
- Folders inside folders: every choice gets longer.
- Sticking new notes to the window in front.

### A new notes folder starts with a welcome note

A new notes folder gets one note that says what the app does. It mentions a day
and a `#word`, so it shows both offers. It's an ordinary note in Inbox, and it
never comes back once you remove it. A folder that already has a format marker
or any note doesn't get one.

**We decided against** a checklist of things to try, and against showing a note
at the first sign-in, which takes up the screen unasked.

### Typing is saved at each pause

The first letter creates the file. Later typing is saved after half a second's
pause, and at least every three seconds. Any other change, finishing the note,
signing out or quitting saves at once.

**Why:** saving on every letter wrote tens of kilobytes per letter. This way a
crash loses only the last moment of typing.

**We decided against** saving only at the end, when a crash could lose it all.

### Words that can't be saved are held until they can be

On a full disk, a note says "Not kept yet" and why. You can still close it. Its
words are there when it opens again, on the board and in a search, and they're
saved within seconds of there being room ([FORMAT.md](FORMAT.md) § How notes are
kept).

**Why:** closing a note is never a choice to lose it, and the disk may have room
again a minute later.

**We decided against** a note that won't close on a full disk. Notes also close
when a window goes away or another note opens, where nothing can stay open.

### A second version of a note is kept beside it

If a sync tool or another program changes a note's words while you type in it,
Gooseberry saves yours and keeps the other version as a new note in the same
folder ([FORMAT.md](FORMAT.md) § How notes are kept). Other outside changes,
such as a move or a new color, are applied to the open note.

**Why:** either version may hold words you want.

**We decided against** letting your typing win, which lost another device's edit
without a trace, and against asking you to choose in the middle of writing.

### Removed notes go straight to the desktop's trash

Gooseberry moves a removed note to your trash itself, following the
freedesktop.org trash specification. It uses Qt's trash function only for a note
on another disk.

**Why:** Qt checks which disk a file is on. Some systems answer wrongly, and then
the note can't be removed.

## Notes on windows

### A dot shows which windows have notes

A window with notes shows a dot in the top note's color, with a count if there
are several. Tap it to show the notes over the window, where you last placed
them, and again to put them away. If you resize the window, they keep their
places in proportion.

Something in the desktop has to draw the dot:

- **Tettegouche** draws it for the window in use, on its quick note island in
  the panel. In Shuffle that's the Actions Panel, and the title bar and top bar
  draw none.
- **A title bar** can draw it, except in apps with their own top bar, such as
  most web browsers.
- **Gooseberry** draws its own dot when nothing else does, as on plain Plasma. It
  stands over the window in front, where the top note goes. It leaves as soon as
  another part of the desktop asks which windows have notes, as Kadunce does.

Gooseberry's own dot covers a little of the window. That's why it's only for
desktops where nothing else says that a window has notes.

**Why:** you see that a window has notes, and they cover nothing until you ask.

**We decided against:**

- A tab on the window's edge: it covers part of the app.
- Notes that always show: they cover the work.
- Notes behind the card in its Stack: nothing shows that they exist.

### Notes over a window stay open until you put them away

When you go back to your work, the typing ends and the notes stay. If their
window goes behind another, they return with it.

Where Gooseberry draws its own dot, each note also has a corner that folds the
notes back into it.

**Why:** you can read, select and copy beside them. We tried folding them into a
dot by themselves when you went back to the window, and you couldn't.

**We decided against** a full-screen layer to catch every tap, which would take
taps from the window.

### You type a stuck note on its window

Tap a note over a window to type on it there. In Spread, a tap on a note opens
its card with that note ready to type, and a tap on a stack opens the card with
all its notes showing.

**We decided against** opening the quick note's card, and against fanning notes
out over the card in Spread. Both put something large in your way.

### A window's notes come back with its document

When a window closes, its notes wait for the document that was open in it, like
a sticky note on a monitor. To find it again, Gooseberry takes the document's
name from the window's title. It keeps that name, and the app's, in the note's
own file. If you rename the document, its notes stay in their folder, and on the
board under the old name.

**We decided against** unsticking them, because they would never come back.

### In Spread, a note stands where you placed it

A note you placed on a window stands in the same place on that window's card,
scaled with it. Notes you never placed make a small stack at the card's
bottom-right corner, the same size on every card. All of them move with the
card.

**We decided against** stacking every note in the corner. Spread would no longer
match the window.

### Gooseberry asks the window manager to arrange windows

Gooseberry never moves or resizes another window. It asks the window manager,
which decides. Otherwise two programs would control where windows go.

## The board and planner

### The board is a search

The board is a search of every note. Under the search is one row of places:
Today, Inbox, the folders, the windows with notes, Tucked away and New folder.
The notes fill the rest, one to a row, with more of each note on a wide board.
New note floats in the corner. A search that hosts the notes draws the same
board ([DESKTOP.md](DESKTOP.md) § The quick note in Search).

- Windows have a window icon, so they don't look like folders.
- New folder is last. Among the folders, it split them from the windows.

**Why:** you mostly find notes by searching. A list of places down the side took
a quarter of the board.

**We decided against:**

- Notes as cards in columns: it looked like a different app from Search.
- One list from today down to the folders, with the note open beside it.
- A desk of folder stacks and windows.

### Opening Gooseberry opens the board

Gooseberry's icon opens the board, an ordinary window you can resize. The quick
note is New note in the icon's menu.

**We decided against** opening the quick note, which you can't resize or place
beside a window.

### The planner and reminders take one tap

- **Remind offers quick times,** with Pick a time for anything else.
- **You tick a checklist in place.** Ticked items are struck through where they
  are.
- **You mark a planned note done on its planner row,** not on the quick note.
- **A reminder has Done and In 10 minutes.** Tap it to open the note. In 10
  minutes sets a new reminder.

**We decided against:**

- A date and time picker every time: two or three taps for tomorrow morning.
- Moving ticked items to the bottom: items jump under your finger.
- Mark done on the quick note, beside the button that closes it.
- A reminder with no buttons.

### A checklist is Markdown task lines

Items are `- [ ]` and `- [x]` lines in the note's text, as in other Markdown
apps.

**We decided against** a header key, which other programs wouldn't show as a
list.

### A reminder is recorded before it is shown

Gooseberry writes the time into the note, then shows the reminder. If it can't
write, it doesn't show it. If nothing can show notifications, the reminder
waits. One that came due while the computer slept or Gooseberry was closed shows
when it wakes or starts.

**Why:** every reminder must show, and none twice. A restart, another program
and another device can all see the note.

**We decided against** showing it first, because a crash could then show it
twice, and against a list in the settings, which other devices can't see.

### Reminders use the desktop's notifications

Gooseberry sends reminders through the freedesktop.org notification interface,
for the usual time on screen.

**Why:** it works on any desktop, needs no extra library and is easy to test.
Plasma keeps reminders in its history.

**We decided against** KDE's notification library, which adds nothing you'd see,
and against reminders that stay until you close them.

## How notes look

### A note is written on paper in its color

The quick note and a Card are painted in the note's color, like a note over a
window. The ink is near-black on light paper and near-white on dark. Hints are
the same ink made fainter, never a separate gray. The color dot has a fine edge
so it shows on its own color. Lists that open over the note keep the desktop's
colors.

### Your colors are one list

The list starts with five colors, and you can add, reorder and remove any of
them, up to twelve. A new note takes the first color, or the desktop's accent if
the list is empty. A note keeps a color you removed. The list is in
`~/.config/gooseberry/palette`, one color to a line.

A color you make is stored in the note as `#RRGGBB`. A version that knows only
the first five shows the first of them instead.

**We decided against** a full color wheel, where words are unreadable on strong
and dark colors, and against a separate list for your colors.

### A note as a Card has no title bar

The paper runs to the top edge, with no app icon. The window buttons sit on the
note, in its ink. The rest of the strip moves the window through the desktop, so
Kadunce can place it like any other. Its edges resize it.

## Working with other parts

### Gooseberry is a separate app with its own name

Gooseberry works on any KDE Plasma desktop, from its own repository. Where
Shuffle's Bottom Surface is installed, the window titles, app name and messages
say **Notes**. The same build says **Gooseberry** everywhere else. The app id,
desktop file, D-Bus names and notes folder never change.

**We decided against** building notes inside one desktop. Nobody else could use
them.

### Cards and Search are optional

Gooseberry looks for Kadunce and Tettegouche while it runs, and is complete
without them. Most people couldn't use one that needs a certain window
manager.

### A desktop's search can host the quick note

Search can draw the quick note in its own window. Gooseberry keeps the note,
through a versioned D-Bus interface ([DESKTOP.md](DESKTOP.md) § The quick note
in Search). Search loads none of Gooseberry's code and stores no notes, and each
change is saved before the call returns.

**We decided against:**

- Search opening Gooseberry's card over itself: two windows for one note.
- Search writing to the notes folder: it would depend on the layout and skip
  Gooseberry's saving.

### In Spread, the card takes the center

In Kadunce's Spread, the quick note takes the center, as Search does. Anywhere
else, or with a Kadunce that doesn't offer this, it opens in its usual place.
All notes gives the center back, and the board opens like any other window.

### Notes are a tool for the assistant

Where Split Rock is installed, it can find notes, read one, and add one when you
ask. It says when it reads a note. Next step, not built yet, will send only
the note you started from.

**We decided against** Split Rock reading the folder directly. It would depend
on the layout, and you wouldn't see what it read.

### The notes tool adds to the quick note's interface, at version 1

The tool's calls, `Read` and `Create`, are part of the quick note's D-Bus
interface, which stays at version 1. `Create` never touches a note that Search
has open. It returns a problem for a folder that doesn't exist, so the assistant
can't fill the board with new ones. The installed tool file says that the calls
exist.

**We decided against:**

- Version 2: Tettegouche asks for exactly version 1 and would stop working.
- Using `Start`, `SetText`, `SetFolder` and `Done`: they would finish the note
  open in Search.

### What the assistant keeps becomes notes

This isn't built yet. Where Gooseberry is installed, answers you keep from Split
Rock and the memory it needs later become notes, in a place of their own. Split
Rock always keeps the computer's record, such as hardware and maintenance, in
its own notebook.

**We decided against** leaving them in Split Rock's notebook, where the board
and planner can't show them.

## How it's built

### The core knows nothing about the desktop

Notes, the board, the planner and reminders are one core that doesn't know about
Kadunce, Tettegouche, Split Rock or any panel. The code for those is outside it.
The screens use Kirigami, KDE's touch-ready toolkit. The note format is written
down and versioned, because other programs read the folder.

Separating them later would have tied the core to one desktop.

### Gooseberry is written in C++ and Qt

It uses KDE's libraries, as the other parts do.

**We decided against** a web toolkit, which is heavy on a tablet's battery and
looks out of place, and against a second language and its build tools.

### Gooseberry keeps running between notes

It starts when you sign in, with nothing on screen. Closing the board or the
card only hides it, and every start reaches the same running copy.

**Why:** the cursor has to appear at once.

### The start at sign-in has a separate name

The autostart entry is called `Gooseberry.Background`. Plasma reopens the apps
you left open, but skips one with an autostart entry of the same name, so your
open notes never came back. If you turned off the start under its earlier name,
it stays off.

**We decided against** Gooseberry reopening its windows. Plasma does that, and
some people choose an empty session.

### The quick note is a layer above your windows

The card is a Wayland layer, not a window. It sits just below the on-screen
keyboard's layer and catches only the taps on the card. Without such layers,
it's an ordinary window kept above the others.

- **Opening:** it fades in as it rises 12 px, over 180 ms from its first frame.
  Only opacity and position change, so slow displays show the same motion.
- **Window animations:** the layer is marked as a utility, so the window manager
  doesn't zoom it in.
- **Keyboard focus:** for its first second, the card asks for focus back if it
  loses it. When Search closes, the desktop can give focus to a window
  underneath.

**We decided against:**

- An ordinary window: the window manager chooses its place.
- A panel widget: it needs a panel.
- The layer above the on-screen keyboard: the card would cover the keys.

### The card stops just below Shuffle's Context Bar

When a tall on-screen keyboard pushes the card up, it stops 10 px below
Shuffle's Context Bar and gets shorter. The gap above the keyboard is the same.
The bar gives its height over D-Bus.

**We decided against** a layer that ends at the panels, because Kadunce measures
Spread on the whole display, and against a fixed gap, which is wrong where there
is no bar.

### A tap on the words asks for the keyboard twice

Gooseberry asks for the on-screen keyboard again as your finger lifts from a
note's words.

**Why:** Qt asks as the finger lands, before it moves the cursor. Kadunce uses
the cursor's line to tell a tap from an app focusing the field, so a tap on
another line brought up no keyboard. By the second request, the cursor has
moved.

**We decided against** moving the cursor as the finger lands, because Qt would
lose scrolling, and against making Kadunce wait, a change that belongs in
Kadunce.

### The app icon keeps an icon theme's margin

The icon's tile keeps the margin that icon themes leave, 42 of 48 in Colloid.
It's then the same size as the apps beside it in a dock, a launcher or Search.

Rejected: the tile drawn to the icon's edges, chosen on 6 October, which reads
a size larger than every themed app next to it.
