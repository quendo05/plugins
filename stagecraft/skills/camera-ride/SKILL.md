---
name: camera-ride
description: "Build a PowerPoint as a calm camera ride through one realistic 3D model, in the same look as build: hardly any text, soft light, one main color. Use for \"3D presentation\", \"camera ride\", \"fly through our system\", \"like a Steve Jobs keynote\", \"Kamerafahrt\", \"3D-Modell in der Präsentation\"."
---

# Camera ride

**One model holds the whole story. The camera moves, the audience understands, and the slide says three words.**

Type, sizes, places, and colors come from [build](../build/SKILL.md). What is different: the picture is a rendered model, and it can't be edited in PowerPoint. Tell the user that first.

## The model

- Everything the story needs stands in one scene at its real place. Cut things open if the inside matters.
- It looks like an architect's model: simple forms, soft edges, one matte white material on a white ground without an edge.
- The main color is only on what the slide is about.
- One big soft light. It may tell the story: day, evening, dark while something is missing.
- **Simple beats spectacular.** One thing moves at a time. No streaks, sparks, or fog that the story doesn't need.
- **The picture shows what the words say.** If the slide says "it twists", everybody in the last row sees it twist. Exaggerate the one thing that matters. When the camera stands, that thing is in the picture and nothing covers it: a stop about a gate that opens shows the open gate.

## The ride

- Four to six stops. Near for a detail, far for the connection, and at the end back until the whole model is in the picture.
- A ride takes 2 to 4 seconds, starts and brakes softly, and never turns fast. If more than one thing happens on the way, they follow each other. If that gets hurried, make it two rides.
- Up to ten words per stop, as real text over a calm part of the picture. They fade in when the camera stands.

## Render it

Describe the scene in JavaScript, with three.js or a WebGL shader of your own, and render it in Edge or Chrome without a window. No 3D program is needed.

1. Render a small still of every stop first and look at it. Angle, empty corners, and room for the text are settled here.
2. Then render stills and rides at 1920 × 1080, 30 pictures per second, H.264 in MP4. Add up many passes per picture for soft edges and shadows. Render one short ride completely and look at it in PowerPoint before the rest.
   - H.264 works in blocks of 16 lines, and 1080 isn't a multiple of 16. If a colored line shows at the lower edge, encode 1088 lines and let the last 8 hang below the slide.
   - If the first picture of a film looks tinted, encode with fixed quality instead of a bitrate.
3. The first picture of a ride is the still of the stop it leaves, and the last one is the still of the stop it reaches: same camera, same light, same state. Compression changes a few pixels, but nobody may see a jump.

## Put it into PowerPoint

- A ride is a slide of its own between two stops. The film fills it, starts by itself, and the slide moves on by itself. The notes say "runs by itself, don't click". Into the ride goes a fade of 0.4 seconds, so the text leaves softly. Out of it goes a plain cut.
- A stop is a slide with the still as its picture.
- **One film per slide, and never a film that starts on a click.** PowerPoint stops for a moment whenever it changes films, and on a normal laptop everybody sees it.
- Keep the file under about 25 MB. A film that only loops at a stop is a few seconds long, or better, a few native dots on a path.

Film the whole deck with [check](../check/SKILL.md) and look at the moments where a ride ends.

**Reply:** the stops, what the camera shows there, the clicks, the file size, and that it has to be tried once on the laptop that will be used.
