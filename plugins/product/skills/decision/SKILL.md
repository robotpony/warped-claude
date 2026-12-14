---
name: decision
description: Record a product decision (context, options, the call, who decided and when, whether it's reversible, who disagreed and committed, links), as a section in a brief or PRD or as a standalone record, and record a bet on which briefs get funded this cycle, or set up a project's responsibility matrix for who decides what. Use when invoked via /product:decision, or when asked to "record this decision", "write up the call on…", "who decides what on this project", "which briefs are we betting on", or after a call gets made in discussion.
---

# Decision record

One decision: what was decided, why, by whom, and how hard it is to undo. Follow `/product:lead` › Decisions and `product-writing`. The template is `template.md` beside this file.

## Section or record

- **Default: a section** in the brief or PRD the decision affects: the call in a sentence or two, stamped "(<who>, <YYYY-MM-DD>)", with a link to the discussion.
- **A standalone record** in `<deliverable>/decisions/<NNN>-<slug>.md` when the call spans several documents, reverses an earlier one, was contested, or needs its options laid out. The brief or PRD section then links to it.
- In a commander-run project, follow its table of where decisions go; a product decision record is the long form of a product call, not a second home for it.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Find the documents the decision touches.
2. Get the call, who made it and when. If nobody has decided yet, this isn't a record: write it as an open question with a recommendation, for whoever decides (check the responsibility matrix if there is one).
3. Fill the record: context, options, the call, reversibility, who disagreed and committed, links. Keep it under a page.
4. Update the brief or PRD section to link to it. If the call changes an earlier decision, edit that one in place with the new date, and note the old call in a line if it still explains something.

## Bet

A bet decides which shaped briefs get funded this cycle (Shape Up's betting table). Save it as `bets/<cycle>.md` at the top of the folder, from the bet part of `template.md`. It gives the dates of the cycle and of the cooldown after it. For each brief bet on: its appetite and who placed the bet. The **circuit breaker** holds: work stops when it reaches its appetite unless someone bets on it again. There's no automatic extension. Briefs not bet on aren't queued: there's no backlog. They go back to be reshaped or are dropped, and can be pitched again in a later cycle. Each brief that's bet on links to the bet.

## Responsibility matrix

Optional, one per project, in `responsibilities.md`. It sets who decides each kind of call before the calls come up. Start from the default split, product owning the why and priority trade-offs and engineering owning implementation trade-offs, and adjust with the user. The table is in `template.md`.

## Done when

1. The call is stated in the first lines, plainly.
2. Context says why a decision was needed, in a few lines.
3. Options are listed briefly, including the one chosen.
4. Who decided and when are named, not passive.
5. Reversibility is stated: easy, costly or one-way.
6. Anyone who disagreed and committed is named, with their view in a line.
7. It links to the discussion and the documents it affects, and they link back.
8. It's under a page.
9. A bet names each funded brief with its appetite and who bet, states the circuit breaker, and says what happens to the briefs left out (reshape or drop, not queue).
