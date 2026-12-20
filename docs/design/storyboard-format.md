# Storyboard format

The proposed base format for a storyboard in Markdown. It follows hugo-warped's shared fence grammar (`fences/README.md` in that repo) and the way Not a Chef writes pages: flat frontmatter, ordinary headings, and a fence under the text it draws. Why it looks like this is in `storyboard-research.md`. A worked example is `storyboards/wrpg-opening.outline.md`.

## The file

One Markdown file is one storyboard, and it grows through the stages:

| Stage | Holds |
|---|---|
| `outline` | Frontmatter, scenes as headings, beats as text |
| `rough` | The same, plus a `panels` fence in each scene |
| `final` | The same, plus `art:` in each panel |

`````markdown
---
title: Opening
date: 2026-12-19
draft: true
medium: game opening
stage: rough
version: 1
who: the player, who becomes the fighter
trigger: they start the game
outcome: they're alone in a game nobody finished, and want to press the next key
direction: warm, dry and a little lonely; never a parody
---

## Down the wires

1. The screen says the build is complete.
2. We follow the cable into the machine.

```panels {name="wires" look="lab-1977"}
panel: Build complete
One screen in the noisy lab.
sign | BUILD COMPLETE.
sfx  | cheering, going muffled
shot: close-up
next: run-on
```
`````

- **Frontmatter** is flat, so Obsidian shows it as properties. `title` and `date` as on every page; the rest is the board's header.
- **A second-level heading is a scene**, and the text under it is its beats.
- **One fence per scene**, after the beats. It's a *data* fence: its plain text has to read on its own, like a comic script.

## The fence

Three kinds of line, told apart by shape, as in every fence:

| Line | Looks like | Is |
|---|---|---|
| Text | `The cable runs along the floor.` | The action: who and what is in the picture |
| Row | `Fighter \| Up what?` | Something lettered: who or what it comes from, then the words |
| Keyword | `shot: close-up` | A setting |

`panel:` starts a panel, and everything up to the next `panel:` belongs to it.

### Rows: everything lettered

Written in the order they're read.

| First cell | Draws as |
|---|---|
| A name, with a capital: `Fighter` | A balloon |
| A name with a modifier: `Fighter (whisper)` | That kind of balloon: `off`, `whisper`, `burst`, `weak` or `thought` |
| `cap` | A caption box: narration, a time or a place |
| `sfx` | A lettered sound effect |
| `sign` | Words in the world: a sign, a screen, a label |

### Keywords: the settings

| Keyword | Takes | Left out, it means |
|---|---|---|
| `panel:` | A name, then an optional size: `panel: Into the cable \| full`. Sizes are `small`, `wide` and `full` | Ordinary size |
| `shot:` | Distance, then angle or a note: `wide`, `medium`, `close-up`; `low angle`, `high angle` | Same as the last panel |
| `light:` | The light, in words | Same as the last panel |
| `feel:` | The emotion, in words | Same as the last panel |
| `move:` | Who, then what: `move: camera \| falls forward` | Nothing moves |
| `time:` | How long it holds | Not decided |
| `control:` | Who's in control, for games and apps: `player`, `none` | Same as the last panel |
| `next:` | `cut`, `fade`, `dissolve`, `wipe` or `run-on` (no gutter), then an optional note after a `\|` | `cut` |
| `art:` | An image beside the file | The text is drawn in its place |
| `caption:` | One line for the whole scene, last in the block | No caption |

- **Settings carry over where a reader would expect them to**: shot, light, feel and control hold until something changes them. That keeps continuity by default, and makes each change stand out in the text.
- **Attributes**: `name` labels the scene, so a mock or test can point to `wires/into-the-cable`. `look` names the way it's drawn, from the project's design set.
- **Notes** after `←` are for whoever reads the source, and are never drawn.

### Bad lines

They warn and never fail a build, with hugo-warped's shared codes where they fit: `out-of-order` (a line before the first `panel:`), `too-many-cells`, `unknown-keyword`, `empty-group` (a panel with nothing in it), `no-valid-lines`. New ones: `unknown-size`, `unknown-transition`. `over-limit` covers a balloon past 25 words or a panel past 50.

## Smallest useful fence

````markdown
```panels
panel: The fridge
Half an onion, two eggs, last night's rice.

panel: The pan
It all goes in, and it smells like a plan.
sfx | hiss

panel: The bowl | wide
Supper, ten minutes later.
```
````

## Left out of the base

- Branches, loops and lanes. Most boards are a line, so they can wait for a board that needs one.
- Exact page layout. The hook fills rows from the sizes.
- App extras such as screen states. They'd be new keywords once an app board shows which are needed.
- The design set's own file, and how a `look` is written down.

## Questions

Continues the numbering in `storyboard.md`. Recommendation first.

14. **One fence per scene** (question 9 there)? Recommended: yes. The beats stay as ordinary headings and text above it, and the panels are laid out together.
    Answer: 
15. **The fence's name**: `panels`, or `storyboard`? Recommended: `panels`. The storyboard is the whole file, and the fence holds one scene's panels.
    Answer: 
16. **Lettering as rows** (`Fighter | Up what?`), in place of `say:`, `narration:`, `shown:` and `sound:`? Recommended: yes. It's how comic scripts do it, and it reads better as plain text.
    Answer: 
17. **Settings that carry over**, in place of "every part is filled in or marked none"? Recommended: yes. The first scene we tried was mostly `none` and repeats, which buried the changes. The walk (step 5) still asks about sound, motion and feel.
    Answer: 
