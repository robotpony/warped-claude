---
name: review
description: Review a product document (brief, PRD, decision record, roadmap, status update, research summary or metrics review) against its skill's "Done when" check and the product-writing checklist, and give a verdict, the issues ranked by severity, and what changed since the last pass. Use when invoked via /product:review, or when asked to "review this brief", "check my PRD", "is this spec ready", or give feedback on a product doc.
---

# Product review

Reviews one product document for whether it's ready for its readers. Weigh findings by their effect on that, not by count.

## Input

- A file path, a folder, or a document pasted in the conversation. Nothing given and nothing visible: ask for it. Linked documents (the parent brief, PRDs, research) are found in the project's product folder: the `Product docs:` line in its `CLAUDE.md`, or `docs/product/`.
- **Find its type** from the file name, its title, or its sections: brief, PRD, decision record, roadmap, status update, research summary, metrics review. Anything else (an RFC, an analysis) gets only the product-writing checks. Unsure: ask.
- **Load the standard**: that type's skill (`/product:brief`, `/product:prd`, `/product:decision`, `/product:roadmap`, `/product:status`, `/product:research`, `/product:metrics`) for its › Done when and template, `product-writing` for its anti-patterns and review checklist, and `/product:lead` for the principles.
- **Last pass**: if an earlier review of this document is in the conversation, or the user points to one, compare against it. If the document is in git, its log and diff since then show what changed.

## Checks

1. **Done when**: each item of the type's check, passed or not. A missing required section is blocking.
2. **Altitude and size**: right for its readers and its type. A brief past two pages is blocking. A PRD covering more than one part, or past about five pages, is "should fix", with a suggested split. A status runs a page per audience. Too large is the usual failure.
3. **Evidence and measures**: evidence carries its rank (truth, fact, conjecture, idea); measures are real value (time-to-value, amount-of-value), not theatre; PRD measures trace to the brief's goals.
4. **Decisions**: no two contradict; scope matches the solution; each names who and when; each links to its discussion; reversible calls aren't stuck waiting for consensus.
5. **Open questions**: each is blocking (answering it changes the design), not blocking, or stale (answered elsewhere in the document: move it to decisions).
6. **Phases**: where there are phases, each ships on its own, dependencies flow forward, boundaries are clear, and they match the scope. Where there are none, say if phasing would help.
7. **Freshness**: a roadmap whose refresh-by date has passed, or whose last update is older than its cadence (per sprint or per status cycle unless the project set another), is stale: "should fix". A status that doesn't say what changed since the previous one for its audience misses its check.
8. **Consistency and links**: tables, sketches and prose agree; terms are used one way; links to the parent brief, PRDs, research and decisions exist and go both ways.
9. **Copy**: `product-writing`'s anti-patterns and its review checklist, Canadian spelling, few dashes.

## Output

In the conversation:

```
### Verdict
<One sentence: ready, close, or needs work, and the main reason.>

### Issues
**Blocking** (not ready until fixed)
1. [<check>] <issue>. <fix, if it's clear>
**Should fix**
1. [<check>] <issue>. <fix, if it's clear>
**Nits**
1. [<check>] <issue>.

### Since last pass
<Resolved issues in a line each; leave out on a first pass.>
```

On a repeat pass, mark each issue **New** or **Persists**. Leave out checks that found nothing.

## Rules

- Point to the problem; suggest an edit only when the fix is clear. Don't rewrite sections.
- A strong document gets a short review. Don't pad.
- Content over template: different headings or order are fine if the content is there.
- A gap the author may have left on purpose is a question, not a directive.
- Write the review by `product-writing`'s rules too.
