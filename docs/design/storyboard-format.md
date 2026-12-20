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

The plain text says what's in the picture. It's required, because it stands in for the art until there is some, and is the picture's alt text after that. Everything else is optional:

| Keyword | Says | Left out, it means |
|---|---|---|
| `art:` | The image file, once there is one | Draw the plain text in a box |
| `size:` | `small`, `wide` or `full` | Ordinary |
| `shot:` | Distance and angle: `close-up`, `wide, low angle` | Same as the last panel |
| `light:` | The light | Same as the last panel |
| `feel:` | The emotion | Same as the last panel |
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
---
```

A scene that has its own look says so in a `panel` fence's attribute on its first panel, `{look="lab-1977"}`, and it holds until another panel changes it.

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

## Left out of the base

- Branches, loops and lanes.
- Exact page layout. The page fills rows from the sizes.
- App and game extras, such as screen states or who's in control.
- How a `look` is written down.

## Questions

Continues the numbering in `storyboard.md`. An earlier version put a whole scene's panels, words included, in one fence (questions 14 to 16); Bruce turned it down (2026-12-19).

17. **Shot, light and feel hold until a panel changes them**, so they're only written when they change? Recommended: yes.
    Answer: 
