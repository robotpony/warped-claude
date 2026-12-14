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
  agent-map/         Fallback copy of the Space Command plugin's agent map
rules/
  site-ports.md      One fixed dev-server port per site
CLAUDE.md            My global rules for every project
```

Commands are invoked as `/namespace:command` in Claude Code. All accept arguments for context (e.g., `/mx:bug the export drops the last row`).

Several pieces hand work to [Space Command](https://space-command.ca), my Mac panel and menu bar app that gathers the tasks, ideas and posts from my project folders and notes into one place. Its Clipboard tab files anything copied with a ␣⌘ marker line under the right project.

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

Idea to publish: `/warped:new-outline` > iterate > `/warped:draft` > `/warped:review-draft` > revise > `/warped:post-checklist` > `/warped:banner-image` > `/warped:socialize-post`

## mx: Software engineering

Lightweight development commands for side projects. Not domain-specific.

| Phase | Command | What it does |
|-------|---------|-------------|
| Think | `/mx:architect` | Analyze a problem, produce architecture artefacts. |
| | `/mx:research` | Research components, tools, or approaches. |
| | `/mx:ideate` | Brainstorm and explore a problem space. |
| Build | `/mx:feature` | Implement a feature, update version/changelog/readme. |
| | `/mx:bug` | Reproduce, root cause, fix, and regression check. |
| | `/mx:nit` | A small quality-of-life change (naming, style, small refactors), with a minor version bump. |
| | `/mx:polish` | A visual or UX change, with a patch version bump. |
| | `/mx:cleanup` | Review and clean up code, docs, unused files. |
| | `/mx:iterate` | Review user feedback and iterate on work in progress. |
| Ship | `/mx:finish` | Finalize: version bump, build, changelog, readme, commit message. |
| | `/mx:weekly-changelog` | Summarizes the project's changelog for a given week. |
| Docs | `/mx:content-check` | Audits Markdown docs against the writing rules and reports a punch list. |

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

These define the quality standards the commands reference. Skills load on demand: invoked directly (`/blog-writing`), pulled in by a command, or picked up from context.

- **`skills/product-writing/`**: Rules for product briefs, PRDs, analyses, decision docs, RFCs, and status updates, with anti-patterns and a review checklist. Influenced by Paul Graham, John Carmack, and RFC style. Used by `/mx:content-check` and `/mx:research`.
- **`skills/blog-writing/`**: Voice, tone, style rules for the blog. Canadian English, minimal em-dashes, no corporate jargon. Used by warped: commands. `reference.md` in the same directory covers themes and post types.

The recipe-writing skill lives in the cookbook repo (not-a-chef), under `.claude/skills/`. `/mx:content-check` looks there first.

## Multi-agent skills and hooks

- **`skills/commander/`**: The commander (team lead) pattern. One session keeps the docs and briefs a background agent per lane, the user makes the calls, and agents commit and push their own work. `/commander` sets a project up with `CLAUDE.md` › Sessions, the common files from `templates/` and the commit hook.
- **`skills/commander/hooks/check-commit-message.sh`**: PreToolUse hook that refuses a commit crediting Claude. This copy is the source of truth: fix it here, then copy it out to the projects that use it (`CLAUDE.md` › Multi-agent projects says how to find them).
- **`skills/agent-map/`**: an older loose copy of the Space Command plugin's `/space-command:agent-map`. Keep it only as a fallback for a machine without the plugin.
- **Questions to the clipboard**: the Space Command plugin copies a turn's numbered questions with the ␣⌘ Questions marker, through its own hooks (see below). Don't also wire a loose copy-questions Stop hook in `settings.json`, or questions get copied twice. `settings.json` isn't tracked, because it holds machine-specific paths and permissions.
- **`rules/site-ports.md`**: One fixed dev-server port per site, so previews don't stop each other. Loaded in every session, like `CLAUDE.md`.
- **`CLAUDE.md`**: Global rules loaded in every session: site footers, names, AI image approval, clipboard handoffs, commits, and how multi-agent projects run.

## Space Command plugin

The [Space Command](https://space-command.ca) plugin for Claude Code is part of the standard setup. It comes from the marketplace in the app's repo (`.claude-plugin/marketplace.json` in space-command-app). Install and enable it at user scope on each machine:

```
claude plugin marketplace add ~/projects/utilities/space-command-app
claude plugin install space-command@space-command
```

It provides:

- **copy-questions**: a Stop hook (plus a `--turn-start` UserPromptSubmit hook) that copies a turn's numbered questions with the ␣⌘ Questions marker for the Clipboard tab.
- **`sc writes`**: at session start, tells the session which changes you made from Space Command in the last hour.
- **`sc answers`**: at session start and on each prompt, delivers the answers sent with the app's Send to Session.
- **`/space-command:agent-map`**: copies a map of the running sessions.

Without the plugin, Send to Session never delivers: the answer files pile up in `~/Library/Application Support/Space Command/answers/`. A quick check: if that folder holds files older than a few minutes while sessions are active, the plugin isn't loaded (see `/plugin`, or `~/.claude/plugins/installed_plugins.json`).

## Setup

Claude Code reads commands, skills and hooks from `~/.claude/`. Don't clone this repo over an existing `~/.claude/`, as that replaces your own settings and history. Instead:

1. Clone it somewhere else, e.g. `~/src/warped-claude`.
2. Copy or symlink the folders you want into `~/.claude/` (`commands/warped`, `skills/blog-writing`, and so on).
3. Treat `CLAUDE.md` as an example to adapt. It's full of my own rules, names and sites.

The vault: and eat: commands expect an Obsidian vault. The warped: and mx: commands work anywhere.
