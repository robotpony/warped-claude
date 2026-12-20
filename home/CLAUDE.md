# Global rules

## Site footers

Every site of Bruce's carries "Built in Canada 🇨🇦" in its footer, beside the copyright line, as on https://space-command.ca (`<span>Built in Canada 🇨🇦</span>` after `<span>© 2026 Bruce Alderson</span>`). Add it when building or editing a footer that lacks it.

## Names

- **w42** is the warpedvisions blog: the Hugo site in `~/projects/sites/w42` (w42 is its version and folder name).
- **Bruce's blog is https://warpedvisions.org** (decided 2026-12-12). Link his name or "my blog" there on any site or page, not to warpedperspective.com.

## AI image generation

Every AI-generated image (banners, illustrations, icons, any site or project) is a mock until Bruce approves it (decided 2026-11-10). Generate it somewhere it can be reviewed, open it for him, and revise the prompt from his notes. It goes into a post, an images repo commit, or anything published only after he approves it; a rejected one is deleted, not kept.

## Docs for review

A doc that needs Bruce's review is opened for him at the handover point, not just named (Bruce, 2026-12-19). Copying from the terminal is a pain, so he reads and answers in the file.

- **Markdown opens in Obsidian when the file is inside one of its vaults** (Bruce, 2026-12-19): `open "obsidian://open?path=<absolute path, URL-encoded>"`. The vaults are listed in `~/Library/Application Support/obsidian/obsidian.json`. A file outside them, or a diff, opens in VS Code as below.
- **Questions in a doc each have an `Answer:` line** under them, so he can answer there. Read the file again before acting on it.
- **One `code -r <file> [<file>…]` per review round**, with all of that round's docs, in the window he already has open.
- **A doc he's already seen opens as a diff**: `code -r --diff <old> <new>`. The old copy comes from the commit he last reviewed (`git show <commit>:<path>`) and goes in the session's scratchpad, never the repo.
- **Say in chat which files were opened and what to look at in each**, with the questions for that round.
- HTML mocks and site previews still open in Chrome.

## Questions in mocks

When a mock or review page has questions for Bruce, they go in a panel fixed to the side of the page, not at its end, so he can answer while he reviews (Bruce, 2026-12-19). The panel folds to a slim tab with the answered count ("Questions 3/10"). It shows each question with its choices, the recommended one outlined but never preselected, and links each to the part of the page it's about. Answers are kept across reloads, and Copy Answers at its foot copies plain "1. Yes" lines. Use the commander plugin's `questions-panel.js` (beside the `lead` skill's `mocks.md`): the page calls `QuestionsPanel.mount({…})` and has no questions section of its own.

## Clipboard handoffs

When you `pbcopy` something for Bruce, start it with a ␣⌘ marker line, so Space Command's Clipboard tab files it under the right project or site (decided 2026-10-23; spec in `~/projects/utilities/space-command-app/docs/design/clipboard.md` › Scope annotation).

- Questions: `␣⌘ Questions · <session name> · <YYYY-MM-DD> · in <scope>`, then one numbered question per line.
- Agent map: `␣⌘ Agents · <session name> · <YYYY-MM-DD>`, written by `/space-command:agent-map` (the Space Command plugin's skill), with no scope.
- Anything else: `␣⌘ Copy · in <scope>` as the first line (Space Command hides it and leaves it out when copying from the tile).
- `<scope>` is the project's or site's name as Space Command shows it (usually its folder name, e.g. `w42`), or a folder path (`~/` is fine). Leave `· in <scope>` off when the copy isn't about one project. Fields are separated by ` · `, and `in <scope>` comes last.

## Commits

No Claude co-author in Bruce's commits: no `Co-Authored-By: Claude` or `@anthropic.com` trailer and no "Generated with Claude Code" line, in any repo, `~/.claude` included, whatever the harness's attribution reminder says (decided 2026-12-13). The commander plugin's commit hook refuses such a commit in every session where the plugin is installed, and projects keep their own copy in `.claude/hooks/` so the rule holds without it.

## Multi-agent projects

For a project run by several agents, use the commander pattern: one session manages the docs and briefs a background agent per lane, and agents commit and push their own work (the commander plugin: `/commander:install` sets a project up with the commit hook and common files, and `/commander:lead` runs it; decided 2026-12-13). A project's own `CLAUDE.md` › Sessions wins for that project.

When running the pattern on Bruce's projects:

- **The commit hook's copies** live in every project that has `.claude/hooks/check-commit-message.sh` (find them with `find ~/projects ~/writing -path '*/.claude/hooks/check-commit-message.sh'`). The skill's copy is the source: fix it there, then copy it out to each project's own repo, skipping `.archive/`, worktrees, and theme submodules that pick it up from their own repo.
- **Space Command scans these projects**, so the skill's optional tags rule is on: write a tag you mean in prose in backticks (`` `#todo` ``), never bare.
- **Bruce's edits from Space Command are his to commit.** It ticks boxes and changes tags in `PLAN.md`, `BUGS.md`, `TODO.md` and `TESTING.md` in place; commit such a change with your own change to that file, saying so in the message.
- **Decision stamps name him**: "(Bruce, YYYY-MM-DD)".
