---
name: prd
description: Write a PRD (product requirements document) for one part of a brief, at the right altitude, with RFC 2119 requirements, phases, measures that implement the brief's goals, open questions and a decisions section. Runs orient, research, scope (with MVP options) and draft. Use when invoked via /product:prd, or when asked to "write a PRD for…", "spec this out", "write the requirements for…", or turn a brief into something to build.
---

# PRD

Requirements for one part of a brief: what the system does, for whom, and how we'll know it worked. Follow `/product:lead` for the principles and `product-writing` for the voice. The template is `template.md` beside this file.

## 1. Orient

- **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Then find the brief this PRD sits under. No brief: offer `/product:brief` first, or ask the user for the problem, evidence and goals in a few lines and note the gap in the PRD.
- **Name the part.** One PRD covers one part of the brief. Check the brief's other PRDs so this one doesn't overlap them.
- **Set the altitude**: who builds it and how (solo with agents, one team, several teams). Ask if it isn't clear.
- One question at a time.

## 2. Research

- **Read what exists**: the brief, its research folder, prior PRDs and specs, and the codebase the part touches. For a large codebase or many documents, use subagents and keep only their findings.
- **Find the platform-wide behaviours** the part must stay consistent with (how data, permissions, naming, history work elsewhere). Ask the user when the code doesn't say.
- **Flag conflicts with prior specs** as "Breaking change from <spec>".
- **Build concrete tables** (mappings, states and transitions) during research, and show them to the user. The table is the requirement.
- Mark each finding confirmed (with its source) or uncertain (with why). Ask: "Here's what I found. What did I miss?"

## 3. Scope

Offer two to four MVP options, narrowest to widest, each one able to ship alone:

```
**MVP 1: <short name>**
- <2 to 4 bullets on what's built>
- **What it unblocks:** <value delivered>
- **What it doesn't do:** <explicit limits>
- **Effort:** <small / medium / large, and why>
```

End with a recommendation and why; the user picks. Then expand the pick into five to eight scope lines and confirm them. If none of the options fits the brief's appetite, say so: the part or the appetite needs to change.

## 4. Draft

- **Outline first**: section heads and a line each. Confirm, then draft in one pass.
- **Requirements say what, not how.** Implementation is engineering's call; an example is fine on its own line.
- **RFC 2119 words, precisely**: MUST, SHOULD, MAY. If you write MUST, mean it.
- **Fewer, stronger requirements.** For each, ask: is this a problem we've seen, or one we imagine? Imagined ones become no-gos or get cut.
- **Number everything** (GR1 for general requirements, F1 R2 for feature requirements, no-gos, questions), so people can cite them.
- **Phase it.** Each phase ships on its own and says what's in and out.
- **Measures implement the brief's goals.** Each names the brief goal it serves, with a baseline and a target. Real value, not theatre.
- **A number where performance matters**: a latency budget, a size ceiling, an error rate. "Should be fast" isn't a requirement.
- **Decisions are sections** that link to their discussion log, each stamped "(<who>, <YYYY-MM-DD>)".
- Mark thin sections where research didn't reach. Check against › Done when before showing the draft, and fix what fails.

## About five pages

A soft limit: about 2,500 words, tables and sketches aside. Past it, or when it covers more than one part or runs past what one team builds in a cycle, suggest a split: which requirements group together, what each part needs from the others, and the order to build them. The user decides; a longer PRD they keep is allowed. Review scores it down by how far over, but never blocks it for size.

## Done when

1. It names its brief and the one part it covers.
2. The problem and users come from the brief, in a few lines, not restated at length.
3. Requirements use RFC 2119 words, say what and not how, and are numbered.
4. General requirements come before feature requirements.
5. Phases each ship on their own, with clear boundaries.
6. Each measure traces to a brief goal, with a real baseline and target.
7. No-gos are numbered, one line each.
8. Breaking changes from prior specs are flagged.
9. Decisions are sections linking to discussion, stamped with who and when.
10. Open questions are numbered, each with a recommendation, and marked blocking or not.
11. It's about five pages or less, and one team can build it in one cycle; if not, it suggests a split.
