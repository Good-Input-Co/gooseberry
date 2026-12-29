# Working on Gooseberry

The rules for anyone who changes this repository, person or assistant.

## Before you start

1. Read this page and `docs/CONCEPT.md`.
2. Open only the other pages your change touches. `docs/README.md` lists them.
3. Look in `docs/DECISIONS.md` before you propose an approach. It may have been
   turned down already. `docs/LIMITATIONS.md` lists what Gooseberry doesn't do
   yet and what it won't do.
4. For anything a person sees, read the shared visual language first:
   [Itasca](https://github.com/Good-Input-Co/kadunce/blob/main/docs/ITASCA-VISUAL-LANGUAGE.md),
   in the Kadunce repository.

If you have the private Shuffle checkout beside this one, also read
`../shuffle/docs/suite/CURRENT_STATE.md` for what works today and
`../shuffle/docs/suite/SWARM.md` for work in hand. The order of work is on the
board linked from `../shuffle/AGENTS.md`. Without that checkout, say that the
plan wasn't available. Don't invent an order.

## Rules for every Good Input repository

- Get the maintainer's agreement on behavior and looks before you build. Open an
  issue with your evidence, limits and alternatives. For anything people see,
  include a picture. Don't build a proposal that hasn't been agreed.
- Change only what was asked for. Report anything else you find.
- Nothing merges until the maintainer has accepted it on their own PC, even when
  every test passes. If it can't be seen there, say so, say how you tried it, and
  wait for a yes.
- If these pages don't answer a question, ask the maintainer. Don't guess.
- One person or assistant changes the code in a repository at a time. Anyone
  else only reviews, or works on different files.
- Reproduce a bug before you fix it, and measure what causes it.
- Never depend on Shuffle's private features. Gooseberry must work on any KDE
  Plasma desktop. Anything that Kadunce, Tettegouche or Shuffle adds turns on
  only when they're present, and Gooseberry looks for them while it runs.

## Rules for Gooseberry

This program holds what people wrote, so:

- Save a note as it's written. Put no step between writing and saving.
- Never delete a note outright. A removed note goes to the desktop's trash.
- Never move or resize a window. Window positions belong to the window manager.
  Gooseberry may ask Kadunce for room or a place.
- Use only what Kadunce's and Tettegouche's own documents offer. If you need
  more, add it to `docs/DESKTOP.md` § Needs, so that project can take it up in
  the open.
- Don't build on an assumption about how notes and cards work together. Get the
  maintainer's agreement first.
- Never let a test read or change a real person's notes, settings or session.

## Building and trying it

The packages you need are in the README, under Install.

```bash
tests/verify.sh
GOOSEBERRY_FOLDER=/tmp/gooseberry-notes build/bin/gooseberry
```

- `tests/verify.sh` runs every check and leaves the program in `build/`.
- `GOOSEBERRY_FOLDER` keeps a trial away from your real notes. The color list is
  still your real one, in `~/.config/gooseberry`.
- End a Gooseberry that is already running first. A second start only calls up
  the running one.

`docs/TESTING.md` says what each test covers and what to check by hand.

## Writing

- Put a decision in `docs/DECISIONS.md`: the rule, why, and what was turned
  down.
- `docs/LIMITATIONS.md` says only what Gooseberry doesn't do yet and won't do.
  Plans are kept privately.
- Keep public text fit to publish: no one named by an initial, and no path into
  a real home folder. `tests/verify-public.py` checks this.
- Code comments explain what the code does and why, and nothing else.

## Git history

- Commits carry no AI assistant as author or committer, and no credit lines for
  one. The `Commit credit` check enforces it.
- Work freely on your own branch, and commit as you go.
- Before you open or merge a pull request, clean up the branch. Its history
  should show product or engineering changes, not your debugging.
- Keep commits that stand for separate behavior, architecture, migration or
  design decisions. Squash failed attempts, test repairs, typo fixes, CI retries
  and forgotten files into the commit they belong to.
- Aim for one to three meaningful commits per pull request. Don't combine
  unrelated changes to get there.
- Clean up the branch before anyone installs or tests it, so that what they test
  is what gets merged. Don't rewrite it after that.
- Never rewrite history that is already on `main`.

## Checks

Run `tests/verify.sh` for every change.
