<!-- Owner: the builder. Delete this comment. -->
# Writing the changelog

`CHANGELOG.md` is written for people who use <Project>, not for us. Each entry says what changed for them. Where the change came from and how it's built go in the commit message.

## What goes where

| Goes in | What |
| --- | --- |
| `CHANGELOG.md` | What a user sees, does, or has to redo |
| The commit message | Who asked, question and test numbers, `BUGS.md` and `docs/design/` references, how it's built, tools, tests |

## The rules

1. **No provenance.** No "(<who>, via the commander, question 14)", test numbers, `BUGS.md`, or `docs/design/` paths.
2. **No developer-only work.** Tools, tests and debug flags stay out. A build with nothing a user would notice gets no entry; its version and what it did go in the commit message, so the top entry can be older than the build.
3. **Lead with what the user sees or does.** The first sentence is the change, as they'd meet it, not how it works.
4. **A fix names what went wrong for the user,** not its cause.
5. **Always say what carries over**: a renamed or moved setting, a new default, anything the user has to redo.
6. **Use the names on screen,** and link the help topic when there is one.
7. **Short.** One or two sentences, about 40 words at most.
8. **Only the minutiae that matter.** A small tweak gets one short line, or joins a "Smaller changes" line.

## Sections and versions

`### Added`, `### Changed`, `### Fixed` and `### Removed`. Versions are `major.minor.patch`: patch for fixes, tweaks, refactors and docs; minor when a capability is added or removed; major only when the user asks. A change that bundles a fix and a feature bumps minor.
