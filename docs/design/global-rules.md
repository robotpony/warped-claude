# Global rules and hooks

Changes to the global rules (`home/`) and the hooks, with the questions behind them.

## Docs for review (decided)

Asked for by Bruce through the frugal-bot commander, 2026-12-13. For `home/CLAUDE.md`:

> A doc that needs Bruce's review is opened for him in VS Code at the handover point, not just named.
>
> - **One `code -r <file> [<file>…]` per review round**, with all of that round's docs, in the window he already has open.
> - **A doc he's already seen opens as a diff**: `code -r --diff <old> <new>`. The old copy comes from the commit he last reviewed (`git show <commit>:<path>`) and goes in the session's scratchpad, never the repo.
> - **Say in chat which files were opened and what to look at in each**, with the questions for that round.
> - HTML mocks and site previews still open in Chrome.

Changed by Bruce, 2026-12-19: Markdown opens in Obsidian where it can (a file inside a vault), and VS Code is the fallback and the place for diffs. Questions in a doc get an `Answer:` line, so nothing has to be copied from the terminal.

## Questions in mocks (decided)

Asked for by Bruce through the space-command commander, 2026-12-14. For `home/CLAUDE.md`:

> When a mock or review page has questions for Bruce, they go in a panel fixed to the side of the page, not at its end, so he can answer while he reviews. The panel folds to a slim tab with the answered count ("Questions 3/10"). It shows each question with its choices, the recommended one outlined but never preselected, and links each to the part of the page it's about. Answers are kept across reloads, and Copy Answers at its foot copies plain "1. Yes" lines. Use the commander plugin's `questions-panel.js`: the page calls `QuestionsPanel.mount({…})` and has no questions section of its own.

The script to copy is `docs/design/mocks/questions-panel.js` in space-command-app (commit 8dc7e1fa). That commander wants the plugin to keep its own copy, as the source for other projects.

## Hook candidates

Best first, from the hooks and feedback memories across Bruce's projects (2026-12-13):

1. Block `git add -A`, `git add .` and a `git commit` that names no files.
2. Ask before commands that take the screen, quit apps or read the Keychain.
3. Warn on em dashes, bare tags and bracketed placeholders in Markdown, generalised from scorekeep's script.
4. Require the ␣⌘ marker line on `pbcopy`.
5. Warn at session start when an expected plugin is disabled.
6. A version-bump check as an optional `/commander:install` template.

## Questions

Asked 2026-12-14. Recommendation first. Questions 1 to 8: all as recommended (Bruce, 2026-12-19). Questions 9 and 10 of this round are answered in `project-file.md`.

1. **VS Code rule**: record it as drafted? Recommended: yes.
2. **Mocks and previews**: stay in Chrome, with only text docs in VS Code? Recommended: yes.
3. **`commander:lead`**: point › Showing work for review at the VS Code rule? Recommended: yes.
4. **frugal-bot's ports**: list 1322 (mocks) and 1324 (Hugo preview) in `site-ports.md`? Recommended: yes; its scripts already use both. First asked as 1322 and 1323, but door-games took 1323 on 2026-12-16.
5. **Questions panel**: record the rule as drafted? Recommended: yes.
6. **Commander plugin**: update `mocks.md` and add `questions-panel.js`? Recommended: yes.
7. **Hooks**: make them a phase, starting with candidates 1 and 2? Recommended: yes.
8. **`pbcopy` marker check**: ask the space-command commander whose plugin it belongs in? Recommended: yes.

## Questions, round 2

Asked 2026-12-19, from building the hooks. Recommendation first.

11. **Linked worktrees**: each has its own git index, so the reason for the commit scope hook doesn't apply there. Keep it on in them? Recommended: yes, one rule everywhere.
    Answer: Yes. (Bruce, 2026-12-19)
12. **`security find-identity` and `find-certificate`**: they show no secrets, and app signing uses the first. Let them pass without asking? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-19)
13. **Project copies**: should `/commander:install` copy the commit scope hook into projects, as it does the message hook? Recommended: not yet; run it from the plugin for a week or two first.
    Answer: Yes, copy it. (Bruce, 2026-12-19)
14. **Existing projects**: copy the commit scope hook into the projects that already keep the message hook? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-19)
