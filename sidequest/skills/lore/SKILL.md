---
name: lore
description: "Explain what an agent or project changed, one step at a time, so the user really understands it. Works on finished changes and while an agent is still building. Use for \"what changed here\", \"explain this change\", \"what is the agent doing\", \"was wurde hier geändert\", \"erklär mir das\". Use dojo to try it in code, notes to save it for later."
---

# Lore

**The user understands the change well enough to explain it to someone else.**

Write in the user's language. Change no files: an agent may be working in the project.

1. Find the change: what the user names, otherwise uncommitted work, otherwise the last commit. Check `git worktree list` too. If the work is unfinished, say what is still open.
2. Read the change and the code around it. Look for the reason in commits, comments, and docs. If nobody wrote it down, say "probably".
3. Answer in two or three sentences: what is different now, and which problem that solves. Then name the one example you'll follow, such as "a link that fails twice", and end your turn.
4. Follow that example through the code, one step per message. Say what happens, show the few lines that do it, and say why they're there. Explain a technical term the first time you use it. End your turn after each step.

Let the user steer. "next" goes on, a question comes first, and "deeper" stays on the same step. Leave out what they already know. Draw a small diagram when three or more parts talk to each other. Don't quiz them.

**Reply at the end:** the change in one sentence, and one idea from it worth trying in [dojo](../dojo/SKILL.md). Offer [notes](../notes/SKILL.md) if they want to keep the explanation.
