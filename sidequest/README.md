# sidequest

agents write most of the code now. you read the diff, it looks fine, you merge it. three months later you open the file and can't say how any of it works.

**sidequest keeps you in the code.** the agent builds the feature in the background. meanwhile you write one small piece of it yourself, picked to be easy and to stay out of the agent's way. when you're both done, you get feedback on your code and a page of notes you can come back to.

already have a change you don't understand, or an agent in the middle of one? `lore` explains it step by step, and `dojo` turns it into small challenges you can try yourself.

it won't make you faster. on a small feature the agent finishes long before you do. that's fine, your piece waits for you.

## install

in claude code:

```
/plugin marketplace add quendo05/plugins
/plugin install sidequest@quendo-plugins
```

## get started

open a project and ask for a feature you want to understand:

```
/sidequest:quest add due dates to my task cli. i'm still pretty new to javascript
```

you get a quest with a file, a few examples, and a command that checks your work. open the file and start typing. then say:

- `hint` when you're stuck. hints come one step at a time, and you only see the solution if you ask for it.
- `done` when claude should look at your code.
- `skip` when you're not in the mood. claude writes the piece and carries on.

## skills

| skill | use it when |
|---|---|
| [`/sidequest:quest`](./skills/quest/SKILL.md) | you want to build something and write part of it yourself. |
| [`/sidequest:lore`](./skills/lore/SKILL.md) | an agent changed something, or is still changing it, and you want it explained step by step. |
| [`/sidequest:dojo`](./skills/dojo/SKILL.md) | you want to try the idea behind a change yourself, in small challenges away from the project. |
| [`/sidequest:notes`](./skills/notes/SKILL.md) | a feature, commit, or file already exists and you want questions and answers to look up later. |
| [`/sidequest:quiz`](./skills/quiz/SKILL.md) | you want to find out what you still remember. asks one question at a time. |

`quest` runs `notes` for you at the end.

### examples

```
/sidequest:notes the last commit. i want to understand the undo logic later
```

```
/sidequest:quiz due dates
```

is an agent busy with something big? open a second session in the same project and use lore or dojo there. neither one edits the project.

```
/sidequest:lore what is the agent changing right now?
```

```
/sidequest:dojo give me a challenge on the retry logic
```

you can also just say it. "give me something to code while you work" starts a quest.

## what the notes look like

notes land in `docs/learning/`, one file per feature. each one has a short summary, one example walked through the code, and five to eight questions with folded answers, so you can think before you look.

they ask what you'll wonder when you come back: why it's done this way, what happens when the input is wrong, where to change something. they don't ask which files changed. git knows that.

nothing is committed unless you ask.

## principles

- **your quest is real.** the feature calls the function you wrote. practice without a feature belongs in dojo.
- **separate files.** you and the agent never write to the same file, so you can both work at once.
- **your code stays yours.** claude tells you which input fails and leaves the fix to you.
- **check the check.** claude solves your quest or challenge once in a temp folder before you see it, so a failing test means your code and not a broken test.
- **a wrong note is worse than none.** answers are checked against the code, and a guess is marked as one.

## make it yours

each skill is one short markdown file. want harder quests, notes in another folder, or no difficulty question? fork it and change the line.

## license

MIT
