---
name: status
description: Write a status update that's factual, clear and states its implications, with a two-sentence TL;DR and RAG status first, then sections for each audience that needs one (leadership, engineering and design leads, go-to-market, peer PMs), with risks surfaced early and the decisions or help needed. Asks who it's for. Use when invoked via /product:status, or when asked for a "status update for leadership", "weekly update", "progress report", "where are we on…", or an update for sales, support or another team.
---

# Status update

Factual, clear, with implications. A good update eliminates surprises, surfaces risks early, and makes clear what decisions or help are needed. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Ask who it's for**, unless the request says: one audience or several, from the table below. Ask the period it covers if it isn't obvious.
2. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). **Read the previous update for this audience**, the newest `status/*-<audience>.md`. Keep its risks, dates and asks in hand.
3. **Gather the facts** from files, not memory: the briefs' goals and measures, the roadmap, and in a commander-run project `PLAN.md`, `TODO.md`, `BUGS.md`, the changelog and `git log` for the period. Use what the user pastes. Mark anything you couldn't confirm.
4. **Set the RAG status** against the goal and date:
   - **Green**: on track for the goal and date.
   - **Amber**: at risk; a named risk or decision could move the goal or date.
   - **Red**: off track; the goal or date will move without action.
5. **Write the TL;DR**: two sentences, where we stand and what it means. Then the RAG with a line why.
6. **Say what changed since the last update**: RAG, dates, scope, and each earlier risk and ask (resolved, still open, or worse). **Catch surprises**: anything the last update didn't foreshadow (a new Red, a moved date, a risk never mentioned) goes in the TL;DR, with why it wasn't flagged sooner.
7. **Write a section for each audience asked for**, from the table. Lead each with implications, not activity. For engineering and design leads, optionally add a **hill chart** (Shape Up) for in-flight work: each scope is uphill (still figuring it out) or downhill (executing), shown as text, with which scopes moved since the last update. A scope stuck uphill across updates is a risk.
8. **Risks and asks come early.** A risk known now goes in now, with its owner. Each ask names who and by when.
9. **Save** to `status/<YYYY-MM-DD>-<audience>.md` in the folder, one file per audience, and give the text in the reply, ready to paste.
10. **Check the roadmap.** If `roadmap.md` has a refresh-by date that has passed, end the reply with a one-line offer to refresh it with `/product:roadmap`. Only offer; never edit the roadmap from here.

## Audiences

| Audience | What they care about | What they need from the update |
|---|---|---|
| Leadership and executives | Business outcomes, major timeline shifts, strategic risks | A two-sentence TL;DR, RAG status, launch date confidence, and escalations that need executive air cover |
| Engineering and design leads | Scope stability, cross-team dependencies, upcoming priorities | What's locked and what's still in discovery, dependency owners, and clear priority calls when trade-offs come up |
| Go-to-market (sales, marketing, support) | Customer-facing changes, launch readiness, enablement dates | A plain-English account of what changes for users, beta and GA dates, and when docs or training will be ready |
| Peer PMs | Overlap, shared systems, learnings from experiments | API and platform impacts, experiment results (wins or flops), and lessons that save other teams repeating mistakes |

## Done when

1. It opens with a two-sentence TL;DR and a RAG status with its reason.
2. Each section serves a named audience with what the table says they need.
3. Every claim is a fact from a source, or marked unconfirmed.
4. Implications are stated, not left to the reader.
5. Risks appear as soon as they're known, each with an owner.
6. Decisions or help needed name who and by when, or it says none are needed.
7. It says what changed since the previous update for this audience (or that there wasn't one), and anything that last update didn't foreshadow is called out with why.
8. It fits on a page per audience.
