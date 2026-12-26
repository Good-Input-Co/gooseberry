# Concept

Who Gooseberry is for, what it does, and the rules every change must keep.

## The person

Robin works on a Linux tablet, mostly by touch and sometimes with a keyboard.
Ideas, reminders and half-plans arrive in the middle of other work: a bug
noticed while reading code, a question for someone, a grocery item, a wallpaper
idea.

Robin has tried the notes apps Linux offers. Each wants a notebook chosen, a
title typed or a file saved before the thought is kept. None knows what Robin
was doing when the thought arrived. By the time the app is ready, the idea has
gone.

Test every decision against that moment first: Robin, mid-task, with a thought
that will not last ten seconds.

## What it is

There is one set of notes, and four ways to use it.

1. **Capture.** One tap opens a card in the middle of the screen, with the
   cursor already in it.
   - It saves as Robin writes.
   - The note goes in the workspace's folder and is stuck to nothing. (A
     workspace is a Plasma virtual desktop.) Robin can change either.
   - The card stays up while Robin reads, selects and copies in other windows.
2. **Notes on windows.** A window with notes can show a dot, with a count when
   there are several. A tap brings the notes up where Robin left them, and
   another tap puts them away. They stay open while Robin works beside them.
   Part of the desktop has to draw the dot ([DESKTOP.md](DESKTOP.md) § Stuck
   notes on the bus).
3. **The board.** Every note in one window: Today, Inbox, each folder, the
   windows that have notes, and Tucked away. Robin holds a note to lift it and
   drops it on a folder.
4. **The planner.** A note with a time goes on the planner and reminds Robin
   when it's due. A note without one is an idea and needs no date.

## A note

- **What it holds:** typed text, or a checklist.
- **A color,** for Robin's own sorting. Gooseberry does nothing with it.
- **One folder:** Inbox, unless Robin or the workspace says otherwise.
  Gooseberry fills it in, so there is nothing to answer first.
- **One window or document** it's stuck to, or none. The note's file keeps that
  name.
- **A reminder,** if Robin wants one: a time, or "next time this opens".
- **No title.** The first words are the title.

## Rules

- **Nothing before the note.** No title, folder, notebook or save comes between
  the tap and the writing.
- **Keep every note.** A note is saved as it's written, and survives a crash or
  a restart. Removing one sends it to the desktop's trash.
- **Take no room unasked.** A note takes screen space only when Robin asks for
  it, and putting it away costs no extra tap. A tucked-away note stays on the
  board, where Robin can find it.
- **Keep the work in front.** Gooseberry never covers Robin's work with anything
  that has to be closed.
- **Big enough to touch.** 44 px touch targets, room to type, and every action
  reachable by touch alone.
- **Plain words.** Folder, Stuck to, Tuck away, Remind. No jargon in the
  interface.

## What Gooseberry relies on

| Need | What it uses | Notes |
| --- | --- | --- |
| Keeping notes | A folder of plain Markdown files | Other apps, the file index and folder sync can read them |
| Reminders | The desktop's standard notifications | Works with whatever shows notifications on that desktop |
| Spelling | Sonnet, KDE's spell checker, with a Hunspell dictionary | The same language and added words as every KDE app. Without a dictionary, nothing is marked |
| The window in front and the workspace's name | Plasma's window list | Works with or without Kadunce, the card workspace. From Kadunce, Gooseberry reads only whether its window overview, Spread, is showing |
| Showing up in search | Tettegouche, where installed | [DESKTOP.md](DESKTOP.md) § Tettegouche: notes in Search |
| The assistant | Split Rock, where installed and set up | Optional. Gooseberry offers it a tool ([DESKTOP.md](DESKTOP.md) § Split Rock) |

## Risks

- **Finding the document again.** A window's id lasts only while the window is
  open, so notes come back by the document's name. A renamed document leaves its
  notes under the old name, on the board and in their folder. Notes that are up
  over the window are the exception: they follow it to whatever it shows next,
  such as a browser's next page.
- **The dot.** It needs something on the desktop to draw it. Without that, a
  window's notes are only on the board and, with Kadunce, in Spread.
- **Habit.** People stop using a notes app that loses something or asks too many
  questions. How fast the cursor appears matters more than polish.
