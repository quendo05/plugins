# stagecraft

ask an agent for a presentation and you get twelve slides of boxes and bullet points, built before anyone decided what the talk is about.

**stagecraft splits the work in two.** first the content: what's true, what matters, what you'll say. then the slides: clean, few words, and movement only where something really moves.

## install

in claude code:

```
/plugin marketplace add quendo05/quendo-plugins
/plugin install stagecraft@quendo-plugins
```

## skills

the content:

| skill | use it when |
|---|---|
| [`/stagecraft:research`](./skills/research/SKILL.md) | you have a topic or a project and need the material for a talk, with proof for every claim. |
| [`/stagecraft:script`](./skills/script/SKILL.md) | you know the material and need the words, with a time plan. |
| [`/stagecraft:brief`](./skills/brief/SKILL.md) | the script stands and another chat should build the slides. |

the slides:

| skill | use it when |
|---|---|
| [`/stagecraft:looks`](./skills/looks/SKILL.md) | you don't know yet how it should look and want a few very different samples. |
| [`/stagecraft:build`](./skills/build/SKILL.md) | you want the deck built, or a slide changed. |
| [`/stagecraft:motion`](./skills/motion/SKILL.md) | something should move, or moves badly. |
| [`/stagecraft:check`](./skills/check/SKILL.md) | you want to know what the audience will really see. |

you don't need all of them. each one works alone and offers the next.

### examples

```
/stagecraft:research our repo, for a 7 minute pitch to people who don't know the project
```

then, in a new chat in the same folder:

```
/stagecraft:looks deck-brief.md, for a bright hall
```

## why two chats

the first chat fills up with sources and drafts, the second with coordinates and screenshots. `deck-brief.md` carries over what counts, and you can read it before anything gets built.

## principles

- **say it once.** explain a strength once, prove it once, move on.
- **no boxes.** a shape is there because it means something.
- **say how sure you are.** measured, calculated, or only planned. it stays with the number until it's on the slide.
- **your file is safe.** new directions get a new file, and only the slides you name are touched.
- **looked at, not assumed.** every slide is rendered in your own powerpoint, and every animation is filmed.

## what you need

- the content skills and still slides work anywhere claude code does. slides are built with [pptxgenjs](https://github.com/gitbrent/PptxGenJS), which needs node.
- animations, the overview image, and the film need powerpoint on windows.
- a pptx skill helps if you have one.

## license

MIT
