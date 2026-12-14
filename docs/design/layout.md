# Layout

How the repo is split into plugins, where the global rules live, and how the move happens. Open questions are at the end.

## Today

`~/.claude` is itself the git repo (robotpony/warped-claude). It holds `commands/` (warped, mx, vault, eat), `skills/` (blog-writing, product-writing, commander, agent-map), the global `CLAUDE.md` and `rules/`, and a `.gitignore` that hides Claude Code's runtime state. A re-clone on 2026-12-13 deleted the untracked `settings.json`, which turned off both plugins, and the `*json` ignore rule had hidden the commander's `settings-snippet.json` from git all along.

## Proposed layout

```
.claude-plugin/marketplace.json   lists the plugins below
plugins/
  warped/      commands/ (draft, review-draft, …) + skills/blog-writing/
  mx/          commands/ (architect, bug, feature, …) + skills/product-writing/
  vault/       commands/cleanup.md
  eat/         commands/ (recipize, organize, summarize)
  commander/   skills/install/ (SKILL.md, templates/, settings-snippet.json)
               skills/lead/ (SKILL.md, mocks.md)
               hooks/hooks.json + hooks/check-commit-message.sh (the source of truth)
home/
  CLAUDE.md    the global rules, symlinked to ~/.claude/CLAUDE.md
  rules/       symlinked to ~/.claude/rules
  settings.example.json
install.sh     adds the marketplace, installs the plugins, makes the symlinks
```

Each plugin has `.claude-plugin/plugin.json` with a name and version, like Space Command's (`space-command-app/integrations/claude-code`).

## Names

A plugin's commands are named `<plugin>:<command>`, so `warped`, `mx`, `vault` and `eat` keep today's names (`/warped:draft`, `/mx:bug`). Skills in a plugin get the plugin's prefix too: `/blog-writing` becomes `/warped:blog-writing`, and `/commander` splits into `/commander:install` and `/commander:lead` (› Skill names). Skills that load from context (blog-writing, product-writing) still load the same way.

## Global rules

A plugin can't carry the global `CLAUDE.md` or `rules/`. They live in `home/` and are symlinked into `~/.claude`, so edits from any session land in the repo. `settings.json` stays per machine, with `home/settings.example.json` as a starting point.

## The commit hook

The commander plugin's `hooks/hooks.json` runs `check-commit-message.sh` on every Bash call, in every project, which replaces the PreToolUse entry added to this machine's `settings.json` on 2026-12-13. Projects keep their own copies so the rule holds where the plugin isn't installed; the source moves to `plugins/commander/hooks/`.

## Skill names

Bruce's note on question 6: `/commander:install` reads better than `/commander:commander` for setting a project up. Proposed: split the skill in two inside the commander plugin. `install` holds › Setting up a project, the templates, the hook and the settings snippet. `lead` holds the rest (roles, goals, how agents run, questions, briefing, reviewing, lessons), so a running commander loads `/commander:lead`.

Phase 2, question 1: split the skill this way? Answer: yes, `install` and `lead`. `lead` reads as "take the team lead role here": run it to start or resume as a project's commander. (Bruce, 2026-12-13)

## Branch

Phase 2 works on the `plugins` branch. `~/.claude` and the other machine are both clones of this remote's `main`, so the restructure can't land there until the cut-over, or their next pull would break the live config (a default the claude-code commander took, 2026-12-13: mechanical and easy to undo; Bruce can overrule).

## Paths that change

- `~/.claude/skills/commander/...` in the global `CLAUDE.md`, the skill itself, the hook's header comment, the Sessions template, and every project's `CLAUDE.md` › Sessions that points to it.
- `/commander` in the global `CLAUDE.md` and project docs, now `/commander:install` or `/commander:lead`. Done in this repo. A search of `~/projects` and `~/writing` on 2026-12-13 found no project docs pointing at the old skill path; only the hook copies' header comments did, and the sync replaced them.
- The README's setup section.

## Cut-over

On each machine: run `install.sh`, check `claude plugin list`, then move `~/.claude/.git` and the tracked files aside (not delete) and check a fresh session loads the commands, skills, rules and hook. Rolling back is moving them back.

`migrate.sh` does this for any machine that still has the old repo in `~/.claude`, so the other machine is one command plus a check (Bruce asked, 2026-12-13). It:

1. Refuses unless `~/.claude` is a clone of robotpony/warped-claude with nothing uncommitted or unpushed, and lists what it would stop it if not.
2. Dry run by default: prints every move, and changes nothing without `--apply`.
3. Moves `~/.claude/.git`, `.gitignore`, `README.md`, `commands/`, the repo's `skills/` folders, `hooks/`, `CLAUDE.md` and `rules/` into `~/.claude-repo-<date>/`. It never touches `settings.json`, `projects/`, `plugins/` or other runtime state.
4. Runs `install.sh`, then prints the checks: `claude plugin list` shows all five enabled and space-command, `~/.claude/CLAUDE.md` is a symlink into `home/`, the commit hook refuses a test trailer.
5. Prints the rollback: move the folder's contents back.

## Questions

Phase 1, asked 2026-12-13. Recommendation first.

1. **Repo and history**: clone robotpony/warped-claude into this folder and restructure it here, keeping the history and the remote? Or start a new repo? Recommended: clone and keep.
   Answer: Yes, clone and keep. (Bruce, 2026-12-13)
2. **Plugin split**: five plugins (warped, mx, vault, eat, commander), so command names stay the same? Or fewer, larger ones? Recommended: five.
   Answer: Yes, five. (Bruce, 2026-12-13)
3. **agent-map**: drop this repo's copy, since the Space Command plugin ships its own (they've drifted)? Recommended: drop it, and ask space-command commander to fold in anything ours has that theirs lacks.
   Answer: Yes, drop it and ask space-command commander. (Bruce, 2026-12-13)
4. **Global rules**: `home/` in this repo, symlinked into `~/.claude` by `install.sh`? Recommended: yes.
   Answer: Yes. (Bruce, 2026-12-13)
5. **Commit hook**: run it globally from the commander plugin's hooks, and remove the `settings.json` entry? Recommended: yes.
   Answer: Yes. (Bruce, 2026-12-13)
6. **Skill names**: accept `/commander:commander` and `/warped:blog-writing`, or put commander in a plugin named so the result reads well? Recommended: accept the prefixes, and update the docs that say `/commander`.
   Answer: Yes, with a note: `/commander:install` might read better for the bootstrap part than a doubled name. Proposed in › Skill names. (Bruce, 2026-12-13)

## Phase 4 decisions

1. **Plugin versions** stay at 1.0.0, with no changelog, until a machine installs from GitHub; directory installs load in place and don't need bumps. (Bruce, 2026-12-13)
2. **`--check`** doesn't start a headless session to list commands; the in-place check covers it without a model call. (Bruce, 2026-12-13)
