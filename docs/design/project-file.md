# PROJECT.md and the commander

How Space Command's proposed `PROJECT.md` (milestones and swimlanes above a project's task files) fits the commander pattern. The format itself is space-command-app's: `docs/design/project-plan/format.md` in that repo.

## Decided

- **The starter is Space Command's.** Its Claude Code plugin holds the one template and the skill that writes it, since the format moves with the app's parser. `/commander:install` offers it when that plugin is enabled and skips it otherwise, so commander still works alone. (Bruce, 2026-12-19)
- **Milestones live in one place.** Where a project has `PROJECT.md`, its milestones replace `PLAN.md` › Path, which becomes a one-line pointer. Goal, Non-goals and phases stay in `PLAN.md`. (Bruce, 2026-12-19)

## When the format settles

Nothing changes in the commander plugin until Space Command's format is settled and its starter skill exists. Then:

- `install`: offer the starter when the Space Command plugin is enabled.
- `install`'s `PLAN.md` template: say that Path is a pointer where `PROJECT.md` exists.
- `lead`: read milestones from `PROJECT.md` where it exists (› Working state, › Resuming, › Goals, › Where decisions go).
