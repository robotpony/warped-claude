---
name: roadmap
description: Write or refresh a product roadmap as now, next and later by outcome, built on the project's briefs and linked to its strategic intents, with a language check for terms stakeholders and builders might read differently and a refresh-by date. A discussion tool, not a delivery promise. Use when invoked via /product:roadmap, or when asked to "make a roadmap", "update the roadmap", "where are we going with…", or show the plan to stakeholders.
---

# Roadmap

Where we are, where we're going, and why, on one page. A roadmap is a discussion tool: it explains and visualizes, it doesn't promise dates. Its two worst failures are language skew (stakeholders and builders reading it differently) and staleness. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Read the existing `roadmap.md`, `strategy.md`, the briefs, and in a commander-run project `PLAN.md`'s goal and Path. The roadmap is built on the briefs; it doesn't restate `PLAN.md`'s build order.
2. **If refreshing**, start with what changed since the last date: what shipped, what moved, what dropped. Say so at the top.
3. **Sort by outcome**, not feature: each item is the change for users or the business, with the brief it comes from and the strategic intent it serves (from `strategy.md`). An item that serves no intent is a question for the user: drop it, or the strategy is missing something. No strategy yet: say so, and offer `/product:strategy`.
   - **Now**: being built; scope is set. Where the project places bets (`bets/<cycle>.md`), Now is exactly the current bet: every brief bet on, and nothing else.
   - **Next**: shaped or being shaped; likely after now.
   - **Later**: problems we expect to take on; not shaped.
   Confidence drops from now to later. Dates only where the user has committed to one, and say how firm.
4. **Run the language check.** List terms in the roadmap that the two audiences could read differently: product names versus code names, "done" versus "shipped" versus "launched", "beta", "platform", any acronym. Define each in a line, or replace it with the plainer word. Ask the user about terms you can't settle.
5. **Set the cadence and a refresh-by date.** Refresh every sprint, or every status cycle where there are no sprints; a month lets it drift too far. A project can set its own cadence: it's the `Cadence:` line at the top of `roadmap.md`. The refresh-by date is the end of the current sprint or cycle. When the skill runs and that date has passed, it says the roadmap is stale before anything else, and offers to refresh it.

## Done when

1. Items are outcomes, each linked to its brief (or marked "no brief yet") and to the strategic intent it serves (or the roadmap says there's no strategy yet).
2. Now, next and later are distinct, with confidence falling from now to later. Where bets are in use, Now matches the current bet.
3. Dates appear only where committed, with how firm they are.
4. The language check lists each term both audiences might misread, with its definition.
5. It shows its cadence (per sprint or per status cycle, unless the project set another), when it was last updated, and a refresh-by date that hasn't passed.
6. A refresh says what changed since the last one.
7. It fits on one page.
