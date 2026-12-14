---
name: release
description: Write a release plan covering what ships together, the gates and who signs off, risks, rollout (staged, flagged, beta to GA), rollback, comms and enablement for go-to-market, and the date for the post-launch metrics check, linked to the PRD phases it ships. Use when invoked via /product:release, or when asked to "plan the release", "write a launch plan for…", "how do we roll this out", or get a PRD phase ready to ship.
---

# Release plan

How a set of work gets to users safely, and how we'll know it worked. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Save as `<deliverable>/release-<name>.md`, where the name is the version or a short label.
2. **Say what ships together**: the PRD phases and requirements in this release, linked, and what's deliberately held back. In a commander-run project, check `PLAN.md`, `BUGS.md` and the changelog so the list matches what's built.
3. **Set the gates**: the conditions to move from one stage to the next (tests, a hand test, a bug bar, a measure holding), each with who signs off. Use the responsibility matrix if the project has one.
4. **Name the risks**: what could go wrong for users, data or the business, each with its likelihood, its owner and how we'll see it early.
5. **Plan the rollout**: the stages (internal, beta, a percentage, GA), what flags control it, and how long each stage runs before its gate.
6. **Plan the rollback**: what triggers it, who calls it, how it's done, and what can't be undone (data migrations, emails sent). A one-way step gets its own gate.
7. **Plan comms and enablement** for go-to-market: what changes for users in plain English, beta and GA dates, and when docs, training and support notes are ready. Note who else needs telling (peer teams, leadership).
8. **Set the metrics check**: the date to run `/product:metrics` against the brief's goals and the PRDs' measures, and what data must be collected from launch for it.

When it's time to ship, `/product:launch` writes the release notes and the launch checklist from this plan.

## Done when

1. It links to the brief and the PRD phases it ships, and says what's held back.
2. Each gate has a clear condition and a named person who signs off.
3. Risks each have an owner and an early signal.
4. Rollout stages say who sees it, how it's controlled, and how long each runs.
5. Rollback says what triggers it, who calls it, how, and what's one-way.
6. Comms say what changes for users in plain English, with dates and enablement readiness.
7. The metrics check has a date and the data it needs is being collected from launch.
8. It's about two pages; review scores it down past that, like a brief.
