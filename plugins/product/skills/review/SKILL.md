---
name: review
description: Review a product document (strategy, brief, PRD, decision record, roadmap, status update, research summary, metrics review, release plan, release notes and launch, or retrospective) against its skill's "Done when" check and the product-writing checklist, and give a verdict, a score out of 10 with its deductions, the issues ranked by severity, and what changed since the last pass. Use when invoked via /product:review, or when asked to "review this brief", "check my PRD", "is this spec ready", or give feedback on a product doc.
---

# Product review

Reviews one product document for whether it's ready for its readers. Weigh findings by their effect on that, not by count.

## Input

- A file path, a folder, or a document pasted in the conversation. Nothing given and nothing visible: ask for it. Linked documents (the parent brief, PRDs, research) are found in the project's product folder: the `Product docs:` line in its `CLAUDE.md`, or `docs/product/`.
- **Find its type** from the file name, its title, or its sections: strategy, brief, PRD, decision record or bet, roadmap, status update, research summary, metrics review, release plan, release notes and launch, retrospective. Anything else (an RFC, an analysis) gets only the product-writing checks. Unsure: ask.
- **Load the standard**: that type's skill (`/product:strategy`, `/product:brief`, `/product:prd`, `/product:decision`, `/product:roadmap`, `/product:status`, `/product:research`, `/product:metrics`, `/product:release`, `/product:launch`, `/product:retro`) for its › Done when and template, `product-writing` for its anti-patterns and review checklist, and `/product:lead` for the principles.
- **Last pass**: if an earlier review of this document is in the conversation, or the user points to one, compare against it. If the document is in git, its log and diff since then show what changed.

## Checks

1. **Done when**: each item of the type's check, passed or not. A missing required section is blocking.
2. **Altitude and size**: right for its readers and its type. Size is never blocking. A strategy, brief, release plan or launch file past about two pages, or a PRD past about five, loses points by how far over (› Score), with a suggested split. A PRD covering more than one part is "should fix". A status runs a page per audience, and release notes a page. Too large is the usual failure.
3. **Evidence and measures**: evidence carries its rank (truth, fact, conjecture, idea); measures are real value (time-to-value, amount-of-value), not theatre; PRD measures trace to the brief's goals.
4. **Decisions**: no two contradict; scope matches the solution; each names who and when; each links to its discussion; reversible calls aren't stuck waiting for consensus.
5. **Open questions**: each is blocking (answering it changes the design), not blocking, or stale (answered elsewhere in the document: move it to decisions).
6. **Phases**: where there are phases, each ships on its own, dependencies flow forward, boundaries are clear, and they match the scope. Where there are none, say if phasing would help.
7. **Freshness**: a roadmap whose refresh-by date has passed, or whose last update is older than its cadence (per sprint or per status cycle unless the project set another), is stale: "should fix". A status that doesn't say what changed since the previous one for its audience misses its check.
8. **Consistency and links**: tables, sketches and prose agree; terms are used one way; links to the parent brief, PRDs, research and decisions exist and go both ways. Roadmap items each link to a strategic intent in `strategy.md`, and a strategy's intents list what serves them; an item serving no intent is "should fix". A strategy showing signs of bad strategy (fluff, goals posing as strategy, skipping the challenge) is blocking.
9. **Copy**: `product-writing`'s anti-patterns and its review checklist, Canadian spelling, few dashes.

## Score

Out of 10, simple enough to explain in a line. Start at 10 and deduct:

| Finding | Deduction |
|---|---|
| Each blocking issue | 2 |
| Each should-fix issue | 1 |
| Nits | none |
| PRD over five pages: up to 6 / up to 7.5 / past 7.5 | 1 / 2 / 3 |
| Strategy, brief, release plan or launch file over two pages: up to 2.5 / up to 3 / past 3 | 1 / 2 / 3 |

A page is about 500 words, tables and sketches aside. Size counts once, in its own row, not again as an issue. The floor is 0.

| Score | Means |
|---|---|
| 9 to 10 | Ready for its readers |
| 7 to 8 | Close: a few fixes |
| 4 to 6 | Needs work before it goes out |
| 0 to 3 | Rethink it: the problem, scope or structure is off |

The verdict and the score agree, except that any blocking issue means it isn't ready, whatever the score.

## Output

In the conversation:

```
### Verdict
<One sentence: ready, close, or needs work, and the main reason.>

### Score: <N>/10
<Each deduction in a line: "-2 blocking: <issue>", "-1 brief at about 2.7 pages". Or "No deductions.">

### Issues
**Blocking** (not ready until fixed)
1. [<check>] <issue>. <fix, if it's clear>
**Should fix**
1. [<check>] <issue>. <fix, if it's clear>
**Nits**
1. [<check>] <issue>.

### Since last pass
<The last score and this one; resolved issues in a line each. Leave out on a first pass.>
```

On a repeat pass, mark each issue **New** or **Persists**. Leave out checks that found nothing.

## Rules

- Point to the problem; suggest an edit only when the fix is clear. Don't rewrite sections.
- A strong document gets a short review. Don't pad.
- Content over template: different headings or order are fine if the content is there.
- A gap the author may have left on purpose is a question, not a directive.
- Write the review by `product-writing`'s rules too.
