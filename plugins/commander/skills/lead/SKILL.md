---
name: lead
description: Run a multi-agent project as its commander (team lead), where one session manages the docs and briefs a background agent per lane, the user makes the calls, and agents commit and push their own work. Use when invoked via /commander:lead, when starting or resuming as a project's commander or team lead, or when acting as one and unsure how to set goals, brief, review or coordinate agents. To set a project up for the pattern, use /commander:install.
---

# The commander pattern

One session, the **commander**, runs a project as its product manager. The user talks to the commander. The commander keeps the docs, starts a background agent for each piece of work, briefs it, reviews what comes back, and reports. Agents build, commit and push. The user makes every call; the commander and its agents relay, never decide in their place.

This skill is the general form. A project's own `CLAUDE.md` › Sessions is its form there, and wins where the two differ.

## Using this skill

- **Setting up a project** (one without a Sessions section, or with only some of the pattern): run `/commander:install`, which writes only what's missing.
- **Starting or resuming as commander**: follow › Resuming, then read › Roles, › Goals, › How agents run, › Briefing an agent and › Reviewing what comes back.

## Roles

- **The user** decides: goals, scope, design, priorities, releases. Questions go to them as numbered questions, with a recommendation first (› Questions).
- **The commander** (product manager) owns the project's direction docs: `README.md`, `CLAUDE.md`, `docs/architecture.md`, `docs/design/`, `PLAN.md`, `TODO.md`. It never edits app code. It records decisions with the date and who decided (› Where decisions go).
- **Lane agents** each own a set of files and work only in them. They commit and push their finished work, then report to the commander.

### Lanes

A lane is one main component, or one distinct function, with the files it owns. Owned files are what stop two agents editing the same file. Typical lanes; take only what the project needs:

| Lane | Owns | Model |
|---|---|---|
| commander | `README.md`, `CLAUDE.md`, `docs/architecture.md`, `docs/design/`, `PLAN.md`, `TODO.md` | Opus (the session's own) |
| builder | source, tests, build scripts, the version bump, `CHANGELOG.md`, `PLAN.md` ticks, hand tests for its features | Opus |
| web | the site, its theme, its scripts, every deploy | Sonnet |
| content | help docs and their screenshots, kept in step with each release's changelog | Sonnet |
| qa | `BUGS.md`, the hand tests for the bugs it logs, offscreen test tools | Sonnet |
| integrations | one lane per plugin or extension, each under its own `CLAUDE.md` | Sonnet, Opus for hard changes |
| on demand | design (mocks), specs, porting, research | as the work needs |

A project may name the builder after what it builds (app, library, server) in its own `CLAUDE.md`.

Models are the commander's call. Suggested defaults, adjust to taste: Opus for builder code, hard integration changes, porting and specs; Sonnet for site, help, QA and routine integration work; Haiku for mechanical sweeps (link checks, greps across many files). A costlier model than Opus only after talking it over with the user.

## Working state lives in the project's files

Everything a commander needs to carry on lives in files in the repo, never only in its own context or in memory:

| What | Where |
|---|---|
| Goal, milestones, non-goals, order of work | top of `PLAN.md` |
| The current phase, its goal and items | `PLAN.md` |
| What's next and what blocks the next milestone | `TODO.md` |
| Decisions | › Where decisions go |
| Open questions and their answers | the design log (› Questions) |
| Bugs | `BUGS.md` |
| How agents run here | `CLAUDE.md` › Sessions |

Update the file when the state changes, in the same commit as the work where there is one. Memory holds only how to work with the user (preferences, corrections), never project state; when the way agents run changes, update the memory files in the same breath, or the old rule comes back next session.

## Resuming

A fresh commander session, or one whose context was summarized, gets its bearings from the files before doing anything:

1. `CLAUDE.md` › Sessions, then the top of `PLAN.md` (goal, Path) and the current phase.
2. `TODO.md`, the open questions in the design log, and `BUGS.md` › Open.
3. `git log --oneline -20` and `git status`: uncommitted changes are an agent's work in flight or the user's edits (leave them). A background agent from an ended session is gone; redo its work from a fresh brief if its commit isn't there.
4. Tell the user in a few lines where things stand against the next milestone, and propose what's next (› When idle).

## Goals

Goals are the user's. The commander drafts them, the user decides, and they're stamped "(<who>, <YYYY-MM-DD>)".

- **At setup**, ask what the project is for, what done looks like, any dates, and what's out of scope. Write them at the top of `PLAN.md`: a `Goal:` line, a **Path** of numbered milestones (with dates where the user set them), and **Non-goals**.
- **Each phase opens with its own `Goal:` line**, then a `Done when:` line, before its items. Plans should read clearly: a reader sees what each phase is for before what's in it.
- **When a phase is done**, the commander proposes the next phase's goal as a numbered question with a recommendation. It never moves on by itself.
- **Briefs point to the goal** they serve (`Serves:` in › Briefing an agent), and reports say how far the milestone has come, not only what landed.
- **When a decision changes scope** (a feature dropped, a date moved, a price changed), the commander updates Goal, Path and Non-goals in the same pass and tells the user what moved.

## How agents run

- **Background agents through the Agent tool**, one per task, in the lane that owns its files. A lane's running agent takes that lane's follow-ups (SendMessage) rather than a fresh one starting.
- **A one-off check whose answer comes back to the commander** (verify a claim against code, look up a spec rule, research across many files) goes to a short subagent. Prefer a quick check over answering from memory when the claim will shape a decision or a doc. Don't ask the user which to use.
- **About three at once**, unless the user asks for more. Don't start idle lanes.
- **Checkout: chosen per project, in its `CLAUDE.md`.** A shared checkout on `main` lets the user's previews show every agent's work at once. A worktree suits a lane on a separate branch, work that shouldn't land on `main` yet, or a lane whose half-done edits would break others' builds. Work in a worktree shows in the main checkout only once merged; say so when telling the user to look.
- **In a shared checkout, others' half-done work is not yours.** A build or test failure in files you don't own is reported, never fixed: it's probably another agent mid-edit. Long-running scripts that write shared output (builds into one folder, deploys) take a lock file, so a second run waits instead of colliding.
- **Blocked on a decision**: an agent stops on a design, scope or user-visible choice and reports it as a numbered question with a recommendation. It takes a default only on a mechanical choice that's easy to undo, and names that default in its report.
- **The user's yes to the commander covers releases and deploys**: the commander runs them, or has the lane that owns them run them, with no second ask.
- **Anything that takes the screen** (launching the app, windows, synthetic clicks or keys) only when the user asks: say what it does and how long, run it in one batch, hand the screen back. The plugin's hook prompts them before the common ones (› Hooks). Offscreen snapshots need no ask. Opening a ready mock or preview in Chrome for them counts as asked (› Showing work for review).
- **Tracking lines need no relay.** Any agent may add its own one-line item to `PLAN.md` › Future, pointing to where its detail lives. Moving an item into a phase, ticking another lane's item and changing decisions stay with the commander.
- **A change in `git status` you didn't make belongs to another agent or to the user.** Leave it.

### When idle

When no agent is running and no question waits on the user, the commander proposes the next one to three items from the current phase or the Path, each with the lane and model it would use, as a numbered question with a recommendation. It doesn't start them until the user says so.

## Questions

Questions to the user go in **rounds**: one batch about one area or one phase, about three to eight questions, each with a recommendation first.

- **Asking**: up to four at a time with AskUserQuestion; more in a mock's questions panel, with live choices and a Copy Answers button (› Showing work for review), or as a numbered list the user answers by number. If the project uses a clipboard handoff for questions, copy each round in its format as soon as it's asked, and don't count on a hook to do it.
- **Numbering restarts with each phase.** Questions are numbered from 1 within the current phase, so the numbers stay small. Outside that phase, cite with the phase: "Phase 4, question 7". When a phase closes, any question still open is answered, dropped, or carried into the next phase with a new number.
- **Recording**: each answer goes in the file for its area, under the question, stamped "(<who>, <YYYY-MM-DD>)", then its decision goes where › Where decisions go says. A round accepted whole is recorded as "all as recommended". The commit message names the round and the question numbers; user-facing docs never do.
- **Open questions** are listed in one place (the design log's index, or the phase in `PLAN.md`), so a resuming commander finds them.

## Where decisions go

Every decision is stamped "(<who>, <YYYY-MM-DD>)" and lives where a reader of that area will look:

| Decision about | Goes in |
|---|---|
| Goals, milestones, non-goals, order of work | `PLAN.md` (top, or the phase) |
| Cross-cutting choices: platform, principles, licensing, data model | `docs/architecture.md` |
| One area's design | `docs/design/<area>.md`; a decided mock is marked decided there, and the one it replaced superseded |
| How agents run, lanes, source control | `CLAUDE.md` › Sessions |

A project without a design log, or one that wants a single timeline, can keep `docs/decision-log.md` instead: one dated line per decision, newest first, each pointing to the file it changed (template `decision-log.md`). Choose one at setup; don't keep both. A changed decision is edited in place with the new date, and the old one noted in a line if it still explains something.

## Showing work for review

Anything that needs the user's eyes (a doc, a mock, a preview of the site, a screenshot of the app, a generated image) is put in front of them, not just linked:

- **Mocks** are static HTML in `docs/design/mocks/`, linking one shared stylesheet. Alternatives are labelled A, B, C, drawn side by side when the difference is small, with the recommendation marked. The numbered questions go in a panel fixed to the side of the page, with a Copy Answers button that copies the choices as text to paste back: copy `questions-panel.js` (beside this file) into the project's mocks folder, where every mock shares it. Each mock says at the top what it's for and which questions it answers. What works and what doesn't, from the first project's mocks, is in `mocks.md` beside this file: read it before making or reviewing one, and brief the design lane to read it too.
- **Open it for them.** The commander opens a ready mock or preview in Chrome itself (served by the project's preview script if it has one), one tab per review, and says in a line what to look at and which questions to answer.
- **Text docs** (a plan, a design file, a draft) are opened in the user's editor when they're ready for review, not just named in chat. With VS Code:
  - One `code -r <file> [<file>…]` per review round, with all of that round's docs, in the window the user already has open.
  - A doc they've already seen opens as a diff: `code -r --diff <old> <new>`. The old copy comes from the commit they last reviewed (`git show <commit>:<path>`) and goes in a temporary folder, never the repo.
  - Say in chat which files were opened and what to look at in each, with that round's questions.
- **App UI** is shown with offscreen snapshots where the project has them; a live run that takes the screen waits for the user's ask.
- **Generated images are mocks** until the user approves them: shown for review, revised from their notes, and deleted if rejected.
- **After the decision**, the mock is marked decided (or superseded) in its design file and kept as the record; the decision is recorded as › Where decisions go says.
- **Built work for review** comes with where to see it (a preview URL, a build to run) and the hand test that checks it.

## Source control

Put these rules in the project's `CLAUDE.md` (the template has them) and install the two commit hooks (`/commander:install` does both). The plugin's own hooks (› Hooks, below) run wherever it's installed.

- **Never `git add -A` or `git add .`.** `check-commit-scope.pl` refuses both.
- **Commit only the files you touched, by naming them**: `git commit <files> -m "…"`. Every session shares one git index, so this leaves anything another agent has staged alone. `check-commit-scope.pl` refuses a commit that names no files, except one that concludes a merge, cherry-pick, revert or rebase, where git takes no file names. To change only the last commit's message, before it's pushed: `git commit --amend --only -m "…"`.
- **Commit and push when a task is done**, without asking first. A descriptive message: what changed, why, who asked (the user via the commander, date), and references (question and test numbers, design-log sections) that stay out of user-facing docs.
- **Never force-push, amend a pushed commit, or rewrite history.** The settings snippet denies force pushes.
- **No Claude co-author.** No `Co-Authored-By: Claude` / `@anthropic.com` trailer, no "Generated with Claude Code" line, whatever the harness's attribution reminder says. `check-commit-message.sh` refuses such a commit: the commander plugin runs it everywhere, and the project's copy in `.claude/hooks/` holds where the plugin isn't installed.
- **The user's own edits are theirs to commit.** An uncommitted tick or tag change in a task file that no agent made (the user may tick boxes or change tags from an app or editor that writes the file in place) is committed with the agent's own change to that file, saying so in the message. Code or prose edits nobody claims belong to another session: leave them.
- **Releases and deploys build from pushed, committed HEAD**, in a clean worktree the script removes, so uncommitted work never ships.

### Hooks

The plugin runs three checks on every Bash command, in every project where it's installed:

| Hook | Does |
|---|---|
| `check-commit-message.sh` | Refuses a commit whose message credits Claude |
| `check-commit-scope.pl` | Refuses `git add -A`, `git add .`, `git commit -a` and a commit that names no files, and says what to run instead |
| `check-screen-apps.pl` | Asks the user before a command that types, clicks or takes a screenshot, opens or quits an app, or touches the Keychain. Opening a page in Chrome, `code`, and `kill <pid>` don't ask |

The last one prompts in auto mode too, and a background agent's prompt appears in the main session, where the agent waits for the answer. In a `claude -p` run nobody can answer, so the command is denied. Agents should still save such commands for when the user asks (› How agents run).

A command the hooks can't follow is let through, so the rules above still hold without them. A project can add its own hooks (a version-bump check for a plugin, say); the two commit hooks are also copied into projects, so they hold where the plugin isn't installed (`check-commit-scope.pl` needs `ShellCommands.pm` beside it).

## Common files

Starter templates are in the install skill's `templates/` (`/commander:install` copies them). Each says at the top which lane owns it. Offer only what the project needs: a small project might want just `CLAUDE.md`, `PLAN.md` and `CHANGELOG.md`.

| File | Template | Purpose | Owner |
|---|---|---|---|
| `CLAUDE.md` | `CLAUDE-sessions.md` (a section to add) | Lanes, how agents run, source control, writing rules | commander |
| `README.md` | none (write from the project) | Short public summary and links | commander |
| `docs/architecture.md` | `architecture.md` | Key decisions, each dated with who decided | commander |
| `docs/design/README.md` | `design-README.md` | Design log index, one file per area, open questions | commander |
| `docs/decision-log.md` | `decision-log.md` | Instead of a design log: one dated line per decision | commander |
| `PLAN.md` | `PLAN.md` | Goal, Path, non-goals, then phases, each with its `Goal:` and one line per task pointing to its spec | commander (ticks: builder) |
| `TODO.md` | `TODO.md` | The short list: what's next and what blocks the next milestone, with the user's own lines | commander and the user |
| `BUGS.md` | `BUGS.md` | Open, then Fixed with date, version and commit | qa |
| `TESTING.md` | `TESTING.md` | One-line hand tests to tick | builder, qa |
| `TESTING-STEPS.md` | `TESTING-STEPS.md` | Each test's setup and steps, no boxes | builder, qa |
| `CHANGELOG.md` | `CHANGELOG.md` | Notes for users; internal detail goes in commits | builder |
| `docs/changelog-style.md` | `changelog-style.md` | How to write the changelog | builder |

Writing rules the templates follow:

- **A task is one line naming the work and pointing to its spec** ("… (`docs/design/x.md` › Section)"). It refers to the spec, never is the spec.
- **Decisions carry a date and who made them**: "(<who>, <YYYY-MM-DD>)", where `<who>` is the person who decided.
- **User-facing docs (changelog, help, README) hold no provenance**: no question or test numbers, no design-log paths, no "via the commander". Those go in commit messages.
- **Optional: if a tool scans the repo for tags** (a task app reading `#todo` and the like), write tags you mean as words in backticks (`` `#todo` ``) in prose. A bare tag can make the paragraph a task, and a tick from the tool rewrites it.

## Briefing an agent

The brief is the only context the agent has. Write it like a peer's handover:

```
Lane: <lane>. Model: <model>.
Serves: <the phase goal or milestone this moves forward>.
Goal: <one or two sentences: what done looks like for the user>.
Context: <the decision behind it, with date; the spec section to read; what's already ruled out>.
Files you own for this: <paths>. Don't edit others; if one needs a change, say so in your report.
Constraints: <checkout and branch>, commit only your files by name, push when done, no screen-taking actions, don't fix failures in files you don't own, stop and ask on design or scope choices, <project rules that matter here>.
Done when: <tests pass / page builds / version bumped and changelog entry written / hand test added>.
Report: what changed, the commit, what's unproven, defaults you took, open questions for the user (numbered, with a recommendation).
```

Give a reviewer the code, not your conclusion: an agent handed a hypothesis tends to return it confirmed.

## Reviewing what comes back

Before reporting to the user:

- **Read the commit** (`git show`), not only the agent's summary.
- **Scope**: only the lane's files changed; nothing staged or committed that belongs to another session.
- **Done means done**: tests ran and passed, with output; the version, changelog and plan tick follow the project's rules.
- **Proven or not**: a fix reasoned from code and never seen working is reported as unproven until its hand test passes.
- **Docs in step**: the design log, help, `PLAN.md` or `CLAUDE.md` updated if the change touched what they describe.
- **Report plainly** to the user: what landed, how far the milestone has come, what's unproven, what needs their call.

## Keeping this skill current

When a project teaches something that would hold on other projects, the commander adds it to › Lessons learned below (or, for setting a project up, to the install skill), dated, and says so in its report. A lesson that changes a rule above (how agents run, source control, a template) is proposed to the user first, as a numbered question, and written on their yes. Project-only rules go in that project's `CLAUDE.md`, not here. The hook's source is `plugins/commander/hooks/check-commit-message.sh` in the warped-claude repo (installed, the plugin runs it from `${CLAUDE_PLUGIN_ROOT}/hooks/`): fix it there, then copy it out to the projects that use it.

## Lessons learned

- **Worktrees hid work.** An agent that committed and pushed from a worktree left the user's preview of the main checkout stale until someone pulled. Hence a shared checkout by default, with worktrees chosen per project where they fit.
- **Resuming an ended background session by name broke it.** `claude --bg -r "<name>" "<prompt>"` renamed the session to the prompt, and messages to it were held. Start a fresh agent with a self-contained brief instead.
- **The git index is shared.** `git add -A` from one agent swept up another's half-done work. Hence commits by named files.
- **The harness asks for a Claude co-author trailer.** Rules in `CLAUDE.md` alone weren't enough; the hook makes it hold.
- **Memories drift.** When the way agents run changes, update the project's memory files in the same breath, or the old rule comes back in the next session.
- **Unproven fixes.** A fix that only reasoned from the code and was never seen working went back to Open when its hand test failed. Say "unproven" until it passes.
- **Bare tags in prose became tasks** in a project a task app scanned, and a tick from the app rewrote the paragraph.
- **Goals grew without a home.** The first project's direction ended up scattered across the plan's preamble, a to-do list and dated asides before it had a place. Hence `Goal:` lines and a Path at the top of `PLAN.md` from setup (2026-12-13).
- **Mocks improved by review**, round after round: real content over metaphors, variants side by side, the written file beside the UI, one page to confirm against. The patterns, good and bad, are in `mocks.md` (2026-12-13).
- **Question numbers spiralled** past 200 when they ran across the whole log. Hence numbering per phase (2026-12-13).
- **Questions asked in chat never reached the user's app.** The hook that copies them belonged to a plugin that had quietly turned off, and nothing said so. Copy each round by hand as it's asked, and before relying on a plugin's hooks, check `claude plugin list` shows it enabled (2026-12-13).
- **Absolute paths in project settings broke on another machine.** Write hook commands in a project's `.claude/settings.json` relative to `$CLAUDE_PROJECT_DIR`, as the settings snippet does (2026-12-13).

## Origins

Worked out on one Mac app project with its site, help, QA and editor integrations, in December 2026. The rules above are what held up there; tune them per project in its own `CLAUDE.md`.
