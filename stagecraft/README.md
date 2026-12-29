# stagecraft

ask an agent for a presentation and you get twelve slides of boxes and bullet points, built before anyone decided what the talk is about.

**stagecraft splits the work in two.** first the content: what's true, what matters, what you'll say. then the slides, always in the same look, so you don't have to explain your style every time.

## the look

clean white. one main color, one soft second accent. few words, one huge number. one big simple picture that comes from your topic, stays on stage, and changes from slide to slide. exact values are in [`build`](./skills/build/SKILL.md). no setup: name a topic and it comes out like this. if you or your brand need other colors, say so.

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
| [`/stagecraft:build`](./skills/build/SKILL.md) | you want the deck built in this look, or a slide changed. |
| [`/stagecraft:camera-ride`](./skills/camera-ride/SKILL.md) | your story is a place or a machine, and you want a calm ride through a 3d model of it. |
| [`/stagecraft:motion`](./skills/motion/SKILL.md) | something should move, or moves badly. |
| [`/stagecraft:check`](./skills/check/SKILL.md) | you want to know what the audience will really see. |

you don't need all of them. each one works alone and offers the next.

### examples

```
/stagecraft:research our repo, for a 7 minute pitch to people who don't know the project
```

then, in a new chat in the same folder:

```
/stagecraft:build deck-brief.md
```

## why two chats

the first chat fills up with sources and drafts, the second with coordinates and screenshots. `deck-brief.md` carries over what counts, and you can read it before anything gets built.

## principles

- **say it once.** explain a strength once, prove it once, move on.
- **no boxes.** a shape is there because it means something.
- **things stay and change.** nothing vanishes just to be drawn again on the next slide.
- **say how sure you are.** measured, calculated, or only planned. it stays with the number until it's on the slide.
- **your file is safe.** new directions get a new file, and only the slides you name are touched.
- **looked at, not assumed.** every slide is rendered in your own powerpoint, and every animation is filmed.

## what you need

- nothing to trust blindly: the skills are plain text, without scripts. claude writes the code for your deck in your own project, where you can read it.
- claude usually builds slides with [pptxgenjs](https://github.com/gitbrent/PptxGenJS), which needs node.
- to look at the slides and film the animations the way your audience will see them, it needs powerpoint on windows. smooth transitions between slides need powerpoint 2019 or 365. older versions show a fade.
- a pptx skill helps if you have one.

## license

MIT
