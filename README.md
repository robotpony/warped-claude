# Warped Claude

My Claude Code setup for technical writing, blogging, and side projects: commands, skills and a hook, packaged as a plugin marketplace, plus the global rules every session loads.

## How it's organized

```
.claude-plugin/marketplace.json   the warped-claude marketplace, listing the plugins below
plugins/
  warped/      Blog writing (warpedvisions.org), with the blog-writing skill
  mx/          Software engineering commands, with the product-writing skill
  vault/       Obsidian vault utilities
  eat/         Recipe vault helpers
  commander/   The commander pattern for multi-agent projects (install, lead), and the commit hook
home/
  CLAUDE.md               my global rules, linked to ~/.claude/CLAUDE.md
  rules/                  more global rules (site ports), linked to ~/.claude/rules
  settings.example.json   a starting point for ~/.claude/settings.json
install.sh     adds the marketplace, installs the plugins, makes the links
migrate.sh     moves the old repo out of ~/.claude, then runs install.sh
```

Commands run as `/plugin:command`, so `/mx:bug the export drops the last row`. Skills take the plugin's name as a prefix too: `/warped:blog-writing`, `/mx:product-writing`, `/commander:lead`. Skills also load on their own when a task matches them.

`~/.claude` keeps only Claude Code's own state (settings, history, installed plugins) and the two links into `home/`. Editing the global rules from any session changes them here.

Several pieces hand work to [Space Command](https://space-command.ca), my Mac panel and menu bar app that gathers the tasks, ideas and posts from my project folders and notes into one place. Its Clipboard tab files anything copied with a ␣⌘ marker line under the right project. Its own plugin (`space-command@space-command`, from the space-command-app repo) copies a turn's numbered questions and maps running sessions with `/space-command:agent-map`; install it beside these.

## Setup

You need Claude Code and `jq`.

1. Clone this repo somewhere outside `~/.claude`, say `~/projects/claude/warped-claude`.
2. Run `./install.sh` to see what it would do, then `./install.sh --apply`.

`install.sh` adds this folder as the `warped-claude` marketplace, installs and enables the five plugins for your user, and links `home/CLAUDE.md` and `home/rules` into `~/.claude`. If a real file is already there, it's replaced only if it matches; otherwise it's moved to `<name>.backup-<time>` and the script says so. Running it again skips what's done. Pass `--github` to add the marketplace from GitHub (robotpony/warped-claude) instead of the folder.

Because the marketplace is a local folder, edits to a plugin here load in the next session. `settings.json` stays per machine; copy what you want from `home/settings.example.json`. `home/CLAUDE.md` is full of my own rules, names and sites, so adapt it before using it yourself.

### Moving from the old layout

This repo used to be cloned straight into `~/.claude`. On a machine still set up that way:

1. Commit and push anything left in `~/.claude`.
2. Clone this repo somewhere else, as above.
3. Run `./migrate.sh` to see the plan, then `./migrate.sh --apply`.

`migrate.sh` stops if `~/.claude` has uncommitted or unpushed work. It moves the old repo's tracked files and `.git` into `~/.claude-repo-<date>/`, leaving `settings.json`, `projects/`, `plugins/` and the rest of Claude Code's state where they are, then runs `install.sh --apply`. It ends with the checks to run and how to roll back. If `settings.json` still runs the commit hook from the old path, it says so: remove that entry by hand, since the commander plugin runs the hook now.

## warped: Blog writing

Commands for drafting and publishing posts on warpedvisions.org. All follow the voice and style rules in the plugin's `blog-writing` skill.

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

These define the quality standards the commands reference. They load on demand: invoked directly (`/warped:blog-writing`), pulled in by a command, or picked up from context.

- **`blog-writing`** (warped plugin): Voice, tone and style rules for the blog. Canadian English, minimal em-dashes, no corporate jargon. Used by the warped commands. `reference.md` beside it covers themes and post types.
- **`product-writing`** (mx plugin): Rules for product briefs, PRDs, analyses, decision docs, RFCs and status updates, with anti-patterns and a review checklist. Influenced by Paul Graham, John Carmack and RFC style. Used by `/mx:content-check` and `/mx:research`.

The recipe-writing skill lives in the cookbook repo (not-a-chef), under `.claude/skills/`. `/mx:content-check` looks there first.

## commander: Multi-agent projects

The commander (team lead) pattern: one session keeps the docs and briefs a background agent per lane, the user makes the calls, and agents commit and push their own work.

- **`/commander:install`**: sets a project up for it, with `CLAUDE.md` › Sessions, the common files from its `templates/`, the settings snippet and a copy of the commit hook.
- **`/commander:lead`**: runs a project as its commander: roles and lanes, goals, how agents run, questions, briefing and reviewing agents, and lessons learned.
- **The commit hook** (`plugins/commander/hooks/check-commit-message.sh`): refuses a commit whose message credits Claude. The plugin runs it on every Bash call in every project. This copy is the source: fix it here, then copy it out to the projects that keep their own (`home/CLAUDE.md` › Multi-agent projects says how to find them).

## Global rules

- **`home/CLAUDE.md`**: rules loaded in every session: site footers, names, AI image approval, clipboard handoffs, commits, and how multi-agent projects run.
- **`home/rules/site-ports.md`**: one fixed dev-server port per site, so previews don't stop each other.

The vault and eat commands expect an Obsidian vault. The warped and mx commands work anywhere.
