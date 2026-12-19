---
name: install
description: Set a project up for the commander (team lead) pattern, where one session manages the docs and briefs a background agent per lane: the CLAUDE.md Sessions section, the common files from templates, the commit hooks and the settings snippet. Use when invoked via /commander:install, when starting a project that will have several agents, or when the user asks to set up lanes, a commander or a team lead for a project. To run the project once it's set up, use /commander:lead.
---

# Setting up a project for the commander pattern

One session, the **commander**, runs a project as its product manager; lane agents build, commit and push; the user makes every call. This skill sets a project up for it. Running the project afterwards is `/commander:lead`, which also holds the roles, the lanes table, the common files table and the source control rules this setup writes down.

- **A project without a Sessions section**: follow the steps below.
- **A project that has some of it**: the same steps, writing only what's missing. Never overwrite a file that exists; show the user what you'd add and where.

Beside this file: `templates/` (starter files, each saying at the top which lane owns it) and `settings-snippet.json` (force-push denies and the commit hook entries for `.claude/settings.json`).

## Steps

1. **Read what's there**: `CLAUDE.md`, `README.md`, `.claude/settings.json`, `.claude/hooks/`, and which of the common files exist.
2. **Ask the user** (AskUserQuestion, one round): the goal and what done looks like, any dates, what's out of scope, which lanes, which common files, design log or decision log, and shared checkout or worktrees. Recommend from the project's shape: a library needs no web lane; a site-only project needs no builder lane.
3. **Write only what's missing**:
   - Add the Sessions section from `templates/CLAUDE-sessions.md` (beside this file) to `CLAUDE.md`, filling in the lanes table with real paths. Don't duplicate rules the file already has; point to them.
   - Copy the chosen templates, replacing `<Project>`, `<who>` (the user's name, from `git config user.name`, or ask) and the example lines. Fill the top of `PLAN.md` from the goal answers.
   - Copy the commander plugin's two commit hooks to `.claude/hooks/`, so they hold where the plugin isn't installed. From `${CLAUDE_PLUGIN_ROOT}/hooks/`: `check-commit-message.sh` (refuses a commit crediting Claude), `check-commit-scope.pl` (refuses `git add -A` and commits that name no files) and `ShellCommands.pm`, which the second needs beside it. `chmod +x` the first two.
   - Merge `settings-snippet.json` (beside this file) into `.claude/settings.json` with `jq`, keeping every existing entry: append to `permissions.deny` and to the Bash `PreToolUse` hooks, without duplicates. Show the user the merged file before writing it if it had hooks already.
4. **Check the hooks**: pipe test commands through the project's copies as hook JSON (`{"tool_name":"Bash","cwd":"<project>","tool_input":{"command":"…"}}`). `check-commit-message.sh` must deny a commit with a Claude trailer; `check-commit-scope.pl` must deny `git add -A` and say nothing for `git commit README.md -m "x"`.
5. **Commit by name and push** (if the project has a remote and the user works that way), listing what was added.
6. **Report**: the goal as written, the lanes, the files added, and anything left to fill in.
7. **Hand off**: to run the project as its commander from here, use `/commander:lead`.

## Keeping this skill current

A lesson about setting projects up goes here, proposed to the user first if it changes a step or a template, as `/commander:lead` › Keeping this skill current says. The hooks' source is `plugins/commander/hooks/` in the warped-claude repo: fix them there, then copy them out to the projects that use them.
