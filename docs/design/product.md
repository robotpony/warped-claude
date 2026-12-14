# Product management plugin

A `product` plugin of skills for product management work, each producing one clear artifact. It's Bruce's own take, from the roles he's had, not any one company's process (Bruce, 2026-12-13).

## Where it starts from

- **The commander skills** already cover running the work: goals and the Path in `PLAN.md`, `TODO.md`, the design log, decisions, questions, mocks, `BUGS.md`, testing, the changelog. The product plugin covers the *what and why* upstream of that, plus the artifacts that go to people outside the team.
- **`product-writing`** (now in the mx plugin): voice, structure, RFC 2119 language, document types, anti-patterns, a review checklist.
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
