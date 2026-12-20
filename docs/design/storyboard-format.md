# Storyboard format

The proposed base format for a storyboard in Markdown. **The Markdown is what the reader reads. The fence is what they see and hear**: the picture, and the things Markdown has no way to say. (Direction: Bruce, 2026-12-19)

It follows hugo-warped's fence grammar (`fences/README.md` in that repo) and the way Not a Chef writes pages. A worked example is `storyboards/wrpg-opening.outline.md`, scenes 3 and 4.

## A panel

`````markdown
### Into the cable

Nobody saw them go.

```panel
The cable runs over the desk, along the floor and into the big machine.
shot: wide, low angle
move: the view falls along the cable, left to right
sound: a hum, rising over the cheer
next: run-on
```
`````

| Markdown | Is |
|---|---|
| `## Heading` | A scene |
| `### Heading` | A panel, and its name |
| Paragraph | The panel's words: narration, or a caption |
| `> **Fighter:** Up what?` | Speech, as wrpg's story files already write it. `> **Fighter (whisper):** …` changes the balloon |
| `` `PRESS ANY KEY` `` | Words on a screen or a sign |
| `panel` fence | The picture, and what goes with it |

Headings and paragraphs on their own are the outline. Adding a fence to a panel makes it a storyboard, so nothing is rewritten between the two.

## The fence

The plain text says what's in the picture. It's required, because it stands in for the art until there is some, and is the picture's alt text after that. Light goes in it too ("lit from inside"). The 11 fields are optional (Bruce, 2026-12-20):

| Keyword | Says | Left out, it means |
|---|---|---|
| `art:` | The image file, once there is one | Draw the plain text in a box |
| `size:` | `small`, `wide` or `full` | Ordinary |
| `shot:` | Distance and angle: `close-up`, `wide, low angle` | Same as the last panel |
| `feel:` | The emotion | Same as the last panel |
| `swatches:`, `brushes:` | Which palette and marks to draw with (› Pointing at the design) | Same as the last panel |
| `elements:` | Which shared things are in the picture | None |
| `move:` | What moves, the view included | Nothing moves |
| `sound:` | What's heard | Nothing new |
| `time:` | How long it holds | Not decided |
| `next:` | How it leads to the next panel: `cut`, `fade`, `dissolve`, `wipe`, `run-on` | `cut` |

In hugo-warped's terms it's a *placeholder* fence, like `diagram` and `example`: it marks where a drawing goes, and describes it in words. It differs in taking keywords. `←` notes work as they do everywhere.

## The top of the file

Flat frontmatter, so Obsidian shows it as properties:

```yaml
---
title: Opening
date: 2026-12-19
draft: true
medium: game opening
stage: rough
who: the player, who becomes the fighter
trigger: they start the game
outcome: they want to press the next key
direction: warm, dry and a little lonely; never a parody
swatches:
  - design/swatches/lab-1977.md
  - design/swatches/wireframe.md
brushes:
  - design/brushes/worn-ink.md
elements:
  - design/elements/corridor.md
  - design/elements/party-panel.md
guides:
  - design/guides/type.md
  - design/guides/sound.md
---
```

### Pointing at the design

The frontmatter points at the design pieces the board draws from (Bruce, 2026-12-19). Each key is a list of files, with paths from the project's docs folder:

| Key | Points at |
|---|---|
| `swatches` | Palettes: named colours and their uses |
| `brushes` | Ways of making a mark: line, ink, texture |
| `elements` | Things drawn more than once: a place, a character, a control |
| `guides` | Type, motion, sound, voice |
| `references` | Art to draw from, or to stay away from |

A piece's name is its file's name, and panels use that name:

```panel
The cable is a white line on black, and the line is the edge of a corridor.
swatches: wireframe
elements: corridor
```

- **`swatches:` and `brushes:` hold until a panel changes them**, so the lab and the dungeon can look different. With none named, the first in the list is used.
- **`elements:` is per panel**, and keeps a thing looking the same wherever it turns up.
- **A path with no file behind it is a side-quest.** The frontmatter is then also the list of what's missing, and the board isn't complete until every path leads to an approved piece.
- **Boards share pieces by pointing at the same file**, so a changed palette can be traced to every board that uses it.

## Smallest useful board

`````markdown
### The fridge

Half an onion, two eggs, last night's rice.

```panel
An open fridge, mostly empty, lit from inside.
```

### The bowl

Supper, ten minutes later.

```panel
A full bowl, steaming, with a fork already in it.
size: wide
```
`````

## How Hugo draws it

A fence's hook sees only its own block, not the heading and paragraphs around it. So the hook draws the picture, and a storyboard page layout groups each `###` section into a panel box and lays the boxes out. Other sites need both pieces to show a board as a comic. Without them it's still a readable page of headings, text and pictures.

`tools/storyboard/` in this repo has both, for now. `preview.sh` there serves the boards at http://127.0.0.1:1325, and warns about unknown fields, sizes, transitions and swatches with no file.

## A swatch file

Proposed. Markdown like the rest, with one fence of `name | #value | use` rows. Five names, the same in every swatch, so a board can change palette without changing anything else: `paper`, `ink`, `main`, `second` and `accent`. The first two are `docs/design/swatches/lab-1977.md` and `wireframe.md`.

## Left out of the base

- Branches, loops and lanes.
- Exact page layout. The page fills rows from the sizes.
- App and game extras, such as screen states or who's in control.
- What's inside a brush or element file.

## Questions

Continues the numbering in `storyboard.md`. An earlier version put a whole scene's panels, words included, in one fence (questions 14 to 16); Bruce turned it down (2026-12-19).

17. **Shot, feel, swatches and brushes hold until a panel changes them**, so they're only written when they change? Recommended: yes.
    Answer: Yes, with the field list. (Bruce, 2026-12-20)
