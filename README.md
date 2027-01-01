# plugins

my claude code plugins. each one is its own folder at the root of this repo, with its own `.claude-plugin/plugin.json`, readme, and skills.

## plugins

| plugin | what it does |
|---|---|
| [sidequest](./sidequest/) | understand the code your agent writes. hand-write one small piece of a feature, get changes explained step by step, or practice them in small challenges. notes and a quiz help you remember. |
| [stagecraft](./stagecraft/) | make a talk in two halves: get the content right first, then build clean slides that move only where it helps the story. |

## install

in claude code, add this repo once:

```
/plugin marketplace add quendo05/plugins
```

then install the plugins you want:

```
/plugin install sidequest@quendo-plugins
/plugin install stagecraft@quendo-plugins
```

## add a plugin

1. create the folder:

   ```
   my-plugin/
     .claude-plugin/plugin.json
     skills/my-skill/SKILL.md
     README.md
     LICENSE
   ```

2. add an entry to [`.claude-plugin/marketplace.json`](./.claude-plugin/marketplace.json) with `"source": "./my-plugin"`.
3. add a row to the table above.
4. run `claude plugin validate .` and `claude plugin validate ./my-plugin`.

## credits

the shape of this repo comes from lauren tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) and the [cursor/plugins](https://github.com/cursor/plugins) repo it lives in: one folder per plugin, and small skills that do one thing and call each other. go install pstack too.

## license

each plugin has its own license file.
