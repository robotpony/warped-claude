---
title: "wrpg opening"
date: 2026-12-19
draft: true
medium: game opening
stage: outline
version: 1
who: the player, who becomes the fighter
trigger: they start the game
outcome: they're alone inside a game nobody finished, with a narrator they can't trust, and they want to press the next key
swatches:                         # drafted; the elements below are still side-quests
  - design/swatches/lab-1977.md
  - design/swatches/wireframe.md
elements:
  - design/elements/corridor.md
  - design/elements/party-panel.md
---

# wrpg opening: outline

A test of the storyboard skill's first step (`../storyboard.md` › Steps). The story is wrpg's own, from `docs/story/intro.md` in that repo, from the title to the fighter waking up. Nothing here changes that file. No look is chosen yet.

Scenes 3 and 4 are expanded into panels: headings and text for the words, and a `panel` fence for the picture, to try the format (`../storyboard-format.md`). The framing, movement, sound, times and feel in them are proposed.

## Scene 1 · The title

1. The game's name turns slowly in the dark, over `PRESS ANY KEY`.
2. A key is pressed. The letters collapse into lines and fade.

## Scene 2 · The lab, 1977

3. A basement lab: an aisle runs to one big machine, with developers typing at desks down both sides. *In 1977, in a basement lab, a few people were making a game.*
4. They keep typing. *They had one computer, nine weeks, and a lot of coffee. The game was not finished.*
5. The typing stops. Someone presses one key. *They released it anyway.*
6. The lab cheers, and printer paper goes up like streamers.

## Scene 3 · Down the wires

### Build complete

`BUILD COMPLETE. 0 ERRORS. 312 WARNINGS.`

```panel
One screen in the noisy lab, square on.
swatches: lab-1977
shot: close-up
feel: proud, with a wobble        ← 312 warnings is the joke
sound: cheering, going muffled
time: 2s
next: run-on
```

### Into the cable

```panel
The cable runs over the desk, along the floor and into the big machine.
size: wide
shot: wide, low angle
feel: a slide you can't stop
move: the view tips off the screen and falls along the cable, left to right, faster and faster
sound: a hum, rising over the cheer
time: 4s
next: run-on
```

### A line becomes a place

```panel
The cable is a white line on black, and the line is the edge of a corridor.
size: full
swatches: wireframe
elements: corridor
shot: first person, down the corridor
feel: alone
move: the view slows, then stops dead
sound: one beep
time: 3s
```

## Scene 4 · Waking up

### Four heroes

FOUR HEROES ENTER THE DUNGEON.

ONE HERO ENTERS THE DUNGEON.

`SLOT NOT ENABLED`

```panel
An empty corridor. The party panel has one line of stats, and three that aren't there.
elements: corridor, party-panel
feel: deadpan                     ← the shot holds for the whole scene; the stillness is the joke
time: 4s
```

### Not a hero

> **Fighter:** I'm not a hero. I was on my way somewhere.

```panel
The same corridor. Nothing has moved.
elements: corridor, party-panel
time: 3s
```

### Up what?

YOU ARE A BRAVE FIGHTER. TO WALK FORWARD, PRESS UP.

> **Fighter:** Up what?

```panel
The same corridor, waiting for a key.
elements: corridor, party-panel
feel: lonely and funny
move: the cursor blinks
sound: one beep
time: holds until a key is pressed
```

## Pacing

Slow and quiet (1 to 4), a held breath (5), a burst (6), one long fall (scene 3), then a dry, lonely comedy (scene 4).

## A gap the outline shows

The story says the party came down the wires too, from outside, and no one in the lab noticed. No beat shows it, so a reader would think the fighter had always been in the game.

## Questions

Asked 2026-12-19. Write on the `Answer:` lines, or change the beats above directly.

1. **The beats**: are these right, six beats and six panels, and in the right order? Recommended: yes.
   Answer: Yes, once the spark in question 2 is in. (Bruce, 2026-12-25)
2. **The gap**: should "Into the cable" hint that someone else is in the cable? Recommended: yes, a small spark running ahead of us, with no explanation.
   Answer: Yes, a small spark running ahead of us, with no explanation. (Bruce, 2026-12-25)
3. **Type of thing**: a game's opening, as a cut scene that turns into play at scene 4? Recommended: yes. Scenes 1 to 3 are then drawn as film-style panels, and scene 4 as the player's own screen.
   Answer: Yes. (Bruce, 2026-12-25)
4. **The lab's look**: what should it be drawn like? Recommended: flat 1970s print illustration, in the browns, oranges and beige the story names, with slightly worn ink. Alternatives: a pixel-art cut scene, or a faded photograph.
   Answer: Flat 1970s print illustration, as recommended. (Bruce, 2026-12-25)
5. **The feel**: what should it feel like, and never feel like? Recommended: warm, dry and a little lonely; never a parody that laughs at the developers.
   Answer: Warm, dry and a little lonely; never laughing at the developers. (Bruce, 2026-12-25)
6. **References**: any games, films, comics or art to draw from, or to stay away from?
   Answer: 
