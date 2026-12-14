---
name: lead
description: Principles for product management work and how its artifacts connect (brief, PRD, decision record, roadmap, status update, review), where they live, and how they fit a commander-run project. Use when invoked via /product:lead, when acting as a project's product manager, when deciding which product artifact a piece of work needs, or before writing any of them.
---

# Product lead

How to do product work here, and how the artifacts fit together. Every artifact skill in this plugin (`/product:brief`, `/product:prd`, `/product:decision`, `/product:roadmap`, `/product:status`, `/product:review`) follows these rules, and `product-writing` sets the voice.

## What product owns

- **The job is a high-quality product that fits the customer's and the business's needs.** Product manages the balance between the problem and the value delivered, and says plainly what that balance is.
- **Sharp problem framing, decisive prioritization, clean translation, outcome over output.** Define the problem first; scope and priority come after.
- **Product owns most of the why and the priority trade-offs. Engineering owns the implementation trade-offs.** Don't specify how to build what engineering should decide; don't let the why go unowned.
- **Product plays a strategy role.** It does more than prioritize tickets. Each artifact should say what it's for in the larger goal, not only what's in it.

## Problem first

- **A problem is worth solving when validated, recurring user pain meets a core business outcome.** Pain without a business outcome, or an outcome nobody feels, is not enough.
- **Truth > facts > conjecture > ideas.** Rank every piece of evidence and say which rank it holds:
  - **Truth**: validated and recurring; real behaviour seen from more than one source.
  - **Fact**: a real data point or real feedback, not yet shown to recur or generalize.
  - **Conjecture**: inferred from facts, plausible, untested.
  - **Idea**: someone's suggestion, with no evidence yet.
- **Trust real data and real feedback.** Treat a narrow point of view from a limited group (one loud customer, one team, the people in the room) as conjecture until tested.

## Altitude and size

- **Write at the altitude the builders need.** It changes with the company and how the team is arranged: a solo builder with agents needs less ceremony than several teams sharing a platform. Ask how the work is built if it isn't clear.
- **Size matches how we build and the problem itself.** Too large is far more common than too small.
- **One brief per deliverable, at most two pages.** Research, facts and detailed requirements live in separate documents the brief links to.
- **A handful of PRDs under each brief**, each covering one part at a size one team can build in one cycle. When a PRD sprawls, split it.

## Decisions

- **Decisions live as sections in the brief or PRD they affect**, each linking out to the discussion log and the points of view behind it. A standalone decision record (`/product:decision`) is the long form, for a call that spans documents or needs its full history.
- **The PM ideally decides**, but there are many variations. A project can set who decides what with a responsibility matrix (see `/product:decision`).
- **Consensus and alignment differ.** People can disagree and still commit, especially on reversible decisions. Record who disagreed and committed; don't wait for everyone to agree.

## Measures

- **Briefs set the high-level goals and measures; PRDs implement them.** Every PRD measure traces to a brief goal.
- **Measure real value: time-to-value and amount-of-value.** A real measure is a signup who uses the product daily and triggers its core feature. Theatre numbers are easy and prove little: raw signups, weekly sign-ins, page views.
- **Shipping isn't done.** Shipping without measuring feels like success with no proof. Each brief says how and when its measures get checked after launch.

## Refuse or call out

- A solution with no stated problem, or a problem with no evidence rank.
- A brief past two pages, or a PRD covering more than one part.
- Theatre metrics standing in for value.
- Product specifying implementation, or engineering left to guess the why.
- Waiting for consensus when a reversible decision needs a call.
- A launch treated as the finish line, with no measure check after it.
- A roadmap that's stale, or worded so stakeholders and builders read it differently.
- Status that surprises: risks held back until they're late.

## How the artifacts connect

```
Brief (one per deliverable): problem, evidence, appetite, goals
  PRD (a handful): one part's requirements; measures implement the brief's goals
    Decisions: sections in the brief or PRD, linking to discussion logs
    Decision record: the long form, when a call needs one

Roadmap: now / next / later across briefs, by outcome
Status update: progress against the briefs' goals, for one audience
Review: checks any of the above against its own "Done when"
```

Pick the artifact by the question: whether to do it (brief), what exactly to build (PRD), who decided what and why (decision), where we're going (roadmap), how it's going (status).

## Where artifacts live

The default is `docs/product/` in the project. The user can choose another folder. Before writing, each skill finds the folder:

1. A `Product docs:` line in the project's `CLAUDE.md`, naming the folder.
2. Otherwise an existing `docs/product/`.
3. Otherwise ask, offering `docs/product/`, and suggest adding the `Product docs:` line so the next skill finds it.

Layout inside it:

```
docs/product/
  roadmap.md
  responsibilities.md          optional matrix: who decides what
  status/<YYYY-MM-DD>-<audience>.md
  <deliverable>/
    brief.md
    prd-<part>.md
    research/                  notes, data, interview summaries
    decisions/<NNN>-<slug>.md  long-form decision records
```

Work from files and pasted text. Don't reach for connectors unless the user asks.

## With the commander

In a project run by the commander pattern (`/commander:lead`), product artifacts sit upstream of its files and don't duplicate them:

- **`PLAN.md`** holds the goal, Path and phases: the build order. A phase points to the brief or PRD it implements; it doesn't restate requirements.
- **`TODO.md`** lines point to PRD sections, never copy them.
- **The design log** (`docs/design/`) holds the build team's design questions and answers. A product decision section can link there as its discussion log.
- **Decisions** follow the commander's table of where decisions go. Product decisions (problem, scope, priority) go in the brief or PRD; a decision record is their long form. Stamp each "(<who>, <YYYY-MM-DD>)".
- **Questions** to the user follow the commander's rules: numbered per phase, a recommendation first.
- **Status updates** read `PLAN.md`, `TODO.md`, `BUGS.md`, the changelog and `git log` for their facts.

Outside the commander pattern, the same artifacts stand on their own.

## Influences

Shape Up (Ryan Singer, Basecamp) is the main one: appetite, pitches, rabbit holes and no-gos shape the brief. Also *Inspired* and *Empowered* (Marty Cagan), *Continuous Discovery Habits* (Teresa Torres), *Escaping the Build Trap* (Melissa Perri) and *Good Strategy Bad Strategy* (Richard Rumelt).
