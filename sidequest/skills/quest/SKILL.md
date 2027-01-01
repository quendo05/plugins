---
name: quest
description: "Build a feature in the background while the user hand-writes one small, easy piece of it, then review their code and leave notes. Use when the user wants to learn or code something themselves while the agent works: \"give me something to code while you work\", \"I want to learn while you build this\", \"was kann ich solange machen\", \"ich will dabei was lernen\". Not for feature requests without a wish to learn."
---

# Quest

**The agent builds the feature. The user writes one small piece of it by hand, at the same time.**

Write to the user in their language, headings included. Explain a technical term in half a sentence the first time you use it.

If the user names no feature, ask which one. If an agent is already building it, don't start a second one, and pick a quest that touches none of its files. If the change is only a few lines, say so, make it, and offer the [notes](../notes/SKILL.md) skill instead.

## 1. Split the work

Read only enough code to settle the split. The user is waiting.

Pick a piece where all of these hold:

- It lives in its own new file. Two writers in one folder are only safe on separate files.
- It takes 5 to 20 lines and 10 to 20 minutes, and teaches one concept.
- Input and output are clear. A pure helper that formats, validates, filters, or converts is ideal.
- The feature really uses it.
- It is not auth, payments, or deleting data.
- The agent needs only its name, parameters, and return value to keep going.

If nothing fits, ask for two or three tests of an existing function. If that doesn't fit either, say so, start the agent, and offer [dojo](../dojo/SKILL.md) on the feature's main concept.

If `docs/learning/` has notes, read their "Your quest" sections. Pick a new concept and set the difficulty by the last rating.

## 2. Start both

Get the quest in front of the user fast. A small feature takes the agent only a few minutes. Send steps 1 to 3 as tool calls in one message, in this order.

1. Write the user's file: the final signature, a comment that says what the function must do, `TODO(you)`, and a body that throws "not implemented yet". Don't hint at how to solve it.
2. Write the check. Use a few tests in the project's own style, or a small script if the project has no tests. Install nothing.
3. Spawn the agent with the brief below. Set `run_in_background: true` if the tool has that option.
4. Solve the quest yourself in a temp folder outside the project and run the check against your solution. A learner who hits a wrong test blames their own code.
5. Post the quest and end your turn.

If agents can't run in the background here, post the quest first and then build the feature yourself.

### Agent brief

The agent hasn't seen this chat. Give it:

- The feature, the files involved, and how to tell it's done.
- The user's file, its signature, and its behavior, with this note:

  > A person is writing this file and its test right now. Call the function, but don't edit either file and don't reimplement it anywhere. Failures that come only from it are expected. List them in your report.

- Don't commit.
- What to report: files changed, decisions and the reason for each, alternatives rejected, edge cases, and test output. The notes are written from this.

### Quest format

```
## Your quest: <title>
Easy, about <n> minutes. Meanwhile the agent builds <the rest>.

**What it's for:** <one or two sentences on where the feature uses it>
**File:** <link>, function `<name>`
**Do this:** <what it must do>

| Input | Result |
|---|---|
| … | … |

**Check it:** `<command>`
**You practice:** <the one concept>

Say "hint" if you're stuck, "done" when I should look, or "skip".
```

## 3. While both work

- **"hint".** Give one level per ask. First a direction to think in, then the language feature that helps, then the steps in words. Show the solution only when the user asks for it outright.
- **The agent finishes first.** Read its diff and run the tests. Run the [notes](../notes/SKILL.md) skill without giving away the quest. If they're in dojo, write the notes after the last challenge. Then say in a few lines what works now, what waits on the user's piece, and that there's no rush.
- **The user finishes first.** Go to step 4 now.
- **"skip".** Write the piece yourself and move on. Don't comment on it.

## 4. Look at their code

Read the file and run the check before you say anything about it.

- **It works.** Name what they solved well, concretely. Offer at most one improvement and say why it's worth it.
- **It doesn't.** Give the input that fails, what comes out, and what should. Let them find the cause. Offer a hint.

Don't edit their code unless they ask, even where you'd write it differently.

## 5. Wrap up

Once the quest passes and the agent is done, run all the tests. Add "Your quest" to the notes. Ask whether it was too easy, about right, or too hard, and record the answer there.

**Reply:** what the feature does now, the test result, a link to the notes, and the difficulty question. Nothing is committed unless the user asks.
