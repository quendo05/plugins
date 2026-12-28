---
name: motion
description: "Animate slides so the movement tells the story, and fix animations that feel slow, busy, or out of order. Use for \"animate slide 4\", \"let the line flow into the cloud\", \"show this on click\", \"it stops for a moment when I click\", \"animier die Folie\", \"lass das nacheinander erscheinen\", \"das wirkt nicht smooth\". Works on PowerPoint for Windows."
---

# Motion

**Something moves because it moves in the story: data flows, a link breaks, a camera goes closer. Everything else stands still.**

If the user isn't sure whether a slide should move, recommend one thing with a reason and wait. "Nothing" is a good recommendation.

## Rules

- **What belongs together appears together.** One click is one thought, not one object. Don't make the parts of a single picture drip in.
- **Never open on an empty slide.** The first point is there with the line. Clicks bring the second and the third.
- **Hold the punchline.** If the user needs a sentence before the result, the start state waits for the click.
- **A click always leads on.** Anything that plays once has ended by the time the user is done talking. Only a stream that never ends in real life may loop.
- **Things grow from where they belong.** A star opens from its center, a module rises out of its cabinet, a line draws in the direction it runs. Nothing flies in from the side.
- **Show both halves.** If a link breaks, the next click heals it and what was waiting flows on.
- **The new thing looks like it was always there.** Same style, light, and color as the rest of the slide.
- **Fast enough to miss, slow enough to follow.** Fades take 0.3 to 0.5 s, a line 0.6 to 1.6 s. When something is called slow, change it by a little.
- **It works as a PDF.** With everything visible at once, nothing covers anything else.

## Mark the shapes

While you build the deck, put a mark at the end of a shape's name. `animate.ps1` turns the marks into real PowerPoint animations and cleans the names.

`Name@<movement><seconds><start><delay>#<order>`, for example `Path@l1.2w0.1` or `Second stop@f0.4c0#2`

| Movement | | Start | |
|---|---|---|---|
| `f` | fade in | `c` | on click |
| `l` `r` `u` `d` | wipe, starting at the left, right, bottom, top | `w` | with the previous one |
| `z` | grow from the center | `a` | after the previous one |
| `h` | clockwise, like a hand | | |
| `x` | appear at once | | |
| `o` | fade out | | |

- The order is optional. Without a number, shapes come after the numbered ones, from back to front.
- To bring in several things on one click, give the first one `c` and the rest `w`.
- A shape that comes and goes gets two marks: `Break@f0.3w0@o0.3c0#2`.
- Shapes named `Car|body`, `Car|wheel` become one group called "Car". One mark on any part moves the whole group.

Movement along a path and slide transitions go into a plan file:

```json
{
  "transitions": { "all": "push", "5": "morph" },
  "paths": [
    { "slide": 6, "shape": "Packet 1", "points": [[0, 4.2], [6, 4.2], [13.6, 3.1]], "seconds": 4, "delay": 0.8, "loop": true }
  ]
}
```

- Transitions are `push`, `fade`, `morph`, or `none`. Use `push` for a line that runs on into the next slide. `morph` moves shapes that have the same name on both slides, best with `!!` in front of the name.
- Points are inches. The shape stands at the first one. To let it stand somewhere else, name the point: `"stands": 1` with `[[-2, 4.2], [5, 4.2], [14, 4.2]]` puts it in the middle of the slide, where the PDF shows it, while a loop still runs from outside to outside. Its first run starts from where it stands.
- A path starts together with the slide. For another moment, set `"start": "c"` or `"w"` and an `"order"`.
- Several packets, each a few seconds behind the one before, make a stream. The ones that wait for their turn stand outside the slide. `loop` runs until the slide changes.

```
powershell -NoProfile -ExecutionPolicy Bypass -File <this skill>/scripts/animate.ps1 -Deck deck.pptx -Plan motion.json
```

Run it once on a fresh build. A second run would add everything again.

## When it stutters

Native shapes run smoothly. Films stop for a moment at every slide change, because PowerPoint loads the next one only then. Put the next film on the same slide under the running one, start it on the click, and fade the old one out over 0.2 s. If a film ends in a loop, render both as one film.

## Look at it

Still images don't show motion. Film every slide you animated with the [check](../check/SKILL.md) skill and look at the frames.

**Reply:** what happens on each slide and the number of clicks, as a table:

| Slide | What happens | Clicks |
|---|---|---|
