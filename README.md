# Warped Claude

My Claude Code setup for technical writing, blogging, and side projects: commands, skills and hooks, packaged as a plugin marketplace, plus the global rules every session loads.

## Install

You need Claude Code, `git` and `jq`.

```sh
git clone git@github.com:robotpony/warped-claude.git ~/projects/claude/warped-claude
cd ~/projects/claude/warped-claude
./install.sh                              # dry run: shows what it would do
./install.sh --apply --with-space-command
./install.sh --check                      # confirms it all works
```

Clone anywhere outside `~/.claude`. `install.sh` adds this folder as the `warped-claude` marketplace, installs and enables the six plugins for your user, and links `home/CLAUDE.md` and `home/rules` into `~/.claude`. A real file already there is replaced only if it matches; otherwise it's moved to `<name>.backup-<time>` and the script says so. Running it again skips what's done. Every option is a dry run until you add `--apply`.

- `--with-space-command` also installs the Space Command plugin (see Space Command below). Leave it off if you don't use the app.
- `--github` adds this marketplace from GitHub instead of the folder. Plugins then load from a cached copy, so a change only reaches them after its version in `plugin.json` goes up and `claude plugin update` runs.

`settings.json` stays per machine; `./install.sh --settings` fills in the defaults (see Check, settings and repair). `home/CLAUDE.md` is full of my own rules, names and sites, so adapt it before using it yourself.

## How it's organized

```
.claude-plugin/marketplace.json   the warped-claude marketplace, listing the plugins below
plugins/
  warped/      Blog writing (warpedvisions.org), with the blog-writing skill
  mx/          Software engineering commands
  vault/       Obsidian vault utilities
  eat/         Recipe vault helpers
  commander/   The commander pattern for multi-agent projects (install, lead), and the hooks
  product/     Product management: briefs, PRDs, decisions, roadmaps, status, review, with the product-writing skill
home/
  CLAUDE.md               my global rules, linked to ~/.claude/CLAUDE.md
  rules/                  more global rules (site ports), linked to ~/.claude/rules
  settings.example.json   a starting point for ~/.claude/settings.json
install.sh     sets up, checks, repairs or removes all of this
```

Commands run as `/plugin:command`, so `/mx:bug the export drops the last row`. Skills take the plugin's name as a prefix too: `/warped:blog-writing`, `/product:brief`, `/commander:lead`. Skills also load on their own when a task matches them.

`~/.claude` keeps only Claude Code's own state (settings, history, installed plugins) and the two links into `home/`. Editing the global rules from any session changes them here.

## Space Command

[Space Command](https://space-command.ca) is my Mac panel and menu bar app that gathers the tasks, ideas and posts from my project folders and notes into one place. Its Clipboard tab files anything copied with a ␣⌘ marker line under the right project, and several pieces here hand work to it. Its own plugin, `space-command@space-command` (from the space-command-app repo), is part of the standard setup. It provides:

- **copy-questions**: hooks that copy a turn's numbered questions with the ␣⌘ Questions marker for the Clipboard tab. Don't also wire a copy-questions hook in `settings.json`, or questions get copied twice.
- **`sc writes`**: at session start, tells the session which changes you made from Space Command in the last hour.
- **`sc answers`**: at session start and on each prompt, delivers the answers sent with the app's Send to Session.
- **`/space-command:agent-map`**: copies a map of the running sessions.

Without the plugin, Send to Session never delivers, and the answer files pile up in `~/Library/Application Support/Space Command/answers/`. If that folder holds files older than a few minutes while sessions are active, the plugin isn't loaded: `./install.sh --check` warns when it's missing.

## Editing the plugins

The marketplace is this folder, so the plugins load in place from `plugins/`. An edit here shows up in the next session, or after `/reload-plugins` in a running one, with no install step or version bump. Pull in this folder to pick up changes made on another machine.

## Check, settings and repair

- `./install.sh --check` checks that the six plugins are installed and enabled from this folder, the two links point into `home/`, `~/.claude` has no `.git`, and the commit message hook refuses a Claude trailer. It exits non-zero if any check fails, and only warns if Space Command is missing.
- `./install.sh --settings` merges `home/settings.example.json`'s attribution, force-push denies and plugin list into `~/.claude/settings.json`. It only adds: an existing value stays, even where the example differs. The dry run prints the diff; `--apply` backs the file up first, or creates it if it's missing.
- To repair, run `./install.sh --apply` again. It redoes only what's missing.

## Remove

`./install.sh --remove --apply` removes the two links (only if they point into this repo), uninstalls the six plugins and removes the marketplace. It leaves `settings.json` and the Space Command plugin alone.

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

## product: Product management

Skills for product work, each producing one artifact with a template and a "Done when" check. They follow the principles in `/product:lead` and the voice in `product-writing`. Artifacts go in `docs/product/` by default; a `Product docs:` line in the project's `CLAUDE.md` names another folder.

| Skill | What it does |
|-------|-------------|
| `/product:lead` | The principles, how the artifacts connect, where they live, and how they fit the commander's files. |
| `/product:strategy` | The product strategy: vision, Rumelt's kernel (diagnosis, guiding policy, coherent actions) and the strategic intents the roadmap and briefs trace to. |
| `/product:brief` | A brief for one deliverable, about two pages: problem, evidence, why now, appetite, solution outline, the four risks, rabbit holes, no-gos, goals. |
| `/product:prd` | Requirements for one part of a brief: research, MVP options, RFC 2119 requirements, phases, measures. |
| `/product:decision` | A decision record, a bet on which briefs get funded this cycle (with the circuit breaker), and an optional responsibility matrix for who decides what. |
| `/product:roadmap` | Now, next and later by outcome, each item linked to a strategic intent, with a language check, refreshed each sprint or status cycle. |
| `/product:status` | A status update: TL;DR and RAG first, what changed since the last one, then a section per audience, with an optional hill chart for engineering. |
| `/product:research` | A research summary: findings ranked truth, fact, conjecture or idea, with quotes and sources, ready for a brief; optionally an opportunity solution tree and assumption tests when exploring. |
| `/product:metrics` | A metrics review after launch: measures against actuals, real value apart from theatre numbers, and keep, change or drop. |
| `/product:release` | A release plan: what ships, gates and sign-off, risks, rollout, rollback, comms, and the metrics check date. |
| `/product:launch` | Release notes in plain English for users (what's new, what changed, what to do, known issues) and the launch-day checklist. |
| `/product:retro` | A short retrospective: keep, change and drop, grounded in the period's facts, each change with an owner. |
| `/product:review` | Reviews any of the above against its own check and the writing rules: a verdict, a score out of 10, ranked issues, and changes since the last pass. |

### Typical flow

`/product:strategy` > `/product:research` > `/product:brief` > `/product:prd` for each part > `/product:review` > revise > build > `/product:release` > `/product:launch` > ship > `/product:metrics` > `/product:retro`. `/product:decision` as calls get made, and for each cycle's bet; `/product:roadmap` under the strategy and `/product:status` on top.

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
- **`product-writing`** (product plugin): Rules for product briefs, PRDs, analyses, decision docs, RFCs and status updates, with anti-patterns and a review checklist. Influenced by Paul Graham, John Carmack and RFC style. Used by the product skills, `/mx:content-check` and `/mx:research`.

The recipe-writing skill lives in the cookbook repo (not-a-chef), under `.claude/skills/`. `/mx:content-check` looks there first.

## commander: Multi-agent projects

The commander (team lead) pattern: one session keeps the docs and briefs a background agent per lane, the user makes the calls, and agents commit and push their own work.

- **`/commander:install`**: sets a project up for it, with `CLAUDE.md` › Sessions, the common files from its `templates/`, the settings snippet and copies of the two commit hooks.
- **`/commander:lead`**: runs a project as its commander: roles and lanes, goals, how agents run, questions, briefing and reviewing agents, and lessons learned.
- **The commit message hook** (`plugins/commander/hooks/check-commit-message.sh`): refuses a commit whose message credits Claude. The plugin runs it on every Bash call in every project. This copy is the source: fix it here, then copy it out to the projects that keep their own (`home/CLAUDE.md` › Multi-agent projects says how to find them).
- **The commit scope hook** (`hooks/check-commit-scope.pl`): refuses `git add -A`, `git add .`, `git commit -a` and a commit that names no files, and says what to run instead. `/commander:install` copies it into projects too, with `ShellCommands.pm`, which it needs beside it.
- **The screen hook** (`hooks/check-screen-apps.pl`): asks before a command that types, clicks or takes a screenshot, opens or quits an app, or touches the Keychain. Opening a page in Chrome doesn't ask. It runs from the plugin only.
- **The questions panel** (`skills/lead/questions-panel.js`): a side panel for a mock's questions, to copy beside a project's mocks.

Test the two newer hooks with `bash plugins/commander/tests/test-hooks.sh`.

## Global rules

- **`home/CLAUDE.md`**: rules loaded in every session: site footers, names, AI image approval, docs for review, questions in mocks, clipboard handoffs, commits, and how multi-agent projects run.
- **`home/rules/site-ports.md`**: one fixed dev-server port per site, so previews don't stop each other.

The vault and eat commands expect an Obsidian vault. The warped and mx commands work anywhere.

MIT licensed: see `LICENSE`.
