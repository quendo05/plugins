---
name: motion
description: "Animate slides so that things stay on stage and change, instead of vanishing and coming back. Aims for one smooth flow from the first slide to the last. Use for \"animate slide 4\", \"show this on click\", \"make it smoother\", \"let it flow into the next slide\", \"animier die Folie\", \"lass das nacheinander erscheinen\", \"das wirkt nicht smooth\"."
---

# Motion

**Things stay and change. The audience never sees the same picture being drawn a second time.**

A dot that floats on the cover is a nerve cell on slide 2 and fills the arm on slide 3. That is what makes a deck feel like one piece.

## Between slides: Morph

- Whatever is on both slides moves, grows, or changes color from one to the other. Use the Morph transition, 0.9 to 1.2 seconds.
- Give the shape the same name on both slides, starting with `!!`, such as `!!dot 012`. It has to be the same kind of shape. A drawn form needs the same number of points on both slides, or it only fades.
- Morph also pairs shapes without a name by guessing, and a phone turns into a bike. Give every shape a name that is unique in the deck, and the same one only where it is the same thing.
- A thick line with tight curves throws off splinters on the way. Draw it flatter or with fewer bends.
- A running loop is no problem. Morph goes on from where the shape is at that moment.
- Text doesn't travel. It fades out and in.
- Up to about 150 traveling shapes run smoothly. Beyond that, group or leave some out.
- Older versions of PowerPoint don't know Morph. Set a fade as the fallback.
- If nothing stays between two slides, use a fade of 0.5 seconds. No push, no wipe, no flying in.

## On a slide: clicks

- **The slide opens with the picture already there.** Never start empty.
- **One click is one thought.** What belongs together comes together. Three clicks are plenty.
- **Hold the punchline** if the user needs a sentence before it.
- **Things grow from where they belong.** An arrow draws in its direction, a star opens from its center, light runs along the wire.
- **Show both halves.** If something breaks, the next click heals it.
- New text fades in over 0.4 seconds, together with the thing it names.
- **Only what never stops in real life may loop,** slowly and by a little: an arm sways, water runs. One loop per slide.

Nothing moves to decorate. "Nothing" is a good answer for a slide with one number.

## How to make it

`pptxgenjs` can't animate. Add effects through PowerPoint itself (COM on Windows) or write them into the slide's XML. Things that go wrong:

- PowerPoint's own interface can only count repeats. A loop that runs until the slide ends needs `repeatCount="indefinite"` in the file.
- Animating a deck twice doubles every effect. Always start from a fresh build and write to a new file.
- Two effects on the same shape need different `grpId` values in the XML. Otherwise PowerPoint drops one without a word.
- A PDF shows every shape where it stands, before and after states together. So let nothing disappear on a click. If something has to go or turn into something else, make that a slide of its own and let Morph do it.

Then film it with [check](../check/SKILL.md). Still images don't show motion.

**Reply:** a table with slide, what stays and changes, and the clicks.
