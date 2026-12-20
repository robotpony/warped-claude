# wrpg opening: outline

A test of the storyboard skill's first step (`../storyboard.md` › Steps). The story is wrpg's own, from `docs/story/intro.md` in that repo, from the title to the fighter waking up. Nothing here changes that file. No look is chosen yet.

Scenes 3 and 4 are expanded into `storyboard` fences, to try the format (`../storyboard.md` › The fence). The framing, movement, sound, times and feel in them are proposed.

- **Who**: the player, who becomes the fighter
- **Trigger**: they start the game
- **Outcome**: they're alone inside a game nobody finished, with a narrator they can't trust, and they want to press the next key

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

```storyboard {name="wires"}
panel: Build complete
One green-lit screen in the noisy lab.
shown: BUILD COMPLETE. 0 ERRORS. 312 WARNINGS.
frame: close-up, square on
move: none
sound: cheering, going muffled
time: 2s
feel: proud, with a wobble        ← 312 warnings is the joke
next: no gutter; the view tips off the bottom of the screen

panel: Into the cable
The cable runs over the desk, along the floor and into the big machine.
frame: follows the cable, floor level
move: falling forward, getting faster
sound: the cheer fades under a rising hum
time: 4s
feel: a slide you can't stop
next: no gutter; the colour drains out along the cable

panel: A line becomes a place
The cable is a white line on black, and the line is the edge of a corridor.
frame: first person, looking down the corridor
move: slows, then stops dead
sound: one beep
time: 3s
feel: alone
next: cut

caption: From the lab, down the wires, into the game.
```

## Scene 4 · Waking up

10. The narrator announces four heroes, then corrects it to one. Three of the four party slots read `SLOT NOT ENABLED`.
11. The fighter objects: "I'm not a hero. I was on my way somewhere."
12. The narrator carries on regardless: to walk forward, press up. "Up what?"

```storyboard {name="waking"}
panel: Four heroes
An empty corridor. The party panel has one line of stats, and three that aren't there.
narration: FOUR HEROES ENTER THE DUNGEON.
narration: ONE HERO ENTERS THE DUNGEON.
shown: SLOT NOT ENABLED
frame: the player's own screen
move: none
sound: none                       ← silence after the fall
time: 4s
feel: deadpan
next: cut

panel: Not a hero
The same corridor. Nothing has moved.
say: Fighter | I'm not a hero. I was on my way somewhere.
frame: the player's own screen
move: none
sound: none
time: 3s
feel: put out
next: cut

panel: Up what?
The same corridor, waiting for a key.
narration: YOU ARE A BRAVE FIGHTER. TO WALK FORWARD, PRESS UP.
say: Fighter | Up what?
frame: the player's own screen
move: a cursor blinks
sound: one beep
time: holds until a key is pressed
feel: lonely and funny
next: the player takes over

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
