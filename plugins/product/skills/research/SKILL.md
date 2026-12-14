---
name: research
description: Write a research summary of what interviews, data, support tickets or feedback say about a problem, ranking each finding as truth, fact, conjecture or idea, flagging narrow points of view, keeping quotes with their sources, and feeding the brief's evidence table. Use when invoked via /product:research, or when asked to "summarize these interviews", "what does the feedback say about…", "pull together the research on…", or gather evidence for a brief. Also maps an opportunity solution tree and assumption tests when exploring.
---

# Research summary

What the evidence says about one problem or question, ranked so a brief can lean on it. Follow `/product:lead` › Problem first and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). The summary goes in `<deliverable>/research/<slug>.md`. Ask which deliverable if it isn't clear; with no brief yet, the research can come first.
2. **Set the question**: what we're trying to learn, in one line. Research without a question turns into a pile of quotes.
3. **Gather the sources** the user points to or pastes: interview notes, transcripts, data exports, tickets, survey results, reviews. For many or long sources, use subagents and keep only their findings. List each source with what it is, how many people or records, and when.
4. **Draw out findings.** Each finding is one claim, with its rank (truth, fact, conjecture, idea), the sources behind it, and how many. Count before you characterize: "14 of 20 tickets" over "many users".
5. **Keep quotes with their sources**, exact and short, only where they show the finding better than a summary can. Never stitch quotes together or tidy their meaning.
6. **Flag narrow points of view**: a finding resting on one customer, one segment, one team or the people in the room. Say who's missing, and keep its rank at conjecture until it's tested more widely.
7. **Name the gaps**: what the sources can't answer, and what research would.
8. **Feed the brief**: list the findings ready for the brief's evidence table, with rank and source. If the brief exists, offer to add them and link back to this summary.

## Exploring: opportunities and assumption tests

Optional, for when the work is exploring a problem rather than summarizing sources (Teresa Torres, *Continuous Discovery Habits*). Add both sections from the template:

- **Opportunity solution tree**: the desired outcome at the top (from the brief's goals or the strategy's intents), then the opportunities (user needs and pains, from the findings), then candidate solutions under each, then the assumption tests under each solution. Write it as an indented list. Compare solutions within one opportunity, not across the tree.
- **Assumption tests**: this is how conjecture becomes fact. For each assumption a solution rests on, give its current rank, the cheapest test that would tell us (a few interviews, a prototype, a fake door, a data pull), and the result that would move it up a rank, or down. Test the riskiest, least-known assumptions first. Results come back into Findings with their new rank.

## Done when

1. It states the question in one line, and the answer up top.
2. Every source is listed with what it is, its size and its date.
3. Each finding is one claim with its rank and its sources, counted where it can be.
4. Quotes are exact and short, each with its source.
5. Narrow points of view are flagged, with who's missing.
6. Gaps are named, with what would fill them.
7. Findings for the brief's evidence table are listed, and the brief links back (or no brief exists yet).
8. It interprets only as far as the evidence goes, and marks where it goes further.
9. When exploring: the tree runs from one outcome to opportunities, solutions and tests, and each assumption has its rank, the cheapest test and the result that would move it.
