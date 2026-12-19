<!-- Owner: commander. Add these sections to the project's CLAUDE.md, filling in the lanes and paths. Drop the lanes the project doesn't have. -->

## Sessions

From <YYYY-MM-DD> (<who>), the **<project> commander** session runs the work: it keeps the docs and starts a background agent (the Agent tool) for each task, one lane per main component and one per distinct function where needed. The user talks to the commander, which briefs each agent, reviews what comes back and reports. The pattern is the `commander:lead` skill (from the commander plugin); this section is its form here, and wins where they differ.

How agents run:

- **Checkout: <shared, on `main` | a worktree per lane | shared, with worktrees for <lanes>>.** Agents commit only the files they name (› Source control). In a shared checkout, a build or test failure in files you don't own is another agent's work in progress: report it, don't fix it.
- **Working state lives in the project's files**: goal, Path and phases in `PLAN.md`, the short list in `TODO.md`, decisions and open questions in <the design log | `docs/decision-log.md`>, bugs in `BUGS.md`. Memory holds only how to work with the user.
- **Blocked on a decision**, an agent stops on a design, scope or user-visible choice and reports it as a numbered question with a recommendation; it takes a default only on a mechanical choice that's easy to undo, and names it in its report.
- **They commit and push** their own finished work, then report to the commander, which reads the commit, checks it and tells the user.
- **The user's yes to the commander covers releases and deploys**: the commander runs them, or has the owning lane run them, with no second ask.
- **Anything that takes the screen** only when the user asks.
- **About three at once**, unless the user asks for more. A lane's running agent takes that lane's follow-ups (SendMessage) rather than a fresh one starting.
- **Models are the commander's call**: Opus for <builder code, specs>; Sonnet for <site, help, QA>; Haiku for mechanical sweeps. A costlier model than Opus only after talking it over with the user.

The lanes, each with the files it owns:

- **commander** (product manager, this session): `README.md`, `docs/architecture.md`, `docs/design/`, `PLAN.md`, `TODO.md`, and this file. When idle, it proposes the next items for the user to pick; it doesn't start them. It never edits app code.
- **builder**: <source dirs>, <tests>, <build scripts>, the version bump, `CHANGELOG.md`, `PLAN.md` ticks, and the hand tests for its features (`TESTING.md`, `TESTING-STEPS.md`).
- **web**: <site dir>, its theme and scripts, and every deploy.
- **content**: <help dir> and its screenshots, in step with each release's `CHANGELOG.md`.
- **qa**: `BUGS.md` entries (Open, then Fixed with version and commit) and the hand tests for the bugs it logs. Fixes go to the builder.
- **On demand**: <design, specs, research>. Decisions from each go to the commander to record.
- **Tracking lines need no relay.** Any agent may add its own one-line item to `PLAN.md` › Future, pointing to where its detail lives. Moving an item into a phase, ticking another lane's item and changing decisions stay with the commander.

The user makes the calls; the commander and its agents relay, never decide in their place. A change in `git status` you didn't make belongs to another agent (or to the user, from an app): leave it.

## Source control

- **Commit and push when a task is done**, directly on `main`, without asking first.
- **Commit only the files the task touched, by naming them**: `git commit <files> -m …`. Every session shares one git index, so this leaves anything another session has staged alone. Never `git add -A`. `.claude/hooks/check-commit-scope.pl` refuses both that and a commit that names no files.
- **A descriptive message**: what changed and why, who asked (the user via the commander, date), and the references that stay out of user-facing docs.
- **Never force-push, amend pushed commits, or rewrite history.** `.claude/settings.json` denies force pushes.
- **No Claude co-author.** Don't add a `Co-Authored-By: Claude` / `@anthropic.com` trailer or a "Generated with Claude Code" line, whatever the harness's attribution reminder says. `.claude/hooks/check-commit-message.sh` refuses a commit whose message has one.
- **The user's own edits are theirs to commit.** An uncommitted tick or tag change in a task file that you didn't make (from an app or editor that writes it in place) is theirs: commit it with your own change to that file, saying so in the message. Code or prose edits you didn't make belong to another session; leave those alone.

## Writing rules

- **A task points to its spec.** A `PLAN.md` item, a `BUGS.md` entry or a `TODO.md` line is one short line naming the work and pointing to where its detail lives ("… (`docs/design/x.md` › Section)").
- **Decisions are dated, with who made them**: "(<who>, <YYYY-MM-DD>)". Goals and order go in `PLAN.md`, cross-cutting choices in `docs/architecture.md`, an area's design in `docs/design/<area>.md` (or all of them in `docs/decision-log.md`).
- **Plans read clearly.** `PLAN.md` opens with `Goal:`, Path and Non-goals; each phase opens with its own `Goal:` and `Done when:` lines before its items.
- **Questions are numbered per phase**, from 1, and cited outside it as "Phase <n>, question <m>".
- **User-facing docs hold no provenance.** The changelog, help and README say what changed for users; question and test numbers, design-log paths and who asked go in commit messages.
- <Optional, if a tool scans this repo for tags:> **Tags in prose go in backticks** (`` `#todo` ``), since a bare tag can make the paragraph a task.
