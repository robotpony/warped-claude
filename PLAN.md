# Plan

Goal: Bruce's commands, skills and hooks install on any machine as Claude Code plugins from one repo, and `~/.claude` holds only Claude Code's own state plus symlinks to the global rules, so a re-clone or a lost `settings.json` can't take anything down with it. (Bruce, 2026-12-13)

## Path

1. The layout is decided (Phase 1).
2. The repo is restructured here, and installs cleanly on this machine alongside the old `~/.claude` repo (Phase 2).
3. The cut-over: `~/.claude` stops being a git repo, the plugins and symlinks replace it, and the other machine follows (Phase 3).

## Non-goals

- Tracking `settings.json`. It stays per machine; the repo keeps an example copy only. (Bruce, 2026-12-13)
- Publishing the plugins for other people. The marketplace is for Bruce's machines, though nothing stops it being shared later.

## How to read this plan

Each phase opens with its goal and when it's done, then its items. Each item is one line pointing to where its detail lives. The commander proposes the next phase's goal for Bruce to decide.

## Phase 1 · Decide the layout

Goal: Bruce agrees how the plugins are split, where the global rules live, and what happens to the repo and its history. (Bruce, 2026-12-13)
Done when: the questions in `docs/design/layout.md` are answered and recorded. Done 2026-12-13.

- [x] Answer the layout round: all as recommended (Bruce, 2026-12-13) (`docs/design/layout.md` › Questions)

## Phase 2 · Build it here

Goal: the new layout works on this machine before anything in `~/.claude` changes. (Bruce, 2026-12-13) Work is on the `plugins` branch (`docs/design/layout.md` › Branch).
Done when: `claude plugin marketplace add` on this folder installs every plugin, each command and skill loads under its expected name, and the commit hook refuses a Claude trailer.

- [x] Decide the commander skill's split: `install` and `lead` (Bruce, 2026-12-13) (`docs/design/layout.md` › Skill names)
- [x] Restructure into plugins, splitting commander into `install` and `lead` (`docs/design/layout.md` › Proposed layout)
- [x] Move the global rules into `home/`
- [x] Write `install.sh` to add the marketplace, install the plugins and symlink `home/`
- [x] Write `migrate.sh` to move the old `~/.claude` repo aside on a machine that has it (`docs/design/layout.md` › Cut-over) (`docs/design/layout.md` › Global rules)
- [x] Update references to old paths in this repo (`docs/design/layout.md` › Paths that change)
- [x] Install the plugins on this machine and check names and the hook in a new session (Bruce, 2026-12-13: commands look good)
- [ ] Point projects' `CLAUDE.md` › Sessions at `commander:lead`, with the hook-copy sync (`docs/design/layout.md` › Paths that change)

## Phase 3 · Cut over

Goal: this machine and the other one run from the plugins, and `~/.claude` is no longer a repo.
Done when: both machines list the plugins as enabled, and `~/.claude` has no `.git`.

- [x] Cut over this machine with `migrate.sh --apply` (2026-12-13; old repo in `~/.claude-repo-2026-12-13/`) (`docs/design/layout.md` › Cut-over)
- [ ] Cut over the other machine with `migrate.sh`, from a clone of the `plugins` branch
- [ ] Merge `plugins` into `main` once no machine has the old layout (a pull in an old `~/.claude` would move its commands away) (`docs/design/layout.md` › Cut-over)

## Phase 4 · Smoother setup

Goal: one command sets up, checks or repairs any machine, and editing a plugin here behaves as the README says. (Bruce, 2026-12-13)
Done when: the six items below are in `install.sh` and the README, each tested, with `--check` passing on this machine.

- [x] Find out whether plugin edits here load live or need `claude plugin update`, and fix the README to match: live, at the next session or `/reload-plugins` (tested 2026-12-13)
- [x] `install.sh` hands off to `migrate.sh` when it finds the old layout
- [x] `install.sh --check`: plugins, links, hook, stale settings entries, cache against repo
- [x] `install.sh --settings`: merge the example's attribution, denies and plugins into `settings.json`, never overwriting the rest
- [x] `install.sh --with-space-command`: add that marketplace and plugin
- [x] `install.sh --remove`: take out the links and the plugins

## Future

- Copy the commit hook source out to the 17 project copies; Bruce thinks the other machine did it (`TODO.md`)
