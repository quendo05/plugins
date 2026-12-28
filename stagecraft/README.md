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

| skill | use it when |
|---|---|
| [`/stagecraft:research`](./skills/research/SKILL.md) | you have a topic or a project and need the material for a talk, with proof for every claim. |
| [`/stagecraft:script`](./skills/script/SKILL.md) | you know the material and need the words, with a time plan. |
| [`/stagecraft:brief`](./skills/brief/SKILL.md) | the script stands and another chat should build the slides. |
| [`/stagecraft:looks`](./skills/looks/SKILL.md) | you don't know yet how it should look and want a few very different samples. |
| [`/stagecraft:build`](./skills/build/SKILL.md) | you want the deck built, or a slide changed. |
| [`/stagecraft:motion`](./skills/motion/SKILL.md) | something should move, or moves badly. |
| [`/stagecraft:check`](./skills/check/SKILL.md) | you want to know what the audience will really see. |

### examples

```
/stagecraft:research our repo, for a 7 minute pitch to people who don't know the project
```

## license

MIT
