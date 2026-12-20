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
---

# wrpg opening: outline

A test of the storyboard skill's first step (`../storyboard.md` › Steps). The story is wrpg's own, from `docs/story/intro.md` in that repo, from the title to the fighter waking up. Nothing here changes that file. No look is chosen yet.

Scenes 3 and 4 are expanded into `panels` fences, to try the format (`../storyboard-format.md`). The framing, movement, sound, times and feel in them are proposed.

## Scene 1 · The title

1. The game's name turns slowly in the dark, over `PRESS ANY KEY`.
2. A key is pressed. The letters collapse into lines and fade.

## Scene 2 · The lab, 1977

3. A basement lab: an aisle runs to one big machine, with developers typing at desks down both sides. *In 1977, in a basement lab, a few people were making a game.*
4. They keep typing. *They had one computer, nine weeks, and a lot of coffee. The game was not finished.*
5. The typing stops. Someone presses one key. *They released it anyway.*
6. The lab cheers, and printer paper goes up like streamers.

## Scene 3 · Down the wires

7. One screen, close up: `BUILD COMPLETE. 0 ERRORS. 312 WARNINGS.`
8. We tip off the screen and follow its cable across the desk, along the floor and into the big machine.
9. The cable becomes a line, and the line becomes the edge of a corridor.

```panels {name="wires"}
panel: Build complete
One screen in the noisy lab.
sign | BUILD COMPLETE. 0 ERRORS. 312 WARNINGS.
sfx  | cheering, going muffled
shot: close-up, square on
feel: proud, with a wobble        ← 312 warnings is the joke
time: 2s
next: run-on | the view tips off the bottom of the screen

panel: Into the cable | full
The cable runs over the desk, along the floor and into the big machine.
sfx  | a hum, rising over the cheer
shot: wide, low angle
move: camera | falls along the cable, left to right, faster and faster
feel: a slide you can't stop
time: 4s
next: run-on | the colour drains out along the cable

panel: A line becomes a place
The cable is a white line on black, and the line is the edge of a corridor.
sfx  | beep
shot: first person, down the corridor
move: camera | slows, then stops dead
feel: alone
time: 3s

caption: From the lab, down the wires, into the game.
```

## Scene 4 · Waking up

10. The narrator announces four heroes, then corrects it to one. Three of the four party slots read `SLOT NOT ENABLED`.
11. The fighter objects: "I'm not a hero. I was on my way somewhere."
12. The narrator carries on regardless: to walk forward, press up. "Up what?"

```panels {name="waking"}
panel: Four heroes
An empty corridor. The party panel has one line of stats, and three that aren't there.
cap     | FOUR HEROES ENTER THE DUNGEON.
cap     | ONE HERO ENTERS THE DUNGEON.
sign    | SLOT NOT ENABLED
shot: first person, down the corridor    ← holds for the whole scene; the stillness is the joke
feel: deadpan
control: none
time: 4s

panel: Not a hero
The same corridor. Nothing has moved.
Fighter | I'm not a hero. I was on my way somewhere.
time: 3s

panel: Up what?
The same corridor, waiting for a key.
cap     | YOU ARE A BRAVE FIGHTER. TO WALK FORWARD, PRESS UP.
Fighter | Up what?
sfx     | beep
move: cursor | blinks
feel: lonely and funny
control: player
time: holds until a key is pressed

caption: The fighter wakes up, and the narrator is already wrong.
```

## Pacing

Slow and quiet (1 to 4), a held breath (5), a burst (6), one long fall (7 to 9), then a dry, lonely comedy (10 to 12).

## A gap the outline shows

The story says the party came down the wires too, from outside, and no one in the lab noticed. No beat shows it, so a reader would think the fighter had always been in the game.

## Questions

Asked 2026-12-19. Write on the `Answer:` lines, or change the beats above directly.

1. **The beats**: are these twelve right, and in the right order? Recommended: yes.
   Answer: 
2. **The gap**: should beat 8 hint that someone else is in the cable? Recommended: yes, a small spark running ahead of us, with no explanation.
   Answer: 
3. **Type of thing**: a game's opening, as a cut scene that turns into play at beat 10? Recommended: yes. Beats 1 to 9 are then drawn as film-style panels, and 10 to 12 as the player's own screen.
   Answer: 
4. **The lab's look**: what should it be drawn like? Recommended: flat 1970s print illustration, in the browns, oranges and beige the story names, with slightly worn ink. Alternatives: a pixel-art cut scene, or a faded photograph.
   Answer: 
5. **The feel**: what should it feel like, and never feel like? Recommended: warm, dry and a little lonely; never a parody that laughs at the developers.
   Answer: 
6. **References**: any games, films, comics or art to draw from, or to stay away from?
   Answer: 
