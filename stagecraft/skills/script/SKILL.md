---
name: script
description: "Write or rework the spoken text of a talk, pitch, or presentation, with a time plan. Use for \"write a script for the 7 minute pitch\", \"outline my 15 minute talk\", \"this sounds odd, rephrase it\", \"schreib mir den Sprechtext\", \"bau ein Skript für die Abschlusspräsentation\". Needs material; use research first if there is none. Makes no slides."
---

# Script

**Write what the user will say out loud, to one audience. If it sounds odd when spoken, it's wrong.**

Write in the language of the talk. Take claims, numbers, and names only from the material. General knowledge is fine for explaining a term. If there is no material and the topic needs it, run the [research](../research/SKILL.md) skill first. If there are only rough notes, sort out first what was measured, calculated, planned, or just said, and write down what doesn't add up.

## 1. Settle the frame

- **Who listens?** Strangers need to be picked up where they are. People who worked on the project need no introduction, no basics, and no advertising: start with the result. Two audiences mean two scripts.
- **How long?** Count about 120 spoken words a minute, so 7 minutes hold about 850 words. Add about 4 seconds for every click or pause, and plan to use no more than nine tenths of the slot.
- **What stays?** Write one sentence the audience should still know tomorrow. Every part has to help it.
- **What is required?** If an assignment names sections, use those names and that split of time.

## 2. Find the thread

Go from something everyone can picture, to the problem, to what was done about it, to the proof, to what it makes possible. Open with a question or a thing, not with an agenda.

**Say each thing once.** Explain a strength once and prove it once. When three parts in a row end on the same point, merge them, even if it's the point the user is proudest of. Coming back to the opening at the end is fine, that closes the circle.

If the talk will be followed by a discussion, end on the questions you want to talk about.

## 3. Write it

- Short sentences, the way the user talks. One thought each.
- Keep the technical terms and explain each one in half a sentence the first time. Don't swap them for cute pictures: "outbox" for "buffer" sounds like a children's book and leaves the expert guessing.
- Carry the marks from the material into the sentence. Say "with a simulated machine", "calculated", "we would", when that is the truth.
- Take credit precisely. "Extended" is not "built".
- Leave out names of people outside the team, customer data, and anything else nobody has cleared for this audience.

Write to `script.md`, or to the name the project already uses:

```markdown
# Script: <title> (<length>)

**Audience:** <who>
**Message:** <the one sentence>

| No. | Part | Length | Ends at |

---

## 1. <Part> (0:00)

> **Show:** <the one picture for this part>

<Spoken text, one sentence per line.>

[CLICK] <Spoken text once the next thing has appeared.>

**Optional:** <lines to drop when time is short>
**Keep correct:** <the fact that must survive rewording>
```

One sentence per line and one block per part, so the user can cut or move a piece without breaking the rest. End the file with two short lists: which parts to cut first if the talk runs long, and what to settle before the talk.

## 4. Check it

Count the words and compare with the time. Read it once as someone from the audience: is there a term nobody explained, or a sentence nobody would say?

**Reply:** a link, the thread in a few lines, the estimated length, and what the user has to settle first. Ask them to read it out loud once with a timer, because your time is only an estimate. Then offer the [brief](../brief/SKILL.md) skill to hand it over to the slides.
