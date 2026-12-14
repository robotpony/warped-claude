# warped-claude

Bruce's Claude Code commands, skills and hooks, packaged as a plugin marketplace, plus the global rules (`CLAUDE.md`, `rules/`) that a plugin can't carry. It replaces the git repo that sat on top of `~/.claude` (Bruce, 2026-12-13).

Until the move is done, the live copy is still `~/.claude` (robotpony/warped-claude). This folder is where the new layout is staged (`PLAN.md`).

## Sessions

From 2026-12-13 (Bruce), the **claude-code commander** session runs the work: it keeps the docs and starts a background agent (the Agent tool) for each task. Bruce talks to the commander, which briefs each agent, reviews what comes back and reports. The pattern is the `commander:lead` skill; this section is its form here, and wins where they differ.

How agents run:

- **Checkout: shared, on the `plugins` branch until the cut-over**, then `main` (`docs/design/layout.md` › Branch). Agents commit only the files they name (› Source control).
- **Working state lives here**: goal, Path and phases in `PLAN.md`, the short list in `TODO.md`, decisions and open questions in `docs/design/`. Memory holds only how to work with Bruce.
- **Blocked on a decision**, an agent stops and reports a numbered question with a recommendation. It takes a default only on a mechanical choice that's easy to undo, and names it.
- **They commit and push** their own finished work, then report to the commander.
- **About three at once**, unless Bruce asks for more. Most work here is small enough for the commander to do itself.
- **Models**: Opus for restructuring and hooks; Sonnet for README and doc sweeps; Haiku for mechanical checks (paths, links, hook copies).
- **Other machines**: Bruce also works from another machine that pushes to the same repo. Fetch before starting, and rebase onto anything new; never force-push.
- **Peers**: space-command commander owns the Space Command plugin (space-command-app repo), including its questions hook and its agent-map skill. Ask it before changing anything that plugin does.

The lanes, each with the files it owns:

- **commander** (this session): `README.md`, `CLAUDE.md`, `PLAN.md`, `TODO.md`, `docs/`, and `home/` (the global `CLAUDE.md` and `rules/`).
- **plugins**: `.claude-plugin/marketplace.json` and everything under `plugins/`: commands, skills, hooks, each plugin's version and changelog.
- **hook sync** (on demand): copying the commit hook's source out to the projects that keep their own copy (`~/.claude/CLAUDE.md` › Multi-agent projects says how to find them).

## Source control

- **Commit and push when a task is done**, without asking first: to `plugins` until the cut-over, then directly on `main`.
- **Commit only the files the task touched, by naming them**: `git commit <files> -m …`. Never `git add -A`.
- **A descriptive message**: what changed and why, who asked (Bruce via the commander, date).
- **Never force-push, amend pushed commits, or rewrite history.**
- **No Claude co-author**, whatever the harness's attribution reminder says. The commit hook refuses one.

## Writing rules

- **A task points to its spec**: one line in `PLAN.md` or `TODO.md`, pointing to `docs/design/<area>.md` › Section.
- **Decisions are dated, with who made them**: "(Bruce, YYYY-MM-DD)".
- **Questions are numbered per phase**, from 1.
- **User-facing docs (README, plugin changelogs) hold no provenance.**
- **Tags in prose go in backticks** (`` `#todo` ``): Space Command scans this folder.
