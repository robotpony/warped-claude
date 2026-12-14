---
name: brief
description: Write a product brief (a Shape Up style pitch) for one deliverable, about two pages, covering the problem, who has it and the evidence, why now, appetite, a solution outline, its four risks, rabbit holes, no-gos, goals and measures, open questions, and links to research and PRDs. Use when invoked via /product:brief, or when asked to "write a brief for…", "pitch this idea", "frame this problem", or start a new feature or project from an idea.
---

# Product brief

The first page of any deliverable: whether it's worth doing, and in what shape. One brief per deliverable. Follow `/product:lead` for the principles and `product-writing` for the voice. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Check for an existing brief on this deliverable; if there is one, update it rather than start another.
2. **Get the problem before the solution.** Ask what's broken or missing, for whom, and what happens if nothing changes. If the user starts with a solution, ask what problem it solves, and write that first.
3. **Gather the evidence.** Read what the user points to (research notes, data, tickets, pasted feedback). Give each item its rank: truth, fact, conjecture or idea. Note where the evidence comes from a narrow group. For a pile of raw sources, run `/product:research` first and take its findings.
4. **Set the appetite** with the user: how much time this is worth (Shape Up's small batch of a week or two, or big batch of about six weeks, or the team's own cycle). Appetite is a budget that shapes the solution, not an estimate of it.
5. **Outline the solution** at a rough level: the main pieces and how they connect, enough to show it fits the appetite. Leave detail to the PRDs. An ASCII sketch only if it helps.
6. **Name the four risks** (Cagan), a line each with what we know and how we'd test it: value (will they want it), usability (can they use it), feasibility (can we build it in the appetite), viability (does it work for the business: cost, legal, sales, support). Then **rabbit holes and no-gos**: the risky unknowns to settle or avoid, which are the feasibility detail, and what's deliberately out.
7. **Set goals and measures**: what changes for users and the business, measured as time-to-value or amount-of-value. Say when the measures get checked after launch; `/product:metrics` does that check.
8. **Draft**, then check against › Done when. Ask the user the open questions as numbered questions, each with a recommendation.

## About two pages

The target is two pages, about 1,000 words, links and tables of links aside. Some problems need slightly more: going a little over is fine when the problem needs it, and the brief says why in a line under its summary. Well past it (three pages or more), don't trim it into a wall of shorthand: move detail out. Research goes in `research/`, requirements go in PRDs, long decisions go in decision records. If it still doesn't fit, the deliverable is probably two; suggest how to split it and ask. Review scores a brief down the further it runs past two pages, but never blocks it for size.

## Done when

1. The problem is stated before any solution, in the reader's terms.
2. Who has it is specific, and each piece of evidence carries its rank and source.
3. Why now is a real reason (a change, a cost, a window), not urgency for its own sake.
4. Appetite is set, and the solution outline fits it.
5. The four risks each have a line on what we know and how we'd test it; rabbit holes and no-gos are named.
6. Goals measure real value (time-to-value, amount-of-value), not theatre, with a check after launch.
7. Decisions are sections that link to their discussion, each stamped with who and when.
8. Open questions are numbered, each with a recommendation.
9. It links to its research and PRDs (or says none exist yet).
10. It's about two pages; if it runs over, it says why in a line.
