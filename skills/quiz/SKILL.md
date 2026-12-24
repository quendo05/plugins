---
name: quiz
description: "Quiz the user from their learning notes, one question at a time. Use for \"quiz me\", \"test me on this\", \"what do I still remember\", \"frag mich ab\". Use notes to write the questions."
---

# Quiz

**The user answers from memory. You ask, wait, and fill the gaps.**

Ask in the user's language. Take questions from `docs/learning/`: the topic the user names, otherwise the newest file. If there are no notes, offer to run the [notes](../notes/SKILL.md) skill.

1. Compare the notes with the current code. If an answer no longer holds, say so and fix the note before you ask.
2. Ask one question and end your turn. Don't show the answer or offer choices.
3. Say what was right, then what was missing, and point at the place in the code.
4. Stop after three to five questions, or when the user has had enough.

**Reply at the end:** what they know well and which one or two questions to come back to.
