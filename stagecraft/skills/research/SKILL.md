---
name: research
description: "Collect and check the material for a talk, pitch, or presentation before any slide exists. Use for \"research this topic for my talk\", \"go through the repo and collect what we can say in the pitch\", \"what do I need to know for this presentation\", \"recherchiere das Thema für meine Präsentation\", \"sammel alles für den Pitch\". Works on a topic (papers, web) or on a project (code, docs, meeting notes). Not for a question that needs only an answer."
---

# Research

**Collect more than fits, and mark how sure each point is. Someone will say these sentences on a stage.**

Write in the language of the talk. Write one file and no slides.

## 1. Before you start

You need the audience, the length, and the rules: an assignment sheet, grading criteria, or what the customer asked for. Take what the chat and the folder already say, and ask once for the rest. A handout that turns up later means doing the research twice.

If the user wants to learn the topic too, first post three to five good videos or introductions. They can watch while you work.

## 2. Collect

**A topic.** Go to the primary source. Read the paper, not a summary of it, and note the year and the link.

**A project.** Send one agent per area, in parallel: each part of the system, the customer's side, tests and results, what was tried and dropped, slides and posters that already exist. Point them at unmerged branches and meeting notes too, since the newest results often sit there. Ask each one to say for every claim whether it is built, tested, or only planned.

An agent's report is a lead, not a source. Open the source yourself for every number, every quote, and every claim the talk would fall apart without.

## 3. Write it down

Write `material.md` in the project folder, or under the name the project already uses. If there is an older version, leave it alone, write a new file next to it, and start that one with what stays, what gets shorter, and what goes.

```markdown
# <Topic>: material

<date> · for <audience>, <length>
Sources read: <...> · Not seen: <...>

## In short
<The story in five sentences at most.>

## Ways to open
| No. | Opening | Why it works | Careful |

## A: <Area>
- **A1 <The one sentence to remember>.** <The evidence or example.> <Source with link or file.> (measured)

## Numbers at a glance
| Number | What it means | How sure | Source |

## Don't say
- "<Tempting sentence>": <why it's wrong or can be attacked, and what to say instead>

## Likely questions
- **<Question>** <Short answer.>

## Clear up before the talk
- <Permission, open contradiction, or missing fact, and who can settle it>
```

Number every point, so the user can say "A1, C3, D2 in, the rest out".

End every point with how sure it is:

| Mark | Meaning |
|---|---|
| measured | stands in a test report or in our own results |
| published | stands in the cited source, and you read it there |
| stated by <who> | someone said it, nobody checked it |
| calculated | derived, never tested |
| planned | an idea or a prototype, not built |
| assumed | plausible, no evidence |

Keep the condition next to the number: "no errors in 50 runs, on a simulated machine". Without it, the number turns into a false claim on the slide.

"Clear up" is also the place for names, logos, photos, and customer data that need permission before strangers see them.

**Reply:** a link to the file, the thread you would follow in five sentences at most, and what the user has to clear up first. Then offer the script skill for the spoken text.
