# Design stylesheet

Proposed 2026-12-20, for the design skills (storyboard first). A **design stylesheet** sets the rules a page follows, written before any of its CSS: its grid, type, spacing, colours and placeholders. Each page type has one (a storyboard page, a mock, a review page). It lives as the comment and variables at the top of that page's stylesheet, so the rules and the code can't drift apart.

Why: the first storyboard page was built one element at a time, and every size, gap and colour was chosen where it was used. It came out with nine font sizes, frames of five heights and nothing on a grid. The mess only showed up in the screenshot. With the rules written first, the second pass took a few edits (Bruce's notes, 2026-12-20).

## Decisions

- **Named "design stylesheet"** (Bruce, 2026-12-20). "Direction" already means art direction in the storyboard names.
- **Checked by screenshot against the checklist** (› The check), with no script yet (Bruce, 2026-12-20). A measuring script comes when a second skill uses this pattern.

## Where it fits

- **Art direction** (the design set: swatches, brushes, elements) says how the *picture* looks. The design stylesheet says how the *page around it* is laid out. A storyboard page takes its colours from swatches, but its grid and type come from its stylesheet.
- **A project's type and style guide** (› The design set in `storyboard.md`) supplies the values when the page is a mock of that project's app. If the project has none, the mock's stylesheet is that side-quest's first draft.
- **Shared, not per-page**: every board drawn by the storyboard skill uses the same stylesheet. A change to it is a change to the design set, and flags the pages drawn with it.

## The steps

1. **Ask for direction.** Before writing anything, ask the user in a few numbered questions, each with a recommendation:
   - the mood, in a line ("quiet print shop", "busy cockpit")
   - one or two references: a site, a book, an app, a page in the repo
   - anything that must be there, or must never be
2. **Write the stylesheet**, from the template below, filling every section. Values become CSS variables, and the stylesheet's prose says what each one is for.
3. **Build the page using only those variables.** Outside `:root`, a raw number is allowed only for a ratio (1.3, 0.875em), a rotation, a percentage or a breakpoint (CSS can't use a variable in a media query). A value the page needs that the stylesheet lacks is added to the stylesheet first, with its role.
4. **Check it** (› The check) and fix what fails, before the user sees it.
5. **Show both**: the page in Chrome, and the stylesheet's header. Notes can then be about rules ("a tighter grid", "a bigger title") rather than about one element. A note on one element that a rule could cover becomes a rule.

## What it holds

Seven sections, in this order, as the opening comment of the stylesheet.

1. **Grid**: the page width, the number of columns, the gutter, and how many columns each part spans (prose, each panel size, sidebars). Rows: whether things in a row share a height, and the least height.
2. **Type**: one base size and one step (such as 1.25), and at most five sizes, each named for its role (label, lettering, body, section, title). Line heights per role. Typefaces, with fallbacks.
3. **Space**: one scale in steps of 8px (with 4px for the tightest gaps): 4, 8, 16, 24, 32, 48, 64, 96. Every margin, padding and gap uses it.
4. **Lines**: the few rule and border weights (hairline, frame).
5. **Colour roles**: the page's own colours by role (background, text, dim, rule), and where outside colours come in (a swatch fills the picture; lettering keeps fixed colours, as print does).
6. **Placeholders**: how a part that isn't made yet looks (› Placeholders). The same in every mock.
7. **What may vary**: what a page or panel may change (size, palette) and what stays fixed (the grid, the scale), so a variation never breaks the rhythm.

## Placeholders

A placeholder never looks finished. It's the paper colour with a faint cross corner to corner (the old "art goes here" mark), and a short note at its foot, labelled for what it stands for ("Picture · The cable runs over the desk"). The note is the content's description, so it later becomes alt text. Words that belong on top of the part (captions, labels, buttons) are drawn for real over it, so the layout can be judged before the art exists.

## The check

Run on a screenshot at desktop width (1280px), and again at the narrowest width, before handing over. Headless Chrome won't lay a page out narrower than 500px (a smaller window crops a 500px page), so use 500, or a real browser for phone sizes.

1. Every edge sits on a column or a gutter; nothing is off by a few pixels.
2. Font sizes are only the ones the stylesheet names (count them).
3. Gaps come from the space scale; similar things have equal gaps.
4. Nothing is cut off, overflowing or overlapping, even with the longest text in the file.
5. Parts in one row line up: tops, heights, and the baselines of their titles.
6. Empty cells in the grid are on purpose (a small panel beside white space), not left over.
7. Placeholders read as unmade, and real words on them can be read.
8. The page still holds at phone width: columns stack, and nothing is wider than the screen.

## Template

```css
/* <Page type> · design stylesheet. Direction: <mood in a line>; refs: <one or two>.

   Grid: <n> columns, <gutter> gutters, <width> wide. <Part> spans <n>; ...
   Rows share a height, at least <--row>.

   Type: <ratio> scale from <base>: <size> (<role>), ... Line heights: ...

   Space: 4, 8, 16, 24, 32, 48, 64, 96. Lines: <hairline>, <frame>.

   Colour: page colours by role; <where outside colours come in>.

   Placeholders: paper, a faint cross, a labelled note at the foot.

   May vary: <...>. Fixed: <...>. */

:root {
  /* grid */  --cols:; --gap:; --wide:; --row:;
  /* type */  --t-label:; --t-body:; --t-section:; --t-title:; --lh-body:; --lh-tight:;
  /* space */ --s1:4px; --s2:8px; --s3:16px; --s4:24px; --s5:32px; --s6:48px; --s7:64px; --s8:96px;
  /* lines */ --hair:1px; --frame:2px;
  /* colour */ --bg:; --fg:; --dim:; --rule:;
}
```

## Questions

1. **Does it also cover HTML mocks made outside the storyboard skill** (the commander's `mocks.md` and its questions panel)? Recommended: yes, once the storyboard skill is done; they'd share the placeholder and the check.
   Answer: Yes, once the storyboard skill is done. (Bruce, 2026-12-25)
2. **Where does it live once packaged?** Recommended: one file in the `design` plugin (question 3 in `storyboard.md`), which each design skill points to.
   Answer: One file in the `design` plugin, which each design skill points to. (Bruce, 2026-12-25)
