# To do

The short list: what's next, and what blocks the next milestone in `PLAN.md` › Path.

## Next

- [ ] Other machine: clone this repo's `plugins` branch outside `~/.claude`, then `./migrate.sh` (dry run), then `./migrate.sh --apply` (`PLAN.md` › Phase 3)
- [ ] Then merge `plugins` into `main` (`PLAN.md` › Phase 3)
- [ ] Delete `~/.claude-repo-2026-12-13/` on this machine once things have run fine for a while
- [ ] Check whether the other machine synced the commit hook copies; if not, sync them from `plugins/commander/hooks/`, and point each project's Sessions at `commander:lead` (Bruce, 2026-12-13: catch up later)

## Blocking the merge to main

1. The other machine cut over.
