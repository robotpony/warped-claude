# <Deliverable> <name>: release plan

Brief: <link>. Ships: <PRD phases, linked>. Target GA: <YYYY-MM-DD>, <how firm>.

<Two sentences: what reaches users, and how we'll roll it out. Write it last.>

## What ships

1. <PRD, phase or requirement>: <what it does for users>.

Held back: <what's not in this release, and where it goes>.

## Gates

| Gate | Condition | Signs off |
|---|---|---|
| Internal to beta | <tests pass, hand test, no open bugs above <level>> | <name> |
| Beta to GA | <measure holding, support load, feedback> | <name> |

## Risks

1. <Risk>: <likelihood>. Owner: <name>. Early signal: <what we'd see>.

## Rollout

1. **Internal** (<who>, <dates>): <how it's controlled: flag, build, list>.
2. **Beta** (<who>, <dates>): <control>.
3. **GA** (<date>): <control; when the flag comes out>.

## Rollback

Trigger: <what>. Called by: <name>. How: <steps>. One-way: <what can't be undone, and its gate>.

## Comms and enablement

- **What changes for users**: <plain English>.
- **Dates**: beta <date>, GA <date>.
- **Ready by**: docs <date>, training <date>, support notes <date>.
- **Also tell**: <peer teams, leadership>.

## Metrics check

Run `/product:metrics` on <YYYY-MM-DD>. Collect from launch: <events, exports, measures>.
