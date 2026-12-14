---
name: launch
description: Write the release notes for a release, in plain English for the people who use it (what's new, what changed, what to do, known issues), and a launch checklist for the day it goes out (gates passed, flags, comms sent, support ready, monitoring and measures live, rollback ready), drawn from the release plan and the changelog. Use when invoked via /product:launch, or when asked to "write the release notes", "announce this release", "get ready to launch", or run the launch of a release that has a plan.
---

# Release notes and launch

Tells users what changed, and checks the release is ready to go out. It follows the release plan (`/product:release`): the plan says how the work gets to users; this is what they read, and the list worked through on the day. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Save as `<deliverable>/launch-<name>.md`, using the release plan's name. No release plan: say so, and offer `/product:release` first; a small release can go ahead without one if the user says so.
2. **Gather what shipped**: the release plan's What ships and Held back, the changelog, and in a commander-run project `PLAN.md`, `BUGS.md` and `git log` since the last release. The notes cover only what's in the build. Something planned but not built is left out, and named in your report.
3. **Write the release notes** for the people who use it, not the team:
   - **Lead with what they can now do**, in a sentence or two, then each change as a short line: what it does for them, not how it's built.
   - **What changed or moved**: behaviour that's different, anything renamed, removed or deprecated, with what to use instead.
   - **What to do**: steps a user must take (update, migrate, re-sign in, change a setting). None: say "Nothing to do".
   - **Known issues**, each with a workaround where there is one. Don't hide them; support will hear about them anyway.
   - Plain English: no code names, ticket numbers, internal team names or provenance. Use the roadmap's language check for terms users could misread.
   - Where the project keeps a user-facing changelog, the notes agree with it; the changelog stays the builder's file, and the notes don't replace it.
4. **Write versions for other readers only where they're needed**, each a few lines under its own heading: go-to-market (what to tell customers, what changes for support, enablement links), and an internal announcement (what went out, why it matters, who to thank). Ask who the launch is for if it isn't clear from the release plan's comms.
5. **Build the launch checklist** from the release plan, one line each, with who checks it:
   - each gate for this stage passed and signed off, by the person the plan names;
   - flags or rollout set for this stage, and who flips them;
   - docs, help, support notes and training ready, by the plan's dates;
   - monitoring watching the risks' early signals;
   - the data for the metrics check being collected from launch, and the check's date in the calendar of whoever runs it;
   - rollback ready: its trigger, who calls it, and anything one-way gated;
   - comms ready and when each goes out, with the release notes last checked against the build.
6. **Run the checklist with the user** on the day, if asked: tick what's done, and name anything not done as a blocker or an accepted risk, with who accepted it and when. Don't send comms, flip flags or deploy as part of this skill; those are the owners' steps.
7. **After launch**, add a line with the date it went out and anything that went differently from the plan, for the metrics review and the retro.

## Done when

1. It links to the release plan (or says there isn't one, and that the user agreed to go without).
2. The release notes cover what's in the build and nothing that isn't, and lead with what users can now do.
3. Changes in behaviour, removals and deprecations each say what to use instead; steps for users are listed, or it says there are none.
4. Known issues are listed, with workarounds where there are any.
5. The notes hold no code names, ticket numbers, internal names or provenance.
6. Each checklist line has who checks it, and covers gates, flags, readiness, monitoring, measures, rollback and comms.
7. Anything unchecked at launch is a named blocker or an accepted risk, with who accepted it.
8. The release notes fit on one page; the whole file is about two.
