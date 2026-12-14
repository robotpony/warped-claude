# Product management plugin

A `product` plugin of skills for product management work, each producing one clear artifact. It's Bruce's own take, from the roles he's had, not any one company's process (Bruce, 2026-12-13).

## Where it starts from

- **The commander skills** already cover running the work: goals and the Path in `PLAN.md`, `TODO.md`, the design log, decisions, questions, mocks, `BUGS.md`, testing, the changelog. The product plugin covers the *what and why* upstream of that, plus the artifacts that go to people outside the team.
- **`product-writing`** (in the mx plugin until 2026-12-13, now in product): voice, structure, RFC 2119 language, document types, anti-patterns, a review checklist.
- **Earlier work commands**, kept in an older clone at `~/projects/sites/warped-claude` (not in this repo's history):
  - `prd-writer`: four phases (orient, research, scope, draft), a PRD template, a quality rubric, MVP options, a calibration guide.
  - `prd:review`: a seven-point review (structure, decisions coherence, open questions, phase plan, spec and wireframe consistency, copy), with a verdict and changes since the last pass.
  - `prd:requirements`, `teardown`, `transcript-review`, `session-retrospective`.
  - `pdm:*`: weekly-log rituals, meeting summaries, task extraction, roadmap summaries and release notes, tied to one employer's vault, ClickUp and Notion.

## Proposed artifacts

Grouped by where they fall in the work. Each would be one skill: a short how-to, a template, and a check before it's done.

| Stage | Artifact | What it's for |
|---|---|---|
| Discover | Problem brief | The problem, who has it, evidence, why now, what's out of scope. The first page of any idea. |
| Discover | Research summary | What interviews, data or support tickets say, with quotes and confidence. |
| Discover | Teardown | A structured look at a product, prototype or competitor, from screenshots or a walkthrough. |
| Define | PRD | Requirements, phased, with success measures and open questions. Successor to prd-writer. |
| Define | One-pager / pitch | The case for doing it, for someone deciding whether to fund or staff it. |
| Define | Decision record | One decision, the options, the call and who made it. Pairs with the commander's decision rules. |
| Plan | Roadmap | Now / next / later, by outcome, not dates. |
| Plan | Release plan | What ships together, gates, risks, rollout and rollback. |
| Deliver | Status update | For stakeholders: progress against the goal, risks, asks. |
| Deliver | Release notes / launch | What changed for users, and the launch checklist. |
| Learn | Metrics review | Did it work: the success measures against actuals. |
| Learn | Retrospective | What to keep, change and drop, for a project or a phase. |
| Any | Review | Reviews any of the above against its own check. Successor to prd:review. |

## Questions

Phase 5, asked 2026-12-13. Recommendation first.

1. **Plugin**: a new `product` plugin (`/product:prd`, `/product:brief`), with `product-writing` moving into it from mx? Recommended: yes. mx keeps the engineering commands and points to it.
   Answer: Yes. (Bruce, 2026-12-13)
2. **Starting set**: which artifacts first? Recommended: problem brief, PRD, decision record, roadmap, status update, and review. Then the rest in a second pass.
   Answer: Yes. (Bruce, 2026-12-13)
3. **Shape**: one skill per artifact, each with a template and a done-check, plus one core skill (`/product:lead`?) holding your principles and how the artifacts connect? Recommended: yes. Plugin skills are slash commands anyway, so there's no need for separate command files.
   Answer: Yes. (Bruce, 2026-12-13)
4. **Your take**: draft each artifact from product-writing and the old prd-writer, then you mark it up? Or a short interview first, on what you've seen work and fail in your roles? Recommended: a short interview round on principles first (one batch of questions), then drafts you mark up.
   Answer: Yes, interview first. (Bruce, 2026-12-13)
5. **The old material**: reuse prd-writer's phases, rubric and MVP options, and prd:review's seven points, with anything company-specific stripped out? Recommended: yes, as the starting point for the PRD and review skills. Leave out the `pdm:` vault rituals, ClickUp and Notion.
   Answer: Yes. (Bruce, 2026-12-13)
6. **Where artifacts live in a project**: `docs/product/` (one file per brief, PRD, decision), with the commander's `PLAN.md` pointing to them? Recommended: yes. Decisions stay where the commander rules put them, and the decision record is the long form when one needs it.
   Answer: Yes, as the default; a user can choose another folder. (Bruce, 2026-12-13)
7. **Connectors**: should any skill read from tools (Linear, GitHub issues, Google Docs, Notion), or stay with files and pasted text? Recommended: files and pasted text first, with connectors as optional later.
   Answer: Yes. (Bruce, 2026-12-13)

## Interview: Bruce's take

Phase 5, round 2, asked 2026-12-13. Open questions: answers in Bruce's words become `/product:lead`'s principles, and shape each template.

8. **What a PM is for**: in the roles you've had, what did the job actually come down to when it went well? What's the one thing a PM owns that nobody else does?
9. **Problem first**: how do you know a problem is worth solving? What evidence have you trusted, and what have you learned to distrust?
10. **Specs**: what made a PRD or spec useful to the people building it, and what made one get ignored? How long is too long?
11. **Decisions**: how should decisions get made and recorded? Who decides, and what happens when people disagree?
12. **Roadmaps**: what has a roadmap been good for in your roles, and where has it done harm? Dates, outcomes, themes?
13. **Status and stakeholders**: what does a good status update do? Who reads it, and what do they need from it?
14. **Measuring**: how have you known a launch worked? Which metrics helped, and which turned into theatre?
15. **Anti-patterns**: what product habits do you want these skills to refuse or call out?
16. **Influences**: any people, books or teams whose way of working you want this to echo? (product-writing already names Paul Graham, John Carmack and RFC style.)

### Answers (Bruce, 2026-12-13)

8. **What a PM is for**: sharp problem framing, decisive prioritization, clean translation, outcome over output. Most important: a high quality product that fits the customer and business needs. We manage the problem-to-value balance, including communicating what those balances are. Scope and priority come next, once the problem is defined.
9. **Problem first**: worth solving when validated, recurring user pain intersects directly with a core business outcome. Truth > facts > conjecture > ideas. Trust real data and real feedback. Avoid narrow points of view from limited groups, or at least test them carefully.
10. **Specs**: clarity at the right altitude, which changes with the company and team topology. Size should match how we build, to a degree, and the problem itself. Too large is more common than too small, so briefs are limited (1–2 pages), with separate research, facts and more detailed requirements. Ideally a deliverable has one brief and a handful of requirement specifications (PRDs).
11. **Decisions**: decisions in briefs and PRDs can be sections, linking to discussion logs and points of view. The PM ideally decides, but there are many variations, and a responsibility matrix for a project can define how decisions work.
12. **Roadmaps**: great for explaining where we are, visualizing it, and where we're going. They're discussion tools. They need to be up to date and in a language the stakeholders and builders agree on. Language skew is one of the worst failures of a roadmap, as is staleness.
13. **Status**: factual, clear, with implications. It eliminates surprises, surfaces risks early, and makes clear what decisions or help are needed. Audiences and what each needs:

    | Audience | What they care about | What they need from the update |
    |---|---|---|
    | Leadership and executives | Business outcomes, major timeline shifts, strategic risks | A two-sentence TL;DR, RAG status, launch date confidence, and escalations that need executive air cover |
    | Engineering and design leads | Scope stability, cross-team dependencies, upcoming priorities | What's locked and what's still in discovery, dependency owners, and clear priority calls when trade-offs come up |
    | Go-to-market (sales, marketing, support) | Customer-facing changes, launch readiness, enablement dates | A plain-English account of what changes for users, beta and GA dates, and when docs or training will be ready |
    | Peer PMs | Overlap, shared systems, learnings from experiments | API and platform impacts, experiment results (wins or flops), and lessons that save other teams repeating mistakes |

14. **Measuring**: briefs outline high-level metrics and goals; PRDs help implement them. The best measures are real (signups that use the platform daily and trigger its core feature, not signups). Theatre numbers are easy (signups, weekly sign-ins). We're looking for time-to-value and amount-of-value.
15. **Anti-patterns**: product owns most of the "why" and the priority trade-offs; engineering owns implementation trade-offs. Product does more than prioritize tickets: it plays a strategy role. Consensus and alignment differ: you can disagree and still commit, especially on reversible decisions. Shipping without measuring is dangerous: you feel successful but have no proof (and when is software done on shipping?).
16. **Influences**: Shape Up is the go-to. Also *Inspired* (Marty Cagan), *Continuous Discovery Habits* (Teresa Torres), *Escaping the Build Trap* (Melissa Perri), *Good Strategy Bad Strategy* (Richard Rumelt), *Empowered* (Cagan).

## Drafts

The product plugin and its seven skills were drafted 2026-12-13 (`plugins/product/skills/`): lead, brief, prd, decision, roadmap, status, review. Gaps filled where the answers were silent, for Bruce to mark up first:

1. Definitions for each evidence rank (truth, fact, conjecture, idea), in `lead`.
2. PRD size: "one part, what one team builds in one cycle", with no page number.
3. The brief's limit as about 1,000 words.
4. Appetite sizes from Shape Up (a week or two, or about six weeks).
5. The responsibility matrix's default rows, and "when a call isn't in the table, the PM decides".
6. RAG definitions.
7. A one-month roadmap refresh default, and the language check's starter terms.
8. The "refuse or call out" list in `lead`.
9. The review's eight checks.

## Questions, round 3

Phase 5, asked 2026-12-13. Recommendation first.

17. **Evidence ranks**: rewrite the four definitions in your words? Recommended: yes, they're the heart of "problem first" and mostly filled in.
    Answer: Bruce edits `lead/SKILL.md` himself. (Bruce, 2026-12-13)
18. **PRD size**: add a soft limit of about five pages, so review can flag a sprawling PRD? Recommended: yes.
    Answer: Yes, as a soft rule. (Bruce, 2026-12-13)
19. **Product folder**: name it with a `Product docs:` line in the project's `CLAUDE.md`? Recommended: yes, since every session reads that file.
    Answer: Yes. (Bruce, 2026-12-13)
20. **Status history**: save each update to `status/<date>-<audience>.md` as well as giving the text? Recommended: yes, so "no surprises" can be checked against the last one.
    Answer: Yes. (Bruce, 2026-12-13)
21. **Roadmap refresh**: a month by default, changeable per project? Recommended: yes.
    Answer: No: refresh per sprint, or per status cycle; a month allows too much drift. (Bruce, 2026-12-13)
22. **Second pass**: research summary and metrics review next? Recommended: yes, they feed the brief's evidence and the "shipping isn't done" check.
    Answer: Yes. (Bruce, 2026-12-13)

## Suggested changes to `lead` (for Bruce, who's editing it)

From the round 3 work, 2026-12-13. Take, change or drop each.

1. Opening paragraph: list all the artifact skills: `/product:brief`, `/product:prd`, `/product:decision`, `/product:roadmap`, `/product:status`, `/product:research`, `/product:metrics`, `/product:review`.
2. › Altitude and size, the PRD bullet: "each covering one part at a size one team can build in one cycle, and about five pages at most. Past that, split it; the limit is soft."
3. › How the artifacts connect: add to the diagram "Research summary: ranked findings that feed the brief's evidence" and "Metrics review: after launch, the brief's goals against actuals". Change the sentence to: "Pick the artifact by the question: what the evidence says (research), whether to do it (brief), what exactly to build (PRD), who decided what and why (decision), where we're going (roadmap), how it's going (status), whether it worked (metrics)."
4. › Measures, "Shipping isn't done": append "`/product:metrics` is that check."
5. › Where artifacts live: add `research/<slug>.md` and `metrics-<YYYY-MM-DD>.md` under `<deliverable>/`, and note after `roadmap.md` that its `Cadence:` line sets how often it's refreshed.
6. › Refuse or call out, the roadmap line: "A roadmap that's stale (not refreshed this sprint or status cycle), or worded so stakeholders and builders read it differently."

## Questions, round 4

Phase 5, asked 2026-12-13. Recommendation first.

23. **Brief past two pages**: review calls it blocking (the brief's limit is hard; the PRD's is soft)? Recommended: yes.
    Answer: No: score it down past two pages rather than block; some problems need slightly more. (Bruce, 2026-12-13)
24. **Roadmap cadence**: set with a `Cadence:` line in `roadmap.md`, so it travels with the document? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
25. **Metrics files**: flat `<deliverable>/metrics-<date>.md`, not a folder? Recommended: yes.
    Answer: Yes, and it can change later. (Bruce, 2026-12-13)
26. **Status and roadmap**: status ends with a one-line offer to refresh the roadmap when its refresh-by date has passed? Recommended: yes, an offer, never an automatic edit.
    Answer: Yes. (Bruce, 2026-12-13)
27. **Next pass**: release plan and retrospective, of the remaining teardown, release plan, release notes and launch, retrospective and one-pager? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)

## More suggested changes to `lead` (round 4)

These add to the six above.

7. Opening paragraph: add `/product:release` and `/product:retro` before `/product:review`.
8. › Altitude and size, the brief bullet: "One brief per deliverable, about two pages. Slightly more is fine when the problem needs it, with a line saying why; review scores it down the further over it runs. Research, facts and detailed requirements live in separate documents the brief links to."
9. › How the artifacts connect: add "Release plan: what ships together, gates, rollout, rollback; sets the metrics check" and "Retrospective: keep, change, drop, from the period's facts", and add "how it gets to users (release), what we learned (retro)" to the "Pick the artifact" sentence.
10. › Where artifacts live: add `release-<name>.md` and `retro-<YYYY-MM-DD>.md` under `<deliverable>/`.
11. › Refuse or call out: "A brief well past two pages with no reason given, or a PRD covering more than one part."

## Review score (round 4)

Starts at 10: -2 per blocking issue, -1 per should-fix, nits free. Size: a brief over 2 pages loses 1 (to 2.5), 2 (to 3), 3 (past 3); a PRD over 5 loses 1 (to 6), 2 (to 7.5), 3 (past 7.5). About 500 words a page, tables and sketches aside. Bands: 9 to 10 ready, 7 to 8 close, 4 to 6 needs work, 0 to 3 rethink. Any blocking issue means not ready, whatever the score.

## Against the influences

A read of the drafts against the books in `lead` › Influences, 2026-12-13, by the claude-code commander (from memory of the books, not a fresh read).

| Influence | Where the skills match | What's missing |
|---|---|---|
| Shape Up | Appetite as a budget, the brief as a pitch, rabbit holes, no-gos, small and big batches | The betting table (choosing which shaped briefs to fund), the circuit breaker (work stops at the appetite; no automatic extension), hill charts for in-flight work, cooldown. Detailed PRDs are a deliberate departure: Shape Up leaves tasks to the team. |
| Inspired, Empowered | Outcome-based roadmap, product owning the why, problems before features | The four risks (value, usability, feasibility, viability) tackled in discovery; product vision and strategy above the roadmap; teams given problems and objectives rather than features. |
| Continuous Discovery Habits | Research ranks evidence; outcome over output | The opportunity solution tree (outcome, opportunities, solutions, assumption tests); assumption tests as the way conjecture becomes fact; a steady interview habit. |
| Escaping the Build Trap | Outcome over output, real measures, metrics review, shipping isn't done | The strategy layers (vision, strategic intents, initiatives, options); the product kata (direction, current state, next target, experiment). |
| Good Strategy Bad Strategy | The brief's problem is close to a diagnosis | The kernel (diagnosis, guiding policy, coherent actions) and the signs of bad strategy (fluff, goals posing as strategy, not facing the challenge). |

## Questions, round 5

Phase 5, asked 2026-12-13. Recommendation first.

28. **Strategy**: add `/product:strategy`, built on Rumelt's kernel (diagnosis, guiding policy, coherent actions), with Cagan's vision and Perri's strategic intents, sitting above the roadmap? Recommended: yes. It's the biggest gap: the roadmap has nothing to answer to.
    Answer: Yes. (Bruce, 2026-12-13)
29. **Four risks**: add a short risks section to the brief (value, usability, feasibility, viability), with rabbit holes as the feasibility part? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
30. **Discovery**: add an opportunity solution tree and assumption tests, folded into `/product:research` rather than a new skill, so conjecture has a way to become fact? Recommended: yes, folded in.
    Answer: Yes. (Bruce, 2026-12-13)
31. **Betting and the circuit breaker**: add a "bet" to `/product:decision` (which briefs get funded this cycle, and that work stops at the appetite unless re-bet)? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
32. **Hill charts**: let status show in-flight work as uphill (still figuring it out) or downhill (executing), in text? Recommended: yes, optional, for the engineering audience.
    Answer: Yes. (Bruce, 2026-12-13)
33. **Bad strategy signs**: add Rumelt's markers (fluff, goals posing as strategy, not facing the challenge) to `lead` › Refuse or call out? Recommended: yes, as a suggested change for your edit.
    Answer: Yes. (Bruce, 2026-12-13)

## Questions, round 6

Phase 5, asked 2026-12-13, from the round 4 drafts. Recommendation first.

34. **Score weights**: -2 per blocking issue, -1 per should-fix? Recommended: keep; "any blocking issue means not ready" covers a high score with blockers.
    Answer: Yes. (Bruce, 2026-12-13)
35. **Nits**: free? Recommended: yes, so the score stays about substance.
    Answer: Yes. (Bruce, 2026-12-13)
36. **Release plan size**: two pages, scored like a brief? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
37. **Retros**: in the deliverable folder, next to the metrics review? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
38. **Retro changes**: retro names each change with its owner but doesn't make it? Recommended: yes; skill and rule changes go through you.
    Answer: Yes. (Bruce, 2026-12-13)

## More suggested changes to `lead` (round 5)

12. › Refuse or call out: add "Bad strategy: fluff in place of a diagnosis, goals posing as strategy, or a plan that doesn't face the hard part of the problem (Rumelt)."
13. Opening paragraph and › How the artifacts connect: add `/product:strategy` above the roadmap ("Strategy: diagnosis, guiding policy, coherent actions; the roadmap answers to it"), and "what we're betting on and why (strategy)" to the "Pick the artifact" sentence.
14. › Where artifacts live: add `strategy.md` (vision, kernel, strategic intents; one per product) and `bets/<cycle>.md` (which briefs are funded this cycle) under `docs/product/`.
15. › Decisions: add "Bets fund shaped briefs one cycle at a time (Shape Up). Work stops at its appetite unless it's bet on again, and briefs not bet on go back to be reshaped or dropped: there's no backlog."
16. › Problem first: add "Conjecture becomes fact by testing it. Name the assumption, run the cheapest test that could move its rank, and record the result (`/product:research` › Exploring)."
17. › How the artifacts connect: under Brief, add "Risks: value, usability, feasibility, viability (Cagan); rabbit holes are the feasibility detail".

## Questions, round 7

Phase 5, asked 2026-12-13, from the round 5 and 6 drafts. Recommendation first.

39. **Bad strategy**: review blocks a strategy showing bad-strategy signs, rather than scoring it down? Recommended: block; a strategy that skips the diagnosis gives the roadmap nothing to answer to.
    Answer: Yes. (Bruce, 2026-12-13)
40. **Roadmap items with no intent**: should-fix, not blocking? Recommended: should-fix; often it's the strategy that's missing something.
    Answer: Yes. (Bruce, 2026-12-13)
41. **Bets and the roadmap**: when bets are in use, the roadmap's Now is exactly the current bet? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
42. **Cooldown**: a line in the bet record for cycle and cooldown dates, nothing more? Recommended: yes.
    Answer: Yes. (Bruce, 2026-12-13)
43. **Product kata**: leave it out for now, since metrics and assumption tests cover most of it? Recommended: yes.
    Answer: Yes, left out for now, with a line in `PLAN.md` › Future. (Bruce, 2026-12-13)

## Release notes and launch (2026-12-13)

Bruce said yes to drafting it next, leaving teardown and the one-pager until after his `lead` markup (Bruce, 2026-12-13). `/product:launch` writes `<deliverable>/launch-<name>.md` from the release plan and the changelog: release notes for users (what they can now do, what changed, what to do, known issues; no provenance), short go-to-market and internal versions where needed, and a launch checklist with who checks each line. It doesn't send comms, flip flags or deploy. Release notes are a page; review scores the file like a release plan.

### Suggested change to `lead`

18. Opening paragraph, › How the artifacts connect and › Where artifacts live: add `/product:launch` after `/product:release` ("Release notes and launch: what users read, and the launch-day checklist"), "what we tell users (launch)" in the "Pick the artifact" sentence, and `launch-<name>.md` under `<deliverable>/`.
