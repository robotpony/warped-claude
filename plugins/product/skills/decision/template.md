# <NNN>: <Decision, as a short statement>

**Decided**: <the call, in one or two sentences>. (<who>, <YYYY-MM-DD>)

**Reversible**: <easy / costly / one-way>, because <why>.

## Context

<Why a decision was needed now. What it blocks.>

## Options

1. **<Option A>** (chosen): <one line; what it costs>.
2. **<Option B>**: <one line; why not>.

## Disagreed and committed

- <Name>: <their view in a line>.

## Links

- Discussion: <link to the log, thread or design-log section>
- Affects: <brief, PRDs>
- Replaces: <earlier decision, if any>

---

# Bet: <cycle> (bets/<cycle>.md)

Placed by <who>, <YYYY-MM-DD>. Cycle: <from> to <to>. Cooldown: <from> to <to>.

| Brief | Appetite | Bet by |
|---|---|---|
| <link> | <small batch / big batch / weeks> | <name> |

**Circuit breaker**: work stops at its appetite unless it's bet on again. No automatic extension.

**Not bet on**: <brief>, back to reshape / dropped. Nothing is queued.

---

# Responsibility matrix (responsibilities.md)

Who decides each kind of call on <project>. Set (<who>, <YYYY-MM-DD>).

| Call | Decides | Consulted | Informed |
|---|---|---|---|
| The problem and why it matters | Product | Design, engineering | Leadership |
| Priority and scope trade-offs | Product | Engineering, design | Stakeholders |
| Implementation trade-offs | Engineering | Product | |
| Design and interaction | Design | Product, engineering | |
| Launch date and readiness | Product | Engineering, go-to-market | Leadership |
| <other call> | | | |

When a call isn't in the table, the PM decides, and adds the row.
