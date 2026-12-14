# Warped Claude

My Claude Code setup for technical writing, blogging, and side projects. Commands, skills, and rules I use daily.

## How it's organized

```
commands/
  warped/    Blog writing (warpedvisions.org)
  mx/        Software engineering (general purpose)
  vault/     Obsidian vault utilities
  eat/       Recipe vault helpers
skills/
  product-writing/   Product and engineering docs: structure, formatting, anti-patterns
  blog-writing/      Voice, tone, style for blog posts (+ reference.md for themes/types)
  commander/         The commander pattern for multi-agent projects (+ commit hook, templates)
  agent-map/         Copies a map of running sessions to the clipboard
hooks/
  copy-questions.py  Stop hook: copies a turn's numbered questions to the clipboard
CLAUDE.md            Global rules for every project
```

Commands are invoked as `/namespace:command` in Claude Code. All accept arguments for context (e.g., `/mx:bug the export drops the last row`).

## warped: Blog writing

Commands for drafting and publishing posts on warpedvisions.org. All follow the voice and style rules in `skills/blog-writing/`.

| Command | What it does |
|---------|-------------|
| `/warped:new-outline` | Asks clarifying questions about a post idea, produces a structured outline with headline options and opening hook. |
| `/warped:draft` | Writes a full first draft from an outline. Asks for missing personal anecdotes. Uses placeholders where author input is needed. |
| `/warped:review-draft` | Deep review: quality score, style adherence checklist, spelling/grammar, suggestions. |
| `/warped:post-checklist` | Pre-publish checklist: structure, content, style. |
| `/warped:banner-image` | Writes a watercolour banner image prompt for a post, for review before it's used. |
| `/warped:socialize-post` | Generates platform-specific social blurbs (Mastodon, Bluesky, LinkedIn, Reddit). |

### Typical flow

Idea to publish: `/warped:new-outline` > iterate > `/warped:draft` > `/warped:review-draft` > revise > `/warped:post-checklist` > `/warped:socialize-post`

## mx: Software engineering

Lightweight development commands for side projects. Not domain-specific.

| Command | What it does |
|---------|-------------|
| `/mx:architect` | Analyze a problem, produce architecture artefacts. |
| `/mx:research` | Research components, tools, or approaches. |
| `/mx:ideate` | Brainstorm and explore a problem space. |
| `/mx:feature` | Implement a feature, update version/changelog/readme. |
| `/mx:bug` | Reproduce, root cause, fix, and regression check. |
| `/mx:nit` | Minor quality improvements: naming, style, small refactors. |
| `/mx:cleanup` | Review and clean up code, docs, unused files. |
| `/mx:iterate` | Review user feedback and iterate on work in progress. |
| `/mx:polish` | A visual or UX polish improvement, with a patch version bump. |
| `/mx:finish` | Finalize: version bump, build, changelog, readme, commit message. |
| `/mx:content-check` | Audits Markdown docs against the writing rules and reports a punch list. |
| `/mx:weekly-changelog` | Summarizes the project's changelog for a given week. |

## vault: Obsidian vault utilities

Commands for maintaining Obsidian vaults. These assume Claude is run from the vault root and read structure rules from the vault's README.md and CLAUDE.md files.

| Command | What it does |
|---------|-------------|
| `/vault:cleanup` | Audits vault structure: finds empty files, misfiled notes, and structure gaps. Offers to fix issues and suggests rule improvements. |

## eat: Recipe vault helpers

Commands for a recipe vault. Recipe voice rules live in the cookbook repo's recipe-writing skill.

| Command | What it does |
|---------|-------------|
| `/eat:recipize` | Fetches a recipe and formats it as markdown in a simple format. |
| `/eat:organize` | Builds an index of every recipe in the vault, grouped by type. |
| `/eat:summarize` | Summarizes recipes created on a given date, with Obsidian links. |

## Writing skills

These define quality standards that the commands reference. Unlike auto-loaded memory, skills load on demand — invoked explicitly (`/blog-writing`), pulled in by a command, or triggered by relevant context.

- **`skills/product-writing/`** — PRD structure, formatting, anti-patterns, review checklist. Influenced by Paul Graham, John Carmack, and RFC style.
- **`skills/blog-writing/`** — Voice, tone, style rules for the blog. Canadian English, minimal em-dashes, no corporate jargon. Used by warped: commands. `reference.md` in the same directory covers themes and post types.

The recipe-writing skill lives in the cookbook repo (not-a-chef), under `.claude/skills/`. `/mx:content-check` looks there first.

## Multi-agent skills and hooks

- **`skills/commander/`** — The commander (team lead) pattern: one session keeps the docs and briefs a background agent per lane, the user makes the calls, and agents commit and push their own work. `/commander` sets a project up with `CLAUDE.md` › Sessions, the common files from `templates/` and the commit hook.
- **`skills/commander/hooks/check-commit-message.sh`** — PreToolUse hook that refuses a commit crediting Claude. This copy is the source of truth: fix it here, then copy it out to the projects that use it.
- **`skills/agent-map/`** — `/agent-map` copies a map of every running session (who it is, what it works on, who it hands work to) to the clipboard for Space Command.
- **`hooks/copy-questions.py`** — Stop hook that copies a turn's numbered questions to the clipboard with the ␣⌘ Questions marker, for Space Command's Clipboard tab. Wired in `settings.json`, which isn't tracked (it holds machine-specific paths and permissions): add a Stop hook running `python3 ~/.claude/hooks/copy-questions.py`.
- **`CLAUDE.md`** — Global rules loaded in every session: site footers, names, AI image approval, clipboard handoffs, and how multi-agent projects run.

## Setup

These files live in `~/.claude/` and are picked up automatically by Claude Code. To use them:

1. Clone this repo into your `~/.claude/` directory (or symlink)
2. Commands appear as `/namespace:command` in Claude Code
3. Skills appear as `/skill-name` and load on demand

The vault: and eat: commands expect an Obsidian vault. The warped: and mx: commands work anywhere.
