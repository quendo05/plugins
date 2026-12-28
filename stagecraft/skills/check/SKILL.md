---
name: check
description: "Look at a finished deck the way the audience will: render every slide, film the animations, and compare it with the brief. Use for \"check the presentation\", \"does anything overlap\", \"is it ready for tomorrow\", \"schau nochmal über die Folien\", \"passt alles auf den Folien\". Runs on Windows with PowerPoint; elsewhere it checks still images only."
---

# Check

**The code says what you meant. The picture says what the audience gets.**

## 1. Render every slide

```
powershell -NoProfile -ExecutionPolicy Bypass -File <this skill>/scripts/render.ps1 -Deck deck.pptx -Out <temp folder>
```

This uses the user's own PowerPoint, so fonts and line breaks are the real ones. It works on a copy, and the deck may stay open. It prints text that overflows, wraps, or is under 18 pt, shapes outside the slide, and lines that don't meet between two slides. Each of these is a lead. A source line at 12 pt or a dot waiting outside the slide is fine.

Without PowerPoint, render through the pptx skill and say that motion wasn't checked.

Look at `overview.png` first for rhythm: do titles sit in the same place, does one slide look like it comes from another deck? Then open every slide at full size:

- text on lines, text on text, things nearly touching
- a word or a number split over two lines
- a line, an arrow, or a label that points at nothing
- a slide that needs an explanation to make sense of the picture
- a slide you could leave out

## 2. Film what moves

```
powershell -NoProfile -ExecutionPolicy Bypass -File <this skill>/scripts/film.ps1 -Deck deck.pptx -Slides 4,5 -Out <temp folder>
```

Look at `frames.png`. Is the start state right, does the order match the notes, does anything cover something while it moves, does the loop run on without a jump? For something fast, film one slide with `-Every 0.1`.

Film a few slides at a time. Filming takes about as long as the slides play.

## 3. Compare with the brief

- Every number, name, and quote matches `deck-brief.md` or the script, with its condition.
- Every slide has its notes, and `[CLICK]` stands where a click is.
- Required sections are there, and the order is right.
- Sources and photo credits are there. Nothing on the slides is private.

## 4. Fix and look again

Fix what is wrong in the generator, build again, and render the slides that changed. If you only came to check, list the problems and change nothing.

**Reply:** what you found and fixed, what you looked at as an image and what as film, and what nobody has tested: a live run-through on the laptop that will be used, with a timer. Never say "tested" for something you only rendered.
