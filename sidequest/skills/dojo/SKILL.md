---
name: dojo
description: "Give the user small coding challenges on what an agent or project changed, in a throwaway folder, and guide them through. Works on finished changes and while an agent is still building. Use for \"let me try that myself\", \"give me a challenge on this\", \"ich will das selbst mal coden\". Use quest to write a real piece of the feature, lore for an explanation without coding."
---

# Dojo

**The user rebuilds the core idea of a change in small steps, away from the project.**

Write in the user's language. Never edit the project: an agent may be working in it.

1. Find the change: what the user names, otherwise uncommitted work here or in another worktree (`git worktree list`), otherwise the last commit. If the work is unfinished, say so.
2. Pick the one idea the change depends on most. Say in two sentences what it is and where the project uses it.
3. Create `sidequest/<project>/<idea>/` in the folder that contains the project, outside any git repo. Copy in only the code the challenge needs, and shorten it where you can. The agent's later edits can't break a copy. Leave out secrets and real data.
4. Plan two or three challenges of 5 to 15 lines, each building on the last. Each needs a file with a `TODO(you)` and a check that runs with one command. Install nothing.
5. Solve them in a separate temp folder and run the checks before you show anything.
6. Put only the first challenge and its check in the folder. Post the file, what it must do, two examples, and the command. End your turn.

Give hints and feedback as [quest](../quest/SKILL.md) does in steps 3 and 4. When a challenge passes, create the next one from the user's own code and post it.

**Reply at the end:** show the project's real code next to theirs, and name one difference worth understanding. Say where the folder is and that it can be deleted.
