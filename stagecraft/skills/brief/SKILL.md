---
name: brief
description: "Turn a finished script or outline into one file a separate chat can build the slides from. Use for \"write a guideline for the PowerPoint\", \"write me a prompt for the design chat\", \"hand this over to the slides\", \"schreib eine Vorgabe für die Folien\", \"mach einen Prompt für die Design-Session\". Plans the slides in text; use build to make them."
---

# Brief

**One file that a fresh chat can build the deck from. It hasn't read a word of this conversation.**

Keeping text and design in separate chats works well, but only what is in the file crosses over.

1. Read the script and the material. If they contradict each other, ask now, because the design chat can't settle it. If nobody answers, take the more careful version and mark it in the brief.
2. Cut the talk into slides. One message each, and the title says the message: "When the network drops, the buffer waits", not "Buffer". Merge slides that prove the same thing.
3. For each slide, name the picture before the text. If you can't think of one, the slide is probably something to say and not to show. If the picture is a photo or screenshot that doesn't exist yet, put it on the list of missing pictures and say what the slide shows until it arrives.
4. Write `deck-brief.md` next to the script, in the format below.
5. Read it back as the design chat would. Every number has its source and its condition, no picture claims more than the text does, every file it mentions exists, and nothing says "as discussed".

## Format

```markdown
# Deck brief: <title>

<date> · <audience> · <length> · slides in <language>

## Read this first
**Task:** Build one new PowerPoint file with the slides below.
**Message:** <the one sentence>
**This file wins** if another file says something different.

| File | Use |
|---|---|
| <file> | <what it's for, or "old, do not use"> |

| Missing picture | Slide | Who has it | Until then |
|---|---|---|---|

Don't add facts, numbers, or quotes that aren't in here. Don't change or estimate numbers.
If something doesn't fit, cut text. Don't shrink it. If something is unclear, ask.

## Look
<What the user has chosen or named as a model: file, website, colors, fonts. Otherwise: "the fixed look of the build skill", or "camera-ride" for 3D.>
<What the look has to survive: a bright hall, a weak projector, being read as a PDF.>

## Time
| Part | Slides | Time |

## Slides

### Slide 1: <topic> (0:20)
- **Title:** <the message>
- **On the slide:** <at most about 25 words, not counting title and source>
- **Picture:** <what is seen, and what it means>
- **Movement:** <what happens and why>
- **Source:** <short source line>
- **Careful:** <what must not be claimed or shown>

**Say**
> <spoken text from the script, word for word, with [CLICK] where something appears>

## Backup slides
<Only what someone is likely to ask about. Leave this part out if there is nothing.>

## Sources

## Check before you finish
- [ ] <required sections, number of slides, anything the assignment asks for>
- [ ] Every number matches this file
- [ ] Every "Say" text is in the notes of its slide
- [ ] Makes sense as a PDF, without movement
```

Leave out every line that has nothing to say on a slide. No "Movement" line means the slide stands still.

The brief now holds the spoken text. If the user changes the script later, update the brief too, because the design chat reads only this file.

Plan movement for the few slides where the order or the flow is the message. The [motion](../motion/SKILL.md) skill has the rules.

**Reply:** a link, the number of slides, and the decisions you made for the user that they may want to change. Suggest opening a new chat in the same folder and typing `/stagecraft:build`, or `/stagecraft:camera-ride` for a deck in 3D.
