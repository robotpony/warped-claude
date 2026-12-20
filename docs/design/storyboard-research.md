# Storyboard research

Checks the names, parts and principles in `storyboard.md` against how others do it. Done 2026-12-19, for Bruce. The format it led to is in `storyboard-format.md`.

## What it confirms

1. **Panel, scene, transition and caption are the right words.** Comic scripts are built from numbered pages and panels [1, 2]. One trap: in animation a "scene" is a single camera setup, which live action calls a "shot" [6]. Ours is the live-action and everyday meaning: one place, several panels.
2. **Writing comes before drawing.** Nielsen Norman Group's UX storyboard steps say to write out the steps and join them with arrows before opening a template [3]. That's the outline-first rule.
3. **A storyboard opens with who and what.** UX storyboards have three parts: a specific scenario, visuals and captions. Captions cover the person's actions, surroundings, emotional state and device [3]. That matches who, trigger, outcome, Action and Feel.
4. **Action, words, timing and notes are the standard parts of a panel.** Storyboard Pro's default fields are Dialogue, Action Notes, Slugging (timing) and Notes [6].
5. **Mark where the player gets control.** Game sources treat the handover between cut scene and play as something to draw on the board [7].

## What it changes

1. **Sound, narration and speech are written the same way.** The Dark Horse guide says sound effects and captions are "indicated just like dialogue", all in the order they're read [1]. So words and captions belong together in reading order, which ordinary Markdown gives for free.
2. **Speech has modifiers**: off-panel, whisper, burst, weak, thought [1, 2]. They go in brackets after the name.
3. **Panel size shouldn't come from time.** Summaries of McCloud say a longer panel can stretch time, but also that what's in a panel sets its duration more than its shape does [8]. A big moment can be quick. Size becomes its own setting, and time stays a note.
4. **Words have a limit.** About 25 words a balloon and 50 a panel, and three or four panels a page for action [1].
5. **Camera words can be borrowed.** The Prose Storyboard Language, made to be read by people and machines, uses eight shot sizes (extreme close-up to extreme long shot), low and high angles, and pan, dolly, crane and zoom. Its transitions are cut, dissolve and fade [4]. We don't need all of it, but should use the same words.

## Where we differ, on purpose

- **Fidelity.** NN/g says storyboards are most valuable at low fidelity [3]. Bruce wants boards that carry an app's feel. The stages settle it: rough for the story, final for the feel.
- **Layout.** Dark Horse leaves exact layout to the artist [1]. Here the page is drawn by a hook, so the writer gives a size and the hook does the rest.

## Text formats that already exist

| Format | Marks a panel with | Speech | Missing |
|---|---|---|---|
| Stripdown, a Markdown superset [5] | `### Panel 1` | `Speaker:`, with the words on the next line | Camera, transitions, layout; names no renderer |
| Panels, by wartman [9] | `[]` | `FRED FREDSON (OFF)` | Camera, transitions, layout; early, two commits |
| Comic Scripter, for Obsidian [10] | A line reading `Panel` | `Name:` | Camera, transitions; styles the editor only |
| Prose Storyboard Language [4] | One sentence per shot | None: sound is left for later | Words of any kind |

Nobody joins the two halves: the comic formats have words and no camera, and the film one has a camera and no words. None uses fences, so none would fit the sites as it stands. Stripdown's `### Panel 1` heading, with the words as text under it, is closest to ours. A fence for the picture adds the half it's missing.

## How sure this is

- Read directly: 1 to 5, 9 and 10.
- From search extracts only, since the pages wouldn't load: 6, 7 and 8.
- McCloud's book itself wasn't read. His six kinds of panel transition (moment, action, subject, scene, aspect, non-sequitur) are confirmed by name [8], but not used in the format yet.

## Sources

1. [Dark Horse script format guide](https://images.darkhorse.com/darkhorse08/company/submissions/DHScriptFormatGuides.pdf)
2. [Blambot, Comic Script Basics](https://blambot.com/pages/comic-script-basics)
3. [Nielsen Norman Group, Storyboards Help Visualize UX Ideas](https://www.nngroup.com/articles/storyboards-visualize-ideas/)
4. [The Prose Storyboard Language, Ronfard and others](https://arxiv.org/pdf/1508.07593v4)
5. [Stripdown guide](https://machindo.github.io/stripdown/guide)
6. Toon Boom, [terminology](https://learn.toonboom.com/modules/advanced-preferences/topic/animation-and-live-action-terminology) and [caption fields](https://docs.toonboom.com/help/storyboard-pro-24/storyboard/caption/about-default-panel-caption.html)
7. [A guide to playable cinematics](https://www.seeles.ai/resources/blogs/how-to-turn-storyboards-into-a-playable-cinematic-adventure-prototype-with-ai), a vendor's blog, so weak evidence
8. [SuperSummary on Understanding Comics](https://www.supersummary.com/understanding-comics/chapters-3-6-summary) and [Hooded Utilitarian on closure](https://www.hoodedutilitarian.com/?p=67985)
9. [Panels](https://codeberg.org/wartman/panels)
10. [Comic Scripter](https://community.obsidian.md/plugins/comic-scripter)
