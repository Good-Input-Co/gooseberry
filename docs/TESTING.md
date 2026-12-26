# Testing

What the automated tests cover, and what to check by hand after installing.

## Running the tests

```bash
tests/verify.sh
```

This runs every check:

1. `tests/verify-public.py`: public text is fit to publish, and the controls
   table in `INPUT.md` matches its sections.
2. `tests/verify-plain-text.py`: on-screen text can't be read as formatting, and
   headings have a name for screen readers.
3. `tests/verify-mouse.py`: no wheel or drag is handled for a mouse alone, because
   Wayland often reports a mouse as a touchpad.
4. `tools/messages.py`: every on-screen word can be translated. It needs
   `gettext`.
5. The build, then every test.

The packages the build needs are in the README, under Install. After one full
run you can run a single test:

```bash
ctest --test-dir build -R tst_store --output-on-failure
```

- **Your notes are safe.** Each test makes a temporary home with separate notes,
  settings and trash. It doesn't connect to your desktop session
  (`tests/TestHome.h`).
- **Pictures:** set `GOOSEBERRY_SCREENSHOTS` to a folder, and `tst_screens`
  saves a picture of each screen there to check by eye.

## Automated

| Test | What it covers |
| --- | --- |
| `tst_note` | A note's header is read and written as [FORMAT.md](FORMAT.md) says |
| `tst_store` | Notes and folders are saved, moved, removed and brought back correctly, also when another program edits them |
| `tst_keep` | Notes survive a crash and a sign-out, and the color list is kept |
| `tst_planner` | Reminders, done notes, checklists and the planner's days |
| `tst_stuck` | Which windows have notes, how a window is matched, and each note's place and size |
| `tst_stuck_requests` | A new note started for a window names that window to every listener, even though opening the card reads the window list again |
| `tst_product` | The app is called Notes where Shuffle's Bottom Surface folder exists and Gooseberry elsewhere. The notes folder is always `Gooseberry` |
| `tst_reminders_bus` | Reminders as desktop notifications |
| `tst_quicknote_bus` | The quick note's D-Bus interface, used by a client with none of Gooseberry's code |
| `tst_spread` | The quick note in Kadunce's Spread, against a stand-in Kadunce |
| `tst_screens` | The quick note, the board, a Card and notes over a window, used by touch, mouse and keyboard |
| `tst_placeholder_kde` | One check from `tst_screens`, again in KDE's own style: hints are drawn in the note's ink |
| `tst_glyphs_drawn` | Icons are drawn in the note's ink on every color. It runs only where Xvfb is installed |
| `tst_install` | An install puts `notes.json` in place, the autostart entry's name differs from the launcher's, and `uninstall.sh` removes both |

The two bus tests and `tst_spread` use the real Gooseberry or its real screens
on a private bus.

### More about the larger tests

**`tst_note`**

- Keys from a newer version survive an edit, and a newer note isn't changed.
- Another program's front matter, a note that opens with a rule, and a header
  that is never closed are kept as text.
- Windows line endings and a byte-order mark are read.
- Version 1 notes are read and written again as version 2.

**`tst_store`**

- The first letter saves at once, and later typing at each pause. Empty notes
  leave no file.
- Folders are made, renamed, removed and undone, with their notes, drawings and
  workspace.
- A move, resize, color or tuck made while typing waits isn't lost.
- Another device's edit is kept as a separate note. A file caught half written
  never replaces an open note's words.
- A version 1 folder is updated. A newer one is left alone.

**`tst_keep`**

- A second copy of the test is ended after one letter, mid-sentence, after a
  pause, and by a sign-out.
- After a pause or a sign-out, the whole note is there. After a crash
  mid-sentence, it's there up to the last save.
- The color list keeps its order and its limit, and an empty list falls back to
  the accent.

**`tst_planner`**

- A reminder is recorded before it's shown, comes within a second of its time,
  and never comes twice.
- "Next time this opens" works only for that document in that app, once.
- A reminder shown while typing waits isn't lost when the typing is saved.

**`tst_reminders_bus`**

- With nothing to show notifications, a reminder waits, unrecorded.
- Done marks the note done, and In 10 minutes sets a new reminder.
- After a restart, nothing is shown again.

**`tst_quicknote_bus`**

- Each change is on disk when the call returns, and values that aren't valid
  return an error.
- `Changed`, `BoardShown` and `PinnedChanged` arrive when they should.
- `Find`, `Edit`, `OpenOnCard`, `Read` and `Create` do what
  [DESKTOP.md](DESKTOP.md) says, and `Create` leaves an open note alone.
- Every tool in `notes.json` names a real call, with its arguments in order.
- The stuck-notes interface responds correctly when the desktop reports no
  windows.

**`tst_spread`**

- Without Kadunce, with another protocol version, or outside Spread, the card
  asks for nothing.
- In Spread, it asks for the center, uses the place it's given, and gives it
  back once.
- All notes opens the board's window and closes the card.

**`tst_screens`**

- **The quick note:** its place and size, the on-screen keyboard, closing, and
  going back to Search.
- **Its controls:** colors, folders, windows, reminders, checklists, offers and
  spelling.
- **Notes over a window:** typing, copying, moving and resizing. It also covers
  the folded dot, which the program no longer shows.
- **The board:** places, folders, dragging, search and the planner.
- **A note as a Card:** its colors and its window buttons.

It checks these measurements:

| What | Value |
| --- | --- |
| Quick note | 840 × 704 px, smaller on a small screen |
| Column of words | 680 px wide at most, centered |
| Bottom line | 44 px high |
| Visible buttons on the quick note | At least 44 px |
| Gap below Shuffle's Context Bar | 10 px |

## By hand

Run these after installing, on a touchscreen. Then use it for a week. No note
should be lost, and capturing one should be quick enough that you never write it
somewhere else.

### Capture and save

| Do | You should see |
| --- | --- |
| 1. Over a document, hold Gooseberry and tap New note | The card in the middle of the screen, above the on-screen keyboard, with the cursor in it. You can reach every control |
| 2. Tap the pin | The document is first in the list, and Not stuck to a window is ticked |
| 3. Tap Gooseberry's icon | The board, as an ordinary window |
| 4. Type one letter in a new note and close the card | The note is on the board, under Today |
| 5. Write a note, and choose a color and a folder | The note on the board in that color, in that folder |
| 6. Write a note, pause a moment, and run `pkill -9 gooseberry` in a terminal. Open Gooseberry again | The whole note is on the board |
| 7. Write a note and sign out without closing the card. Sign in | The note is on the board. New note opens the card at once |
| 8. Tuck a note away | It's only under Tucked away |
| 9. Tap it there | It's back where it was |
| 10. Remove a note | It's in the desktop's trash, which can restore it |
| 11. On the card, tap All notes | The card closes and the board opens in a window with one bar along the top |
| 12. Tap a note on the board | The card opens on that note |
| 13. Open `~/Documents/Gooseberry` in a file manager | One Markdown file for each note, readable in any editor |

On an account that has never used Gooseberry:

| Do | You should see |
| --- | --- |
| 1. Start Gooseberry | One note in Inbox, stuck to nothing: "Welcome to Notes" in Shuffle, "Welcome to Gooseberry" elsewhere |
| 2. Open it | Offers for a reminder tomorrow and Keep in Ideas |
| 3. Remove it, end Gooseberry and start it again | It doesn't come back |

An account that already has notes never shows it.

### In Kadunce

Only a real session shows whether Kadunce and the card move together. You need
Kadunce installed and set up.

| Do | You should see |
| --- | --- |
| 1. Open Spread, hold Gooseberry and tap New note | The card in the center, with the cards on either side moved to make room. It stays above the on-screen keyboard |
| 2. Tap a card beside it | Spread responds, not the note |
| 3. Open the card in Spread again, write a word and tap All notes | The card closes, and the board opens as a window like any other |
| 4. Open the card in Spread and close it | Spread is as it was |
| 5. Open the card in Spread, then open Search | The card closes with its note saved, and Search takes the center |
| 6. Over an Active card, tap New note, then All notes | The card closes and the board opens like any window there |
| 7. Without Kadunce running, repeat steps 1 and 3 | The same as in § Capture and save |

### Reminders and checklists

Every reminder should come on time, and none twice.

| Do | You should see |
| --- | --- |
| 1. Write a note and tap Remind | Times that suit the hour of the day |
| 2. Tap one | Remind shows the time. The note is on the planner, today or on its day |
| 3. Set a reminder two minutes ahead with Pick a time, and go back to work | A notification on the minute, with the note's first words, the time, and its window or folder. It goes away and stays in the history |
| 4. Tap a reminder | The note opens on the card |
| 5. Tap Done on another | The note is Done on the planner, struck through |
| 6. Tap In 10 minutes on a third | It comes back once, ten minutes later |
| 7. Set a reminder a few minutes ahead and sign out before it's due. Sign in after | It's shown once, at sign-in. Restarting Gooseberry shows nothing again |
| 8. Set a reminder a few minutes ahead and let the computer sleep past it | It's shown once, within half a minute of waking |
| 9. Over a document, write a note, tap the pin and choose the document. Tap Remind, then Next time this opens. Close the document and open it again | The reminder comes then, once |
| 10. Make a checklist from a few lines. Tick an item, add one with Enter, remove one with Backspace | The board shows the heading and items, with the ticked one struck through |
| 11. On the board's Today, tick a planned note and untick it | It's marked done, then not |
| 12. Tap another day in the strip, then a row | The day's notes, then the note |
| 13. Open a note that has a reminder in a text editor | `remind`, `reminded` and `done` are easy to read, and a checklist is `- [ ]` and `- [x]` lines |

### Spelling

| Do | You should see |
| --- | --- |
| 1. Type "Pick up thier keys" | No line under "thier" while you type it, and a red one after the space |
| 2. Tap in "thier" | "their" and other fixes under the note, then Add to dictionary |
| 3. Tap "their" | The word is replaced, the line is gone, and the cursor is after it |
| 4. Type a made-up word, tap in it, and tap Add to dictionary | The line goes, and Kate doesn't mark the word either |
| 5. Misspell a checklist item and tap in it | The line, and fixes under the note |
| 6. Look at a note over a window without typing on it | No lines |
| 7. Tap it, misspell a word, tap in that word and tap a fix | The fixes along the note's foot. The one you tap is saved |
| 8. Type `SHUF-QRTX-7HJK-WBNV-23MP`, `qrtx-hjkm-wbnv` and `NASA` | No lines |
| 9. Misspell a word beside them | Only that word has a line, and its letters keep the note's ink |

### Folders

| Do | You should see |
| --- | --- |
| 1. On the board, tap New folder, type a name and press Enter | An empty folder, still there after Gooseberry restarts |
| 2. Under the folder's name, tap New notes on (this workspace) go here. Tap New note | The card names that folder. The note is stuck to nothing |
| 3. Tap the pin and choose a document. Write a line | The note is in the folder, and under the document's window on the board |
| 4. Tap the pin and choose another window, then Not stuck to a window | The folder never changes |
| 5. With a finger, hold a note on the board until it lifts, and drop it on a folder | It moves, and the board doesn't scroll |
| 6. Drop a note on Trash and tap Undo | It comes back |
| 7. Drop a note on tomorrow in Today's strip | It's planned for tomorrow |
| 8. Rename a folder, then remove it | Its notes are in Inbox. Undo restores the folder and its notes |
| 9. In a file manager, make a folder in `~/Documents/Gooseberry` and move a note's file into it | The board shows both within moments |

Only if you have a version 1 notes folder ([FORMAT.md](FORMAT.md) § Updating a
version 1 folder): before you update Gooseberry, note which projects the board
shows. Afterwards each one is a folder with the same notes, on the board and on
disk. Notes that were on a window are under Stuck to windows.

### Notes on windows

These need something that draws the dot, such as Shuffle's Actions Panel, and
Kadunce for Spread. First open a document in an app, write a quick note, tap the
pin and choose that document.

| Do | You should see |
| --- | --- |
| 1. Use the document's window | A dot in the note's color, on the quick note island |
| 2. Stick a second note to it | The count 2, in the newer note's color |
| 3. Tap the dot | The notes over the window, at its top right, the newest on top |
| 4. Move a note, then tap the dot twice | The notes go away and come back, with the note where you left it |
| 5. Hold a word, slide on to the next line, tap Copy, and paste into the window | The words arrive |
| 6. Drag across a note's words with a touchpad, press `Ctrl+C`, and paste into the window | The same. Both ways also work on the quick note |
| 7. Drag a note's bottom corner to resize it. Put the notes away and bring them back | It keeps its size |
| 8. Resize the window | Each note keeps its place in proportion |
| 9. Move the window with the notes up | They follow it |
| 10. Tap a note and type | You type on it there, and no card opens |
| 11. Tap the window around the notes | The window gets the tap, the typing ends, and the notes stay up |
| 12. Bring another window to the front, then return | The notes aren't over the other window, and are open again on this one |
| 13. Check the board | The words you typed are there |
| 14. Tap the dot | The notes go away until you tap it again |

In Spread:

| Do | You should see |
| --- | --- |
| 1. Open Spread | Notes you moved are in the same place on their card, scaled with it, and faint while they're put away. The others make a stack at the card's bottom right with a count, the same size on every card |
| 2. Put a note at a window's top left. Open and close Spread slowly | The note moves with the window as one picture, and never starts from the corner |
| 3. Tap a note on a card and type | The card opens with that note ready to type on the window. Nothing opens over the card |
| 4. Tap a stack | The card opens with its notes up |
| 5. Hold a note and carry it to another card | It's stuck to that window, on the board too |
| 6. In a web browser that draws its own top bar, stick a note, open Spread and tap its stack. Tap the page | The notes come up over the window and stay up after the tap |
| 7. Tuck a note away on the board, or unstick it | The dot and the stack count down, and go when no note is left |
