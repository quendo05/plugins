---
name: build
description: "Build or change a clean, minimal PowerPoint deck: one message per slide, few words, no boxes, one visual idea from start to end. Use for \"build the presentation from the brief\", \"make me clean slides\", \"change slide 6\", \"minimalist but eye-catching\", \"bau die Präsentation\", \"mach die Folien cleaner\", \"Folie 5 anpassen\". Use looks to choose a style and motion for animation."
---

# Build

**Every slide shows one thing. Whatever doesn't help show it comes off.**

Read the pptx skill first if there is one. It knows the file format and its traps. Where its design advice differs from the rules below (cards, icons in circles, a different layout on every slide), these rules win.

## Style

- **One message per slide, and the title says it.** "When the network drops, the buffer waits", not "Buffer".
- **About 25 words at most.** The explanation goes into the speaker notes. If it doesn't fit, cut words. Don't shrink them.
- **No boxes, cards, frames, or decoration.** Group things by position and white space. A shape is there because it stands for something, and then it stands for the same thing on every slide.
- **One idea carries the deck.** A line, a shape, a place. If a line leaves a slide on the right, it enters the next one at the same height, width, and color.
- **White space is part of the picture.** Use white or one calm background, one leading color, and one accent.
- **Red means something broke.** Use it for that and for nothing else.
- **Big and small.** Titles from 36 pt, text from 18 pt, sources 12 pt. A number that matters may fill half the slide.
- **Real things over symbols.** A photo of the machine or a screenshot of the prototype beats an icon. Crop it and give it room.
- **Tables and charts are native and plain.** No grid lines. Color only the row or bar you talk about.
- **Editable.** Real text, shapes, and charts, with colors and fonts in the theme.
- **The last slide is quiet.** It stays up during the questions, so it holds the questions, a thank you, or the one result to remember. No filler sentence.

## Build it

1. Read `deck-brief.md` if there is one, all of it. Facts, numbers, and quotes come from there. Don't add any. If there is no brief, settle audience, length, and message with the user in one question.
2. If no look is chosen, run [looks](../looks/SKILL.md). If one is chosen but never tried on this content, build three slides, show them, and wait, unless the user asked for everything at once.
3. Keep the generator in the project, for example in `deck-src/`. A script in a temp folder is gone when the user wants a change next week. Copy `deck.js` and `draw.js` there too, since the plugin's own folder changes with every update.
4. Build the rest. Put the spoken text into the notes, with `[CLICK]` where one is due.
5. Add movement with the [motion](../motion/SKILL.md) skill, only where the brief or the content calls for it.
6. Run [check](../check/SKILL.md). Look at every slide before the user does.

### Start from the scripts

[`scripts/deck.js`](./scripts/deck.js) sets up the theme, three layouts (`opening`, `page`, `number`), and the notes. [`scripts/draw.js`](./scripts/draw.js) comes with it and draws what pptxgenjs makes hard, all as editable shapes: straight lines between any two points, smooth lines through many, and outlines from an SVG path. They need `pptxgenjs`, which brings `jszip` along.

```js
const { C, slide, text, line, flow, svg, save } = require('./deck.js')({ title: 'My talk', colors: { lead: '004876' } });
const s = slide('page', 'When the network drops, the buffer waits', { label: 'Solution', source: 'Own test', notes: 'Spoken text. [CLICK] More.' });
flow(s, [[0, 4], [4.7, 3.2], [13.333, 4.6]], { name: 'Path@l1.2w0.1', width: 6 });
text(s, 'Buffer', 4, 2.4, 3, 0.5, { fontSize: 24, color: C.lead });
save('deck.pptx');
```

The canvas is 13.333 by 7.5 inches. A line from 0 to 13.333 reaches both borders. Take colors from `C`, so the user can change them in one place in PowerPoint. Put build, animate, and render into one command, because you will run them many times.

## Change it

- **Touch only the slides the user named.** If others have the same problem, say so and leave them alone.
- **A question is not an order.** "Would it make sense to", "give me ideas", and "just tell me" get an answer and no new file.
- **Never lose their version.** A new direction gets a new file, such as `_v2`. Small corrections go into the current file. Before you regenerate a deck, check whether it changed since your last build. If the user edited it by hand, carry their edits over first.
- **The file may be open.** A `~$name.pptx` next to it means PowerPoint has it. Save under a new name beside it and say so.
- **Something looks off to them.** Fix the cause, not only the spot. If a line doesn't meet on one border, look at all of them.

**Reply:** a link, what is on the slides now, the number of clicks, and what the user has to settle before the talk: open facts, and permission for logos, photos, and names. Say what you looked at as images or film, and that nobody has clicked through it live yet.
