---
name: retro
description: Write a short retrospective for a project, phase or release, setting out what to keep, change and drop, grounded in facts from the period (the metrics review, status history, decisions that held or reversed), with an owner for each change and the artifact or rule it updates. Use when invoked via /product:retro, or when asked to "run a retro", "what did we learn from…", "look back on the release", or close out a phase or project.
---

# Retrospective

What to keep, change and drop after a project, phase or release, from what actually happened. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Save as `<deliverable>/retro-<YYYY-MM-DD>.md`, or `retro-<YYYY-MM-DD>.md` at the top of the folder for a whole project.
2. **Set the scope**: which project, phase or release, and the period.
3. **Gather the facts** before opinions: the metrics review, the status updates from the period (what was flagged, and what surprised), decisions that held and ones that reversed, the release plan against what happened, and in a commander-run project `PLAN.md`, `BUGS.md`, the changelog and `git log`. Add what the user and the team say, marked as their view.
4. **Sort into keep, change and drop.** Each item cites the fact behind it. Feelings count when they're named as such and point to something real; an item with no fact behind it is a question to look into, not a finding.
5. **Give each change an owner** and the artifact or rule it updates: a template, a skill's rule, the responsibility matrix, `CLAUDE.md`, a checklist. A change with nowhere to live won't stick. Retro names each change; it doesn't make it. The owner does, and changes to a skill or a rule go through the user.
6. **Keep it short**: a handful of items in each list, the ones that matter most.

## Done when

1. It names the project, phase or release, and the period.
2. Every keep, change and drop item cites a fact from the period, or is marked as a view.
3. It draws on the metrics review, the status history and the decisions, where they exist.
4. Each change has an owner and the artifact or rule it updates.
5. Surprises from the period are named, with why they weren't seen sooner.
6. It fits on a page.
