<!-- Owner: commander. Save as docs/design/README.md. Delete this comment. -->
# Design log

One file per area, each holding that area's decisions (dated, with who made them), its questions and answers, and its mocks. Read this index and the file for the area you're touching before building in it.

| Area | File | State |
| --- | --- | --- |
| <Area> | [`<area>.md`](<area>.md) | <decided / being built / open> |

Mocks live in `mocks/`. A decided mock is marked decided in its area's file, and the one it replaced superseded.

## Questions

Questions for the user are asked in rounds, each with a recommendation first, and numbered from 1 within the current phase of `PLAN.md`. Outside that phase, cite with the phase ("Phase 4, question 7"). Each answer is recorded in its area's file under the question, with who answered and when; a round accepted whole is recorded as "all as recommended". When a phase closes, any open question is answered, dropped or carried into the next phase with a new number.

### Open

- Phase <n>, question <m>: <the question, in a line> (`<area>.md` › <Section>)
