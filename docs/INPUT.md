# Input

Every tap and key in Gooseberry, and what each one does.

| Task | Touch | Keyboard |
| --- | --- | --- |
| Capture a note | Hold Gooseberry, then tap New note | None yet |
| Put the note away | Tap its close button | `Esc` |
| Keep a note in a folder | Tap the folder's name | Tab to it, then Enter |
| Stick a note to a window | Tap the pin, or the window's name | Tab to it, then Enter |
| Start a folder | Tap New folder on the board | Tab to it, then Enter |
| Move a note | Hold a note on the board | None yet |
| Set a reminder | Tap Remind | Tab to it, then Enter |
| Make a checklist | Tap Checklist | Tab to it, then Enter |
| Plan the day | Tap a day in the strip | Tab to it, then Enter |
| Open the board | Tap Gooseberry, or hold it and tap All notes | None yet |
| Open a note | Tap the note on the board | Tab to it, then Enter |
| Open a note as a Card | Tap Open as Card on the card | Tab to it, then Enter |
| Tuck a note away | Tap Tuck away on the note | Tab to it, then Enter |
| Bring a note back | Tap Tucked away on the board, then the note | Tab to each, then Enter |
| Remove a note | Tap the note on the board, then More, then Remove | Tab to each, then Enter |
| Find a note | Type in Find or start a note on the board | The same |
| Bring up a window's notes | Tap the window's notes dot | None yet |
| Move a note over a window | Drag it | None yet |
| Copy words from a note | Hold a word | `Ctrl+C` |
| Resize a note over a window | Drag its bottom corner, on the side toward the window's middle | None yet |

`Tab` moves through a window's controls and `Shift+Tab` moves back. A line shows
around the control you're on, and Enter presses it. On the board, a note you move to
scrolls into view. While you write in a note, `Tab` types a tab, so use `Shift+Tab`
to reach the note's buttons.

A screen reader reads each note's title, its words and when it's due.

## Capture a note

| Input | What happens |
| --- | --- |
| Hold Gooseberry, then tap New note | The quick note opens in the middle of the screen, the size of the desktop's search, with the cursor in it. It saves from the first letter. |
| The same, in Kadunce's Spread | The card takes the center of Spread, between the cards on either side. A tap on those cards goes to Spread. |
| Tap New note on the board | The same, for a note in the folder the board is showing, or stuck to the window it's showing. From a search, the note goes in Inbox. |
| Tap + beside a window's dot, while its notes are up | The same, for a note stuck to that window. Only a desktop that draws this + has it (`DESKTOP.md` § Stuck notes on the bus). |

"Gooseberry" means its icon in the launcher or a search, or pinned to the panel
or dock. Holding it, or right-clicking it, opens a menu with New note and All
notes. A desktop's search can also show the quick note in its own window
(`DESKTOP.md`).

Kadunce is the card workspace, and Spread is its view of all your windows.
Neither is needed.

## Put the note away

| Input | What happens |
| --- | --- |
| Tap its close button | The card closes. The note is already saved, so nothing asks you to confirm. |
| Press `Esc` | The same. If a list is open on the note, the first `Esc` closes the list. On a note opened from Search's Notes, `Esc` goes back there. |
| Tap New note, or Shuffle's Notes button, while writing in the card | The same as the close button. |
| Tap New note, or Shuffle's Notes button, while working in another window | The card comes forward with the same note, ready to type. |
| Tap or type in another window | The card stays up, and typing goes to that window. |
| Tap the card | Typing goes to the note again. |
| In Spread, tap a card | The quick note closes with Spread, saved. |

- **With the on-screen keyboard up,** the card rises only as far as it must,
  then gets shorter, and what doesn't fit scrolls. It goes back when the
  keyboard closes.
- **The card moves at Plasma's animation speed.** With animations set to
  Instant, which Plasma also reports as reduced motion, it jumps to its place.
- **An empty quick note** leaves nothing behind. A saved note that you empty and
  close goes to the desktop's trash.

## On the note

| Input | What happens |
| --- | --- |
| Tap the color dot at the top left | The color list opens under it, in your order, with a + at the end. Tap a color to use it. |
| Tap the + at the end of the color list | A field of colors opens (§ Your own colors, below). |
| Tap Edit in the color list | You can reorder and remove colors (§ Your own colors, below). |
| Tap beside an open list | The list closes and the cursor goes back to the note. The tap does nothing else. |
| Tap an offer under the note | It does what your words asked for (§ Offers, below), and the offer goes. |
| Tap the checklist icon | The lines become a checklist. Tap again for plain text. |
| Tap the bell | Remind's times open in a short list. Once a reminder is set, the bell shows the time, with a cross to remove it. |
| Tap ⋯ (More) | Copy all, Pin, Tuck away and Remove (§ More, below). |
| Tap the grid | All notes: the board opens in its own window and the card closes. |
| Tap ‹ Notes, beside the color dot | Only on a note opened from Search's Notes. The card closes and Search's Notes comes back. `Esc` does the same. |

### Offers

The day words work in English and in the language the app is in.

| You write | The offer |
| --- | --- |
| A day of the week, or "tomorrow" | A reminder at 9 that morning |
| "tonight" | A reminder at 6 that evening. From 6 on, the next full hour that's at least an hour away, up to 11 PM. After 10 PM, nothing |
| Lines that start with `- ` | Make the lines a checklist |
| A `#word` | Keep the note in that folder, made if it's new. A period or comma after the word isn't part of the name. |
| A word the dictionary doesn't know, with the cursor in it | Up to three fixes, then Add to dictionary |

### Your own colors

- **Pick a color** in the field that + opens. It has every hue from left to
  right, light at the top and deep at the bottom. Drag the ring, and the note
  takes the color when you let go.
- **Surprise me** picks one from anywhere in the field.
- **Type a hex** in the box under the field. The note takes it once it has six
  digits.
- **Keep it** adds the note's color to the end of the list, for every note.
- **Edit** the list by dragging a color to move it, or tapping × to take it out,
  including the first five. Done ends the editing.

A new note takes the first color, or the desktop's accent if the list is empty.
A note keeps its color when you take that color out of the list.

### More

These appear once the note is saved.

- **Copy all** copies the whole note.
- **Pin** keeps the note in sight on the panel, or on the Actions Panel in
  Shuffle, where the panel supports it. It unpins any other note. On the pinned
  note, this is Unpin.
- **Tuck away** and **Remove** are described in their own sections below.

## Keep a note in a folder

The line under the note shows its folder's name, then a pin. A new note goes in
the workspace's folder, or Inbox if it has none. (A workspace is a Plasma
virtual desktop.)

| Input | What happens |
| --- | --- |
| Tap the folder's name | The folders open in a short list: the workspace's own first, then Inbox, then the rest, then New folder. The note's folder is ticked. |
| Tap a folder | The note moves there at once, and the cursor goes back to the note. |
| Type a name in New folder, then press Enter | The folder is made and the note moves into it. If the name can't be used, the list says why. |

## Stick a note to a window

A new note is stuck to nothing until you choose a window. A note started from a
window's notes is already stuck to that window. The note is also on the board,
under the window's name.

| Input | What happens |
| --- | --- |
| Tap the pin, or the window's name | The open windows show in a short list, the one in front first, then Not stuck to a window. The note's choice is ticked. |
| Tap a window | The note is stuck to it, and comes back with it when it opens again. Its folder doesn't change. The pin now shows the window's name. |
| Tap Not stuck to a window | The note is stuck to nothing. It stays in its folder. |

## Start a folder

| Input | What happens |
| --- | --- |
| Tap New folder on the board, at the end of its places | An empty folder named New folder appears, with the name ready to type over. Type a name and press Enter, or leave it. A second one is New folder 2. It stays until you remove it. |
| Tap Rename under a folder's name, type, then press Enter | The folder has the new name, and its notes stay in it. |
| Tap New notes on (the workspace) go here | Notes you write on this workspace go in this folder. Tap again for Inbox. |
| Tap Remove folder | The folder goes, and its notes move to Inbox. Undo, in the message that follows, puts them back. |

## Move a note

| Input | What happens |
| --- | --- |
| Hold a note on the board | It lifts and follows your finger or the pointer. Trash appears at the bottom. |
| Let go over a folder or Inbox | The note moves there. |
| Let go over Tucked away | The note is tucked away. |
| Let go over a day in the strip | The note is planned for that day, at the time it had or at 9 AM. If that time has passed today, it gets the next full hour. A day that has passed doesn't take the note. Undo restores the reminder it had. |
| Let go over Trash | The note goes to the desktop's trash. Undo brings it back. |
| Let go anywhere else | Nothing changes. |

## Set a reminder

| Input | What happens |
| --- | --- |
| Tap Remind | The times below open in a short list. |
| Tap one of the times | The note reminds you then, and is on the planner that day. Remind shows the time, with a cross to remove it. |
| Tap Next time this opens | The note reminds you the next time that document opens. It has no day, so it stays among the ideas. |
| Tap Pick a time, step the day, set the time, then the button | The note reminds you at the time you set (§ Pick a time, below). |
| Tap Remind on a note that has one | The times open again. A new choice replaces the old reminder. |

| Choice | When it reminds you | When it's offered |
| --- | --- | --- |
| Later today | At least two hours on, at a full hour | While that is before the evening |
| This evening | 7 PM | Until 6 PM |
| Tomorrow | 9 AM | Always |
| Next time this opens | When a window opens on the document | On a note that is, or was, stuck to a window |
| Pick a time | Any day and time | Always |

### Pick a time

Pick a time turns the list into a time picker.

1. Step the day with ‹ and ›. It can't go before today.
2. Set the hour, the minutes in quarters, and AM or PM if your clock uses it. On
   each box you can turn the mouse wheel, swipe up or down, use the small
   arrows, press the up and down keys, or type a number.
3. Or tap a usual time under the boxes: 9, Noon, 3 or 6.
4. Tap the button. It says what it will do, such as "Remind tomorrow at 10:15
   AM". If the time has passed, it asks for a later one.

The arrow at the top goes back to the list.

### When a reminder comes

A reminder is an ordinary desktop notification, shown once. It has the note's
first words, the time, and the note's window or folder. It goes away like any
other notification and stays in the desktop's history.

| Input | What happens |
| --- | --- |
| Tap the reminder | The note opens on the quick note. |
| Tap Done on it | The note is marked done on the planner. |
| Tap In 10 minutes on it | The note reminds you once more in ten minutes. |

A reminder that comes due while the computer sleeps, or while Gooseberry isn't
running, shows when it wakes or starts. If nothing on the desktop shows
notifications, reminders wait until something does.

## Make a checklist

| Input | What happens |
| --- | --- |
| Tap Checklist | Each line gets a box. If there is more than one line, the first stays above them as the heading. An empty note starts with one item. |
| Tap an item's box | The item is ticked and struck through where it is. Tap again to untick it. |
| Press Enter in an item | A new item starts below it. |
| Press Backspace in an empty item | The item goes, and the cursor goes to the line above. |
| Press the up key in the first item | A heading line is added above it, if there is none. |
| Tap Checklist again | The list is plain text again, with nothing lost. |

On the board, a checklist shows its heading, then its items in one line, with
ticked ones struck through.

## Plan the day

Today on the board is the planner: today's notes with a time, then the coming
days that have any. Notes with no date are beside it, as ideas.

| Input | What happens |
| --- | --- |
| Tap a day in the strip | The planner shows that day, then the days after it that have notes. Days with notes have a dot, except the one you're on. |
| Tap a row | The note opens on the quick note. |
| Tap the tick at the end of a row | The note is marked done. Done replaces its time, and its words are struck through. Tap again to undo it. |

The next note due today stands out. The board always opens on today.

## Open the board

| Input | What happens |
| --- | --- |
| Tap Gooseberry, or hold it and tap All notes | The board opens on Today in an ordinary window. |
| Tap All notes on the card | The card closes, and the board opens on the place that note is in. |

The board's window has one bar along the top, with its icon, the search field,
Minimize, Maximize and Close.

| Input | What happens |
| --- | --- |
| Drag the bar | The window moves. |
| Tap the bar twice | The window is maximized, or goes back to its size. |
| Tap the icon, or right-click the bar | The window's menu opens (on Wayland). |
| Drag an edge or a corner | The window is resized. |

## Open a note

| Input | What happens |
| --- | --- |
| Tap the note on the board | The note opens on the quick note, to read and change. If it's open as a Card, that window comes forward instead. |

## Open a note as a Card

A Card is an ordinary window with one note in it. The desktop places it like any
window.

| Input | What happens |
| --- | --- |
| Tap Open as Card on the card | It's beside Close. The quick note closes, and the note opens in a window named after its first line, with the same controls. An empty note is discarded if you close the Card before writing in it. |
| Tap Back to quick note | At the Card's top right. The Card closes, and the note opens on the quick note. |
| Drag the Card's top strip | The window moves. Tap the strip twice for full screen and back. |
| Use the other buttons on the strip | The color dot is at the top left. At the top right, after Back to quick note, are Minimize, Full screen (then Restore size) and Close. |
| Drag an edge | The window is resized. |
| Tap All notes on the Card | The board opens on Today, and the Card stays open. |
| Press `Esc` | An open list closes. `Esc` never closes the Card. |
| Close the Card's window | The window goes and the note is saved. Tuck away and Remove, under More, close it too. |

## Tuck a note away

| Input | What happens |
| --- | --- |
| Tap Tuck away on the note | The note leaves view and waits under Tucked away on the board. Bring back, in the message that follows, undoes it. |
| Tap More on the card, then Tuck away | The same, for the note on the card. |

## Bring a note back

| Input | What happens |
| --- | --- |
| Tap Tucked away on the board, then the note | The note goes back to its folder. |

## Remove a note

| Input | What happens |
| --- | --- |
| Tap the note on the board, then More, then Remove | The note goes to the desktop's trash. Undo, in the message that follows, brings it back. |
| Tap More on the card, then Remove | The same, for the note you're writing. |

## Find a note

| Input | What happens |
| --- | --- |
| Type in Find or start a note on the board | The board shows every note with those words, or in a folder or stuck to a window of that name, including tucked-away notes. Clear the search to go back to the place you were in. |
| Press `Enter` in Find or start a note, with words no note has | A quick note starts in Inbox with those words. |

## Bring up a window's notes

A dot is there while you use a window that has notes. Where it is depends on the
desktop:

- **With Tettegouche:** in its panel. In Shuffle that's the quick note island in
  the Actions Panel.
- **On a plain Plasma desktop:** over the window, where the top note goes.
- **With Kadunce alone:** there's no dot. Open the notes from Spread (below).

| Input | What happens |
| --- | --- |
| Tap the window's notes dot | The window's notes come up over it, each where you last left it. New ones start at the top right, the newest on top. |
| Tap the window's notes dot again | The notes go away. |
| Tap the minimize corner at a note's top right | Only where the dot is over the window. The corner shows on a note you're pointing at or typing on. The notes fold back into the dot. |
| Tap a note | You type on it there. The on-screen keyboard comes up on a touchscreen. It saves as the quick note does. |
| Tap a box on a checklist note | The line is ticked or unticked, and saved at once. Tap the words to edit them. |
| Tap the dark corner at a note's top right | It shows on a note you're pointing at or typing on. The note opens as a Card. |
| Press `Esc` | The typing ends and the notes stay up. |
| Tap or click the window around the notes, or go to another window | The typing ends, and the notes stay up so you can select and copy beside them. |

**In Kadunce's Spread**, a note you placed on a window is in the same place on
its card. It's faint while the notes are put away. Notes you never placed make a
small stack at the card's bottom right.

| Input | What happens |
| --- | --- |
| Tap a note on a card | The card opens with its notes up, and that note ready to type on. |
| Tap a stack | The card opens with its notes up. |
| Hold a note and carry it to another card | The note is stuck to that window instead. |

## Move a note over a window

| Input | What happens |
| --- | --- |
| Drag it | It stays where you let go, in proportion when the window is resized. With a mouse, drag it by its edge or the space under its words. |

## Copy words from a note

This works on a plain-text quick note and on notes over a window. On a checklist
in the quick note, Copy doesn't show.

| Input | What happens |
| --- | --- |
| Hold a word | It's selected: everything between two spaces, so a code or a command comes whole. Copy shows. |
| Slide on without lifting | The selection takes in each word your finger passes. The note doesn't move or scroll meanwhile. |
| Drag across words with a mouse or touchpad | They're selected. |
| Tap Copy, or press `Ctrl+C` | The words are on the clipboard. On a note over a window, Copy says Copied for a moment. |
| Right-click a note over a window | Copy all and Select all show on it, on checklists too. The quick note has the desktop's usual right-click menu. |
| Tap a note over a window with words selected | The selection clears. The next tap types on the note. |
| Tap or click the window under the notes | The selection clears, and typing goes to the window again. |

## Resize a note over a window

| Input | What happens |
| --- | --- |
| Drag its bottom corner, on the side toward the window's middle | The note changes size, from 120 × 80 px up to the size of the window. It keeps that size the next time, on any window. That corner is at the bottom right, or at the bottom left for a note in the right half of its window, if there's room to grow. |

## Scroll with a mouse wheel

| Input | What happens |
| --- | --- |
| Turn the wheel over the quick-note card's page | Each notch moves 80 pixels at Plasma's usual three lines a notch, and further if you set more lines in Plasma. |
| Turn the wheel over a long note on the screen | Each notch moves 80 pixels. |
| Turn the wheel over the row of places along the board's top | Each notch moves the row along 160 pixels. |
