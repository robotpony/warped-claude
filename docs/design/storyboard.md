# Storyboard skill

A design skill that turns an idea into a storyboard: a short run of panels showing one person getting from a trigger to an outcome. Asked for by Bruce, 2026-12-19, as a design skill "with steps, and shapes, and data formats". Everything below is a proposal until the questions are answered.

## Review notes

Bruce's notes on the draft, cleaned up as they come in, each with what it changes below. The sections below aren't rewritten until the notes settle.

1. **A storyboard captures the feel and vibrancy of an app, and helps tell its story.** (Bruce, 2026-12-19)
   Changes: the draft only covers the order of events. Each frame also needs its feel: mood, energy, colour, motion. The all-rough drawing style (question 5) no longer fits.
2. **It draws on art design, swatches, colour guides and style guides.** (Bruce, 2026-12-19)
   Changes: a new first step gathers these, and the data format gets a `style` block that points to them, so every frame draws from the same palette and type. If a project has none, see note 4.
3. **A mock maps features to experience; a storyboard gives mocks their context: flow, transitions and documented direction.** (Bruce, 2026-12-19)
   Changes: the join between two frames becomes data of its own (what moves, how, and what it should feel like), where the draft only checks joins in step 5. Direction is written on the board, so a mock can be judged against it. Mocks can also come first and be placed in frames, so "Where it fits" isn't a one-way order.
4. **A missing style guide or art sample becomes a side-quest of the storyboard skill.** (Bruce, 2026-12-19)
   Changes: the first step lists what the project has and what's missing. Each missing piece is a small job of its own, with its own file and review, and the board picks up the result. The story and beats can carry on meanwhile; styled frames wait.
5. **The design artifacts are always updated as one set.** They may have versions and evolutions. (Bruce, 2026-12-19)
   Changes: the skill looks after the set, not just the board. A change to one piece means checking the others (› The design set).
6. **A storyboard needs a defined list of pieces to be considered complete.** (Bruce, 2026-12-19)
   Changes: a first list is in › The design set, for Bruce to mark up.
7. **Mocks are required for a complete storyboard, but can be pulled out of it as needed.** (Bruce, 2026-12-19)
   Changes: mocks aren't a stage to finish first. A frame that needs more detail has a mock pulled from it, starting from that frame's screen, style and direction, and the frame then links to the mock.
8. **Sound, motion, movement, narration, flow and the rest are all included. Think movie-level storyboards, especially for apps that tell a real story.** (Bruce, 2026-12-19)
   Changes: the draft ruled film-style boards out, and that's reversed. A frame carries tracks, as a film board does (› Panel tracks), and the set gains motion, sound and voice guides.
9. **Apps that tell a story: wrpg tells one literally, and not-a-chef tells a pretty good one (how to cook comfort foods).** (Bruce, 2026-12-19)
   Changes: a story can be a plot, or a way of doing something. Both are candidates for the first board (question 6).
10. **Boards stay static for now, like a comic book.** (Bruce, 2026-12-19)
   Changes: no playback. The tracks have to read on a still page, so the board borrows how comics do it (› Comic page).
11. **The skill starts with an outline, then asks about art direction and the type of thing being storyboarded.** (Bruce, 2026-12-19)
   Changes: › Steps is rewritten in that order. Gathering styles, which notes 2 and 4 put first, moves after the outline.
12. **A storyboard is a form of Markdown, done the Hugo way: the outline grows fenced blocks, as in hugo-warped.** (Bruce, 2026-12-19)
   Changes: › The fence replaces the JSON data format, and answers question 4. The outline and the board become one file.
13. **Name the structures before designing the fence.** (Bruce, 2026-12-19)
   Changes: › Names is new, and the fence waits for it. The sections below keep their old words until the names are agreed, then change in one pass.
14. **A list of core parts and a list of principles to work from.** (Bruce, pasted 2026-12-19, with research to follow)
   Changes: › Parts and › Principles are new. The names are agreed for now (questions 10, 11 and 13), and the sections below use them.

## Names

Proposed from note 13, for Bruce to edit in place. One name for each thing, used the same way in the docs, the fence and the skill.

### The structure, largest first

| Name | Is | In wrpg's opening | Not called |
|---|---|---|---|
| **Design set** | Every design piece a project shares, versioned together | wrpg's boards, looks, guides and mocks | |
| **Storyboard** (board) | One story, start to finish, in one Markdown file | The opening | flow (already a fence) |
| **Scene** | A run of beats in one place, with one look | Down the wires | section, sequence |
| **Beat** | One thing that happens, as a sentence. Story, not picture | "The fighter objects" | step, event |
| **Panel** | One drawn box. A beat takes one panel or several | The screen, square on | cell ("frame" is fine) |
| **Layer** | One thing a panel carries besides its picture: sound, speech, time and so on | "One beep" | track, field |

### Between and around

| Name | Is | In wrpg's opening | Not called |
|---|---|---|---|
| **Transition** | What happens between two panels or two scenes | The view tips off the screen | join, next |
| **Gutter** | The space that draws a transition on the page | None: the panels run together | |
| **Strip** | A row of panels | The fall, as one long row | row |
| **Path** | The order the panels are read in: line, branch, loop, lanes, before and after | A line | shape, flow |
| **Pacing** | Time and feel read across a scene | Slow, a held breath, a burst, a fall | |

### The layers

| Name | Holds | Now in the fence as |
|---|---|---|
| **Action** | What's happening in the picture | plain text |
| **Shot** | How close we are, and where the eye goes | `frame:` |
| **Motion** | What moves, and how | `move:` |
| **Sound** | Effects and music | `sound:` |
| **Narration** | The narrator's words | `narration:` |
| **Speech** | A character's words | `say:` |
| **Lettering** | Words that exist in the world, on a sign or a screen | `shown:` |
| **Time** | How long the panel holds | `time:` |
| **Feel** | The emotion, and where the energy is going | `feel:` |

### The design

| Name | Is | In wrpg's opening | Not called |
|---|---|---|---|
| **Medium** | The type of thing being storyboarded | A game's opening | type, kind |
| **Direction** | What it should feel like, and never feel like, in words | Open, question 5 in the outline | |
| **Look** | One named way of drawing: palette, type, line and texture. A scene has one | The lab's, and the wireframe's | style, theme |
| **Guide** | A shared reference in the design set: colour, type, motion, sound or voice | None yet | |
| **Stage** | How far along a board is: outline, rough, final | Outline | |

## Parts

Bruce's list of core components, checked against the names above. The source wasn't given, so it's to be confirmed by the research.

| In the list | Here | Change it suggests |
|---|---|---|
| Panels (frames) | Panel | None. "Frame" is a fine second word |
| Visuals, thumbnails | **No name yet** | Add **Picture**: the sketch, photo, mockup or art in a panel. The names covered everything around it and missed it |
| Shot and scene IDs | Names only, such as `wires/build-complete` | Add **numbers** to the drawn board (3.2 is scene 3, panel 2), worked out from the order, for talking about it. Links keep using names, which don't change when a panel is added |
| Project header | Nothing | A title, date, version and stage at the top, from the file's frontmatter |
| Action and shot descriptions | Action, Feel | Add **light**, and have Action say who's in the panel |
| Camera and movement | Shot, Motion | Shot covers distance **and angle**. Motion has to say whether the camera moves or something in the picture does |
| Audio and dialogue | Sound, Narration, Speech | None |
| Timing and transitions | Time, Transition | A short set of transitions with fixed names: cut, fade, dissolve, wipe, and run-on (no gutter) |

**The medium picks the extras.** The core parts are the same for every board, and each medium adds or swaps a few:

| Medium | Adds | Drops |
|---|---|---|
| App or product flow | Who it's for and their situation, screen states, what the person does to the screen | Camera angles, unless a transition needs one |
| Game | What the player controls, and when control starts and stops | |
| Video or teaching | What the viewer should learn, clip names, on-screen callouts | |

**Review notes** belong on any board: a place for feedback beside each panel, which the `Answer:` lines do for questions now.

## Principles

From Bruce's list, each with the check it gives the skill. They're used when a board is walked (› Steps, 5).

| Principle | Check |
|---|---|
| **Show, don't tell** | Cover the words. Does the picture still carry the feeling and the turn in the story? |
| **Cut for a reason** | What does each new panel show that the last one didn't? If nothing, join them, or say why the repeat is meant |
| **Keep continuity** | Does movement keep its direction across the gutter? Do the light, the eye lines and the layout of the place hold? |
| **Compose for what matters** | Where does the eye land first, and is that the point of the panel? Do the angle, the empty space and a limited palette support it? |
| **Thumbnails before polish** | Is this only as finished as its readers need? Stick figures and arrows are enough to test an idea |

A limited palette doesn't fight the vibrancy in note 1: a few strong colours read as more vivid than many.

**Tried on wrpg's two fences**, they find three things:

1. **Waking up** has three panels with the same corridor and the same shot. By the second check that's one panel with more balloons, unless the stillness is the joke. Recommended: keep all three, as a deadpan repeat, and say so in the board.
2. **Into the cable** needs a direction. If the view falls left to right there, it has to enter the corridor the same way.
3. **The fighter's arrival** is told by no one and shown by nothing, which is the gap the outline already lists.

## The design set

Proposed from notes 4 to 6. The pieces that belong together, and what each needs before the storyboard counts as complete.

| Piece | Complete when | If it's missing | Shared by |
|---|---|---|---|
| Story | Who, trigger and outcome are named | Ask the user | One board |
| Direction | A few lines say how the app should feel, and what it should never feel like | Ask the user | The project |
| Panels | Every beat has a styled panel with a caption, ending in an outcome | Draw them | One board |
| Tracks | Every panel has each track filled in, or marked "none" on purpose (› Panel tracks) | Write them | One board |
| Transitions | Every join says what moves, how, and how it should feel | Write them | One board |
| Colour guide | Swatches have names, values and uses, in light and dark if the app has both | Side-quest | The project |
| Type and style guide | Typefaces, sizes, spacing, and the look of common parts | Side-quest | The project |
| Art samples | At least one approved sample of each kind of art the app uses (icons, illustration, texture) | Side-quest; AI-generated art needs approval first | The project |
| Motion guide | Speeds, easing and the few signature movements are named | Side-quest | The project |
| Sound guide | Each kind of sound has a character and a sample or reference, or the project says it's silent | Side-quest | The project |
| Voice guide | How narration and interface words read, with examples | Side-quest | The project |
| Mocks | Each key screen has a mock, linked from its panels | Pull it from its panel | The project |

How the set stays together:

- **One version for the set**, in a small `design-set` file that lists each piece, where it lives and its state: missing, draft or approved. Git keeps the old copies.
- **A change to one piece flags the others that use it.** A new palette marks every board and mock drawn with the old one "to check". They're updated or confirmed in the same round.
- **A new version when the direction changes**, not for every fix, with a line on what changed and why. That list is the record of how the design evolved.
- **Complete** means every piece is approved and nothing is marked "to check".

## Panel tracks

Proposed from note 8. What runs through each panel besides its picture, borrowed from film boards.

| Track | Says | Example |
|---|---|---|
| Action | What the person does, and what the app does back | She drags the card; the stack parts to make room |
| Framing | How close we are, and where the eye goes | Close on the card, the rest of the desk soft |
| Movement | What moves within the panel, and how | The card lifts, tilts and settles |
| Sound | Effects, music, or silence on purpose | Paper slide, then a soft tap |
| Narration | Words spoken or shown that carry the story, in the app's voice | "Right where you left it." |
| Time | How long the panel holds | 1.5 seconds |
| Feel | The emotion at this point, and whether energy is rising or falling | Relief, settling |

Transitions sit between panels and use the same tracks: what carries across, what moves, what's heard and how long it takes. Panels group into scenes, and scenes into the story, so a long board can be read at any of the three levels.

Flow is read across the whole board: the Feel and Time tracks drawn as a line under the panels show the story's pacing, and where it sags.

A track marked "none" is a decision. A blank one is a gap, and the board isn't complete.

## Comic page

Proposed from note 10. How each track shows on a still page.

| Track | On the page |
|---|---|
| Action | The picture itself, caught at the moment that matters |
| Framing | The crop, and the panel's shape: wide for a place, tight for a detail |
| Movement | Motion lines and ghosted positions, or one action split over two or three narrow panels |
| Sound | Lettering in the art, drawn the way it sounds |
| Narration | Caption boxes for a narrator, balloons for a speaker |
| Time | Panel width: a long hold is a wide panel, a quick beat is a narrow one |
| Feel | Colour, contrast and line weight, and whether the art stays in its border |
| Transitions | The gutter between panels: narrow for a cut, wide for a jump in time, none when one thing runs into the next |

A scene is a page or part of one. Production notes (exact timings, sound references, easing) sit under the panel in small type and can be hidden, so the board reads as a comic first.

**Style can change by scene.** wrpg's opening goes from a lab in browns and oranges to white wireframe on black, so a scene can name its own style and the gutter between them carries the change.

## Where it fits

A brief says why. A mock says what one screen looks like. Nothing in between shows the order of events, so gaps between screens (the wait, the email, the second visit) turn up late, in mocks or in code.

| Artifact | Answers | Made by |
|---|---|---|
| Brief | Is it worth doing, and in what shape? | `/product:brief` |
| **Storyboard** | What happens, in what order, to whom? | this skill |
| Mock | What does this screen look like? | `commander:lead` › `mocks.md` |

It isn't a flowchart of every path or a screen spec. It is as full as a film storyboard, with sound, movement, narration and timing (note 8).

## Steps

Rewritten from the review notes. The user reviews after steps 1, 2 and 5.

1. **Outline.** Who, trigger and outcome, then scenes and their beats: plain sentences, one event each, with no look chosen. End with the pacing in a line and any gaps found. If the story is already written somewhere, take it from there and point to it.
2. **Ask.** What type of thing is this (an app flow, a game opening, a site, a how-to), and what's the art direction: look, feel, what it should never feel like, references? Numbered questions, each with a recommendation drawn from the outline. Nothing is drawn before these are answered.
3. **Gather the design set** (› The design set). List what the project has and what's missing. Each missing piece becomes a side-quest with its own review.
4. **Rough page.** Pick the path, then lay out the panels: size, framing and captions, with every track filled in or marked "none" (› Panel tracks).
5. **Walk it.** Read the captions alone, then check each gutter: what carries across, and what if the person doesn't follow? Gaps become new panels or numbered questions.
6. **Styled page.** Draw the panels from the approved design set.
7. **Pull mocks** from the key panels as they're needed, and mark the set complete when every piece is approved.

## Paths

The arrangement of the whole board, picked by what the story does.

| Path | Use it when | Drawn as |
|---|---|---|
| Line | One person, one sitting, start to finish. The default. | A row that wraps |
| Branch | One choice or failure changes what follows | A main row, with a side row leaving from a panel |
| Loop | The value is in coming back (daily use, a game round) | A row with a return arrow from last panel to first |
| Lanes | Two or more people or systems hand work to each other | One row per actor, on a shared timeline |
| Before and after | The point is what changes against today | Two rows, matched beat by beat |

A board has one path. A story that needs two is two boards.

## Panel kinds

What a single panel shows.

| Kind | Shows | Typical place |
|---|---|---|
| Scene | The person, where they are, what's going on around them | Opening, and after a wait |
| Screen | A rough whole screen, only the parts that matter labelled | The middle |
| Close-up | One control or message, at the moment it matters | The key decision |
| Message | Something arriving from outside: an email, a notification, a person | A handoff |
| Gap | Time passing, with how long | Between sittings |
| Outcome | What's now true for the person, not a success screen | The last panel |

Two checks come from this table: a board that's all screens has lost the person, and a board with no outcome hasn't finished.

## The fence

Proposed from note 12. It follows hugo-warped's shared grammar (`fences/README.md` there): keyword lines, cells split on `|`, `←` notes that are never drawn, and bad lines skipped with a warning. A new type starts in one project and gets its own page in hugo-warped when a second wants it, so it starts here.

**One file, growing.** A storyboard is the outline's Markdown file. A heading is a scene, and its numbered beats come first. When the beats are agreed, the scene gets one `storyboard` fence, with a panel per beat. Prose around the fences holds direction and questions.

**One fence per scene**, because a scene is a comic page or part of one, so its panels are laid out together. `flow` groups its rows the same way.

| Line | Holds | Draws as |
|---|---|---|
| `panel: Name` | Starts a panel. The name is how a mock or a test points to it: `wires/build-complete` | Not drawn, except with the notes showing |
| Plain text | The action: what's in the picture | The description, until there's art |
| `art: file.png` | The picture, once approved | The picture |
| `shown: TEXT` | Words in the world or on the screen | Lettering in the art |
| `narration: Text` | The narrator | Caption box |
| `say: Who \| Words` | Speech | Balloon |
| `sound: …` | Sound, or `none` | Lettered effect |
| `frame: …` | Framing | The crop; a note |
| `move: …` | Movement, or `none` | Motion lines; a note |
| `time: 3s` | How long it holds | Panel width |
| `feel: …` | Emotion and energy | The pacing line under the scene |
| `next: …` | The transition to the next panel | The gutter |
| `caption: …` | One line for the whole scene, last | Under the block, as in every type |

- **Only `panel:` and its plain text are needed** for a rough board. A track left out shows as a gap; `none` is a decision.
- **`shown:`, `narration:` and `say:` can repeat**, and draw in the order written.
- **Attributes**: `name` labels the scene, and `style` names the look it's drawn in, so wrpg's lab and its wireframe can differ.
- **Plain text has to read on its own**: in Obsidian or on GitHub the fence is source, and should read like a shot list.

Scenes 3 and 4 of `storyboards/wrpg-opening.outline.md` are written this way, as a test: one is all movement, the other all talk.

Not settled in text yet: branches, loops and lanes (› Paths), and panels that overlap or run the full page.

## What the skill ships with

- `SKILL.md`: the steps, when to use it, and a done-check
- `fence.md`: the fence's grammar, with examples, written to move to hugo-warped later
- `shapes.md`: paths and panel kinds
- `template.md`: an empty outline
- The Hugo hook and its CSS, which draw the fence as a comic page (question 8)

## Questions

Phase 7, asked 2026-12-19. Recommendation first.

1. **What it's for**: product and interface flows first, with games and video left for later? Partly answered by note 8: movie-level boards, especially for apps that tell a real story. Still open: whether games and video themselves are in the first version. Recommended, changed: games yes, since the tracks now cover them; video later.
2. **"Shapes"**: did you mean both levels, the board's arrangement and the kinds of frame? Recommended: both, as drafted.
3. **Home**: a new `design` plugin (`/design:storyboard`), rather than adding it to `product` or `mx`? Recommended: yes. `mocks.md` and the questions panel could move there later.
4. **Source format**: JSON in a script file, or Markdown? First recommended: JSON.
   Answer: Markdown, with fenced blocks in hugo-warped's style. (Bruce, 2026-12-19)
5. **Drawing**: how finished should frames look? Recommended, changed after review notes 1 and 2: two passes. Rough frames while the beats are being settled, then styled frames in the project's real palette and type, which can hold mocks or approved art. First asked as rough wireframes only, with no AI-generated pictures.
6. **First real board**: wrpg or not-a-chef (note 9)? Recommended: wrpg's opening, from the title to the fighter waking up (`docs/story/intro.md` there). Its beats are written, with narration, sound, a camera move and a change of style, so it tests nearly every track. Then not-a-chef, to test a story with no plot.
7. **Playing the board**: should the page play itself as a film's animatic does? First recommended: yes, after the still board works.
   Answer: No, static for now, like a comic book. (Bruce, 2026-12-19)
8. **Where it's drawn first**: a Hugo hook needs a site, and neither this repo nor wrpg is one. A small preview site that ships with the skill, or one of your sites? Recommended: the small preview site. It can draw a storyboard from any project, and the hook can be copied to a theme when a site wants to publish one.
   Answer: Hugo in this repo to start, packaged for the skill later. (Bruce, 2026-12-19)
9. **One fence per scene**, as drafted, or one per panel with prose between them? Recommended: per scene, so the page can be laid out as a comic.
   Answer: To be decided, after the names. (Bruce, 2026-12-19)
10. **Panel or frame**: which word for one drawn box? Recommended: panel. It's the comic word, and "frame" also means framing. The catch is that "panel" is also the questions panel, and a `tabs` panel.
   Answer: Panel. Both words are valid. (Bruce, 2026-12-19)
11. **Beats and panels**: keep them as two things, so one beat can take several panels? Recommended: yes. Beats are agreed as story before anyone decides how many pictures they take.
   Answer: Yes. The Markdown outline is the beats, in its headings and paragraphs. (Bruce, 2026-12-19)
12. **Layer or track**: which word for what a panel carries? Recommended: layer. "Track" suggests something that plays, and boards are static.
   Answer: To be decided; it's not clear yet where this fits. (Bruce, 2026-12-19) Recommended since, from note 14: neither. Call them **parts**, the word Bruce used for his list: a panel has parts, and the medium says which.
13. **The rest of the names**: good as listed? Change any in the tables.
   Answer: Yes, for now, with research to confirm. (Bruce, 2026-12-19)
