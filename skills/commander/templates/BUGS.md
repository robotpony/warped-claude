<!-- Owner: qa. Delete this comment. -->
# Bugs

Working log for issues found in testing. An entry under `## Open` is one line: the bug in bold, the version, who found it and when, and the T-number in `TESTING.md` that checks it. The conditions and steps that show the bug go under that number in `TESTING-STEPS.md`; diagnosis and suspects go in the brief to the builder and in commit messages.

When it's fixed, it moves to `## Fixed`, trimmed to the date, the version, the commit and one line on what changed. A fix reasoned from code but not yet seen working says "Unproven" until its hand test passes; if the test fails, the entry goes back to Open.

Keep the `## Open` and `## Fixed` headings as they are.

## Open

- [ ] **<What goes wrong, as the user meets it>** (<version>, <who>, <date>). T<n>.

## Fixed

- <date> (<version>, <commit>): <one line on what changed>. T<n>.
