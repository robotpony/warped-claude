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
- [x] Cut over the other machine (Bruce, 2026-12-13: `--check` passed)
- [x] Merge `plugins` into `main` (2026-12-13, with main's Space Command README section folded in) (`docs/design/layout.md` › Cut-over)

## Phase 4 · Smoother setup

Goal: one command sets up, checks or repairs any machine, and editing a plugin here behaves as the README says. (Bruce, 2026-12-13)
Done when: the six items below are in `install.sh` and the README, each tested, with `--check` passing on this machine.

- [x] Find out whether plugin edits here load live or need `claude plugin update`, and fix the README to match: live, at the next session or `/reload-plugins` (tested 2026-12-13)
- [x] `install.sh` hands off to `migrate.sh` when it finds the old layout
- [x] `install.sh --check`: plugins, links, hook, stale settings entries, cache against repo
- [x] `install.sh --settings`: merge the example's attribution, denies and plugins into `settings.json`, never overwriting the rest
- [x] `install.sh --with-space-command`: add that marketplace and plugin
- [x] `install.sh --remove`: take out the links and the plugins

## Phase 5 · Product management plugin

Goal: a `product` plugin with clear artifacts for product work (brief, PRD, decisions, roadmap, status, review and more), in Bruce's own take from his roles, not any one company's process. (Bruce, 2026-12-13)
Done when: the starting set of skills is drafted, Bruce has marked them up, and each produces its artifact in a test run.

- [x] Answer the first round: all as recommended, `docs/product/` as a default users can change (Bruce, 2026-12-13)
- [x] Bruce's interview round (2026-12-13) (`docs/design/product.md` › Interview)
- [x] Make the `product` plugin and move `product-writing` into it from mx
- [x] Draft `/product:lead` and the starting six: brief, PRD, decision record, roadmap, status update, review (`docs/design/product.md` › Proposed artifacts)
- [ ] Bruce marks up the drafts, starting with `lead` (he's editing it); test each on a real project
- [x] Round 3 changes: PRD soft limit, `Product docs:` line, saved status history, roadmap refresh per sprint or status cycle (`docs/design/product.md` › Questions, round 3)
- [x] Second pass: research summary and metrics review
- [x] Round 4: brief size scored down past two pages, status offers a roadmap refresh, third pass with release plan and retrospective (`docs/design/product.md` › Questions, round 4)
- [x] Rounds 5 and 6: strategy skill, four risks in the brief, opportunity tree and assumption tests in research, bets and the circuit breaker in decision, hill charts in status (`docs/design/product.md` › Questions, rounds 5 and 6)
- [x] Release notes and launch: `/product:launch`, after the release plan (Bruce, 2026-12-13)
- [x] Round 7: the roadmap's Now is the current bet when bets are in use; cycle and cooldown dates in the bet record (`docs/design/product.md` › Questions, round 7)

## Phase 6 · Rules that hold

Goal: the rules Bruce keeps repeating across projects are checked by a hook or written once in the global rules. (Bruce, 2026-12-19)
Done when: the items below are in the plugins or `home/`, and each hook is tested on commands it should stop and ones it should let through.

- [x] Global rules for docs to review and questions in mocks, and frugal-bot's ports (`docs/design/global-rules.md`)
- [x] `commander:lead` points to the docs rule; `mocks.md` and `questions-panel.js` for the panel (`docs/design/global-rules.md` › Questions in mocks)
- [x] Hook: block `git add -A`, `git add .` and a commit that names no files (`docs/design/global-rules.md` › Hook candidates)
- [x] Hook: ask before commands that take the screen, quit apps or read the Keychain (`docs/design/global-rules.md` › Hook candidates)
- [ ] Copy the commit scope hook into the projects that keep the message hook: 13 done 2026-12-19, warped-cards and scorekeep left (`TODO.md`; `docs/design/global-rules.md` › Questions, round 2)
- [ ] See the screen hook's prompt appear in a real session; only its output is tested so far
- [ ] Ask the space-command commander whose plugin the `pbcopy` marker check belongs in (`docs/design/global-rules.md` › Hook candidates)

## Phase 7 · Storyboard skill

Goal (proposed): a design skill that turns an idea into a storyboard, with set steps, a small set of shapes and a data format, so gaps in a flow show up before anyone draws a mock. (Asked for by Bruce, 2026-12-19)
Done when (proposed): the skill is installed, and one real flow has been storyboarded with it and reviewed by Bruce.

- [ ] Answer the storyboard round, questions 1 to 13 (`docs/design/storyboard.md` › Questions)
- [x] Agree the names for the structures, for now (Bruce, 2026-12-19) (`docs/design/storyboard.md` › Names)
- [x] Research how film, comics, games and UX teams name and lay out storyboards, to confirm the names, parts and principles (`docs/design/storyboard-research.md`)
- [x] Agree the base format, question 17 (Bruce, 2026-12-20) (`docs/design/storyboard-format.md`)
- [x] Draw the `panel` fence with Hugo in this repo, packaged for the skill later (Bruce, 2026-12-19) (`docs/design/storyboard.md` › Questions, 8)
- [x] Lay the storyboard page out from a design stylesheet: rules first, then the CSS, then a screenshot check (Bruce, 2026-12-20) (`docs/design/design-stylesheet.md`)
- [ ] Test the steps by hand on wrpg's opening: outline, questions, then a comic page (`docs/design/storyboards/wrpg-opening.outline.md`)
- [ ] Mock the paths and panel kinds as one page, for Bruce to review (`docs/design/storyboard.md` › Paths)
- [ ] Write the skill and its renderer (`docs/design/storyboard.md` › What the skill ships with)
- [ ] Test it on a real project's flow

## Future

- Offer Space Command's `PROJECT.md` starter from `/commander:install`, and let its milestones replace Path, once that format settles (Bruce, 2026-12-19; `docs/design/project-file.md`)
- Perri's product kata (direction, current state, next target, experiment) as a product skill; left out for now, since metrics and assumption tests cover most of it (Bruce, 2026-12-13; `docs/design/product.md` › Questions, round 7)
- Copy the commit hook source out to the 17 project copies; Bruce thinks the other machine did it (`TODO.md`)
