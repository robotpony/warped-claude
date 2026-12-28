# Mocks: what works and what doesn't

Patterns from the first project's ~90 static HTML mocks (October–December 2026), kept because they held up or because they failed in review. Read this before making or reviewing a mock. Add to it when a mock teaches something new.

## The form

- **Static HTML in `docs/design/mocks/`, opened from disk or a tiny local server.** No build step, no framework, so any agent can write one and the user can open it anywhere. Git history is the record of how each evolved.
- **One shared stylesheet, linked, never copied.** A `sketch.css` (palette, type, the app's common parts) that every mock links, so one change reaches them all. Shared templates and behaviour go in `.js` files beside it, loaded with plain `<script src>`, so pages still open from disk.
- **A mock's own styles come after the link and are scoped to it.** Shared class names leaked into new mocks (a round `.mark`, a spread-out `.acts`) and drew the wrong thing; a shared `data-` attribute name broke another page's script. Give mock-only parts their own names.
- **An index page** (`mocks/index` or a UX page) lists every mock, each marked Current, Decided or Superseded (and by what). When one big sketch page grew too long, splitting it into one page per area, with the index linking them, fixed it.
- **Query switches for variants that stay on one page**: `?theme=light`, `?final` (locked to the decisions, switches hidden), `?callouts`, so a link can open the exact version under review.

## What works

- **Real content, not metaphors or lorem ipsum.** Mocks drawn from real (or realistic demo) files and data read at once. A clever metaphor (recipe cards for task files) confused; showing the actual file did the job. Show, don't tell.
- **Alternatives side by side, as full screens, at the moment that matters.** Drawing A, B and C next to each other at the point of decision (say, the instant a phase finishes) beats one screen with switches.
- **Now beside proposed.** For a rework, wording pass or slimming, put today's version next to the new one, row by row, each with Yes / No.
- **The output beside the UI.** When a control writes a file, show the file next to the mock, updating live, so the user sees exactly what gets written.
- **Real sizes and both themes.** Draw at the real widths (the narrowest, the default, the widest) and in light and dark; say whether things fit. Check contrast where colour carries meaning.
- **Questions in a side panel.** Each mock says at the top what it's for and which questions it answers. The questions themselves go in a panel fixed to the side of the page, never in a section at its end, so the user answers while looking at the part each one is about. The panel folds to a slim tab with the answered count ("Questions 3/10"), shows each question with its choices (the recommended one outlined, never preselected) and a text box, links each to its part of the page, keeps answers across reloads, and has a Copy Answers button that copies plain "1. Yes" lines to paste back. Every question takes a written answer, instead of a choice or as a note on one: the choices are never the only way to answer (Bruce, 2026-12-27). Use `questions-panel.js`, beside this file: copy it into the project's mocks folder, load it with `<script src="questions-panel.js"></script>`, and call `QuestionsPanel.mount({…})` (the comment at its top shows how). A project keeps one copy, shared by all its mocks.
- **Rounds, named.** "Round 1", "round 1b", "round 2" in the mock's heading and the commit, revised in place from the user's notes, so the history reads in git.
- **One page to confirm against.** Once decisions settle across several mocks, a single page that embeds them with `?final`, lists what's decided, and keeps only the open questions as live choices.
- **Mark it decided, keep it.** A decided mock stays as the record, marked in its design file and the index; the decision itself goes in the design log.

## What doesn't

- **Low fidelity with subtle switches.** A rough mock whose toggles changed small things "seemed to do nothing". If the difference is small, draw the variants side by side and make the difference obvious.
- **Two pages to confirm one decision.** The user asked for one.
- **Too much in a still image.** A screenshot or teaser crowded with every control reads as noise; show the one thing that's being sold or decided.
- **Fixed dates beside generated data.** A hard-coded date drifts from shots made from relative-dated demo data. Use relative dates or leave them out.
- **Trusting one browser.** System fonts some browsers can't reach (Chrome can't use SF Pro Rounded or SF Mono from a page) change widths and wraps; leader lines and alignments landed differently in Safari and Chrome. Check layout-sensitive mocks in the browser the user will judge them in, and pin widths that must not wrap.
- **Copied styles.** A mock with its own copy of the stylesheet drifts from the rest; link the shared one.

## When a mock becomes the source

A mock can become the source of the real thing (a site's home page synced from its mock by a script). That works while the design is still moving, but keep a check that fails when they drift, and retire the sync once the design settles, so the real thing becomes the source.

## Publishing mocks

If mocks are deployed beside a site for reviewers, keep them out of search (`X-Robots-Tag: noindex`, left out of the sitemap) and unlinked from the public pages.
