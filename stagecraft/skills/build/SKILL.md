---
name: build
description: "Build or change a PowerPoint in one fixed look: clean white, one main color with a soft second accent, few words, one huge number, and one big simple picture that stays on stage and changes from slide to slide. Use for every presentation unless the user names another style: \"make me a presentation about X\", \"build the slides from the brief\", \"change slide 6\", \"mach mir eine Präsentation\", \"bau die Folien\", \"Folie 5 anpassen\"."
---

# Build

**One look, every time. The topic brings the picture, the skill brings everything else.**

It aims for a slide you understand in three seconds: one sentence, one picture, a lot of calm around it. Don't offer other styles and don't improve on these values. They are the point of this skill: two decks on different topics look like they come from the same hand. Only the user's own words or a brand they name change something here.

If a pptx skill is there, use it for the file format and not for design.

## The look

The slide is 13.333 × 7.5 inches. Put colors and fonts into the theme, so they can be changed in one place.

| | Color | Use |
|---|---|---|
| Ground | `FFFFFF` | clean white on every slide, nothing on it but the content |
| Text | `1D1D1F` | titles and text |
| Quiet | `5F5F66`, shapes `D2D2D7` | second line, sources, whatever waits or is switched off |
| **Main color** | `0071E3` | the one thing that matters on the slide |
| Soft accent | `9CCBFA`, large areas `E8F2FD` | the second thing: water, shade, a group, small parts of the picture |

The soft accent supports and never competes. Seen from the last row, only the main color stands out. If the topic or a brand asks for another main color, take it and use a pale, calm tint next to it, never a second loud color. Red `BC1818` only shows that something broke or is missing, small and rarely.

A dark ground only if the user asks for one: ground `0B2A31`, text `F7F3EA`, quiet `9DB4B8`, main `FF6B4A`, soft `FFE9A0`.

| | Type | Size | Place (x, y, in inches) |
|---|---|---|---|
| Title | Segoe UI Semibold | 38 pt, one line | 0.9, 0.7 |
| Cover title | Segoe UI Semibold | 60 pt, two or three lines | 0.9, 1.0 |
| Second line, if one is needed | Segoe UI, quiet | 24 pt | 0.9, 1.45, or right below the cover title |
| Statement | Segoe UI Semibold | 54 pt | 0.9, 1.3 |
| Huge number | Segoe UI Semibold | 160 to 240 pt | 0.9 from the left |
| Text | Segoe UI | 24 pt, never under 18 | in line with the title or the picture |
| Source | Segoe UI, quiet | 12 pt | 0.9, 6.85 |

Everything is left-aligned at 0.9 inches. Lines in the picture are 6 pt for the main one, 3 pt for drawing, 1 pt for helpers. If a drawing grows or shrinks between slides, build it from filled shapes, because line widths don't scale along.

## The slide

- **The title says the message.** "The arm acts on its own", not "Arm control".
- **About 20 words.** The explanation belongs in the notes. If it doesn't fit, cut words, don't shrink them.
- **One picture, and it is big.** It takes about half the slide and may run out of it. Around it there is nothing.
- **Flat and simple.** Few shapes with soft curves, filled or drawn with one thick line. No gradients, shadows, frames, cards, or rows of small icons. A box is there only if it is one in real life.
- **The main color marks one thing per slide,** and it means the same through the whole deck, for example "in use" against grey for "not in use". On the cover the picture itself wears it. Next to a picture in the main color, a huge number stays dark.
- **One huge number per slide.** A comparison may have two, the lesser one in grey.
- **Numbers become things.** 340 devices are 340 dots, two thirds are two thirds of the picture. A plain chart is the second choice: native, no grid, one bar in the main color.

## The picture

Before you build, find the one picture that carries the whole deck. It comes from the topic, and it can do all of this:

1. It stands on the cover, big.
2. It changes for every message: it opens, fills, splits, moves closer, loses a part.
3. It is there on the last slide, changed by what the audience knows now.

Often it is the thing itself, such as an animal, a machine, or a bridge. Often it is one line that becomes the route, the wave, or the timeline. Small parts like dots or drops travel with it and get counted, sorted, and lit.

Write one line per slide first: message, what the picture does, what stays from the slide before. If a slide needs a new picture, look for a better one for the whole deck.

## Build it

1. Read `deck-brief.md` if there is one. Facts, numbers, and quotes come from the brief or the user. Add none. If two of them don't fit together, say so. If you have neither, ask once for audience, length, and message.
2. Build with `pptxgenjs` or whatever is there. Everything stays editable: real text, native shapes and charts. Keep the build code in the project folder, not in a temp folder.
3. Name the shapes. Whatever stays from slide to slide has the same name on both, starting with `!!`. [motion](../motion/SKILL.md) needs that.
4. Put the spoken text in the notes, with `[CLICK]` where one is due.
5. Add the movement with [motion](../motion/SKILL.md), then look at everything with [check](../check/SKILL.md).

If the story is a place, a machine, or a system one could walk through, and the user wants to impress, offer [camera-ride](../camera-ride/SKILL.md) in one sentence. It is the same look in 3D.

## Change it

- **Touch only the slides the user named.** If others have the same problem, say so and leave them alone.
- **A question is not an order.** "Would it make sense to" and "give me ideas" get an answer and no new file.
- **Never lose their version.** A new direction gets a new file, such as `_v2`. If the user edited the deck by hand, carry their edits over first.
- **The file may be open.** A `~$name.pptx` next to it means PowerPoint has it. Save under a new name and say so.

**Reply:** a link, the picture and what it does on each slide, the clicks, what the user has to settle before the talk, and that nobody has clicked through it live yet.
