---
name: notes
description: "Write a file of questions and answers about a feature, commit, or file, so the user still understands it months later. Use for \"write questions about this\", \"I want to look this up later\", \"learning notes\", \"erstell Fragen dazu\", \"ich will das später nachschlagen können\". Use quiz to be asked the questions."
---

# Notes

**Write for the user in three months. They remember that the feature exists and nothing else.**

Write in the user's language, headings included. If the scope is unclear, take the last change and say so.

1. Read the change and the code around it. An agent's report is a lead, not a source.
2. Write `docs/learning/<YYYY-MM-DD>-<feature>.md` in the format below, unless the user or the project names another place. If the feature already has a file, extend it.
3. Check every answer against the code. Point at the file and function, not the line number, since lines move.
4. Add one line to `docs/learning/README.md`: date, link, one sentence.

## Questions

Write five to eight. Ask what someone asks when they come back:

- Why this way and not another? "Why is the date stored as text?"
- What happens if? "What happens with an invalid date?"
- Where do I change? "Where do I set when a task counts as overdue?"
- What path does it take? "What happens between the click and the database?"

Drop any question the diff answers at a glance, such as "Which files changed?".

If nobody wrote a reason down, say "probably" in the answer. A wrong note is worse than none, because nobody questions it later.

## Format

```markdown
# <Feature>

<date> · State: <short commit hash, or "not committed yet">

## In short
<Two or three sentences: what it does and which problem it solves.>

## How it fits together
<The main path, walked through with one concrete example, step by step, with file and function names.>

## Questions
Think first, then open the answer.

### 1. <Question>
<details><summary>Answer</summary>

<Two to five sentences.> See `<file>`, `<function>`.

</details>

## Terms
- **<Term>.** <One sentence, tied to this code.>

## Your quest
<What the user wrote, the concept they practiced, and what they noticed.>
Difficulty: <too easy, about right, or too hard>
```

"Your quest" comes from the [quest](../quest/SKILL.md) skill once the user's piece passes. Leave it out until then, and say nothing in the file that gives the quest away.

**Reply:** a link to the file and the one question most worth thinking about. Don't commit the file unless the user asks. If others work in the repo, mention that the notes sit in the project folder.
