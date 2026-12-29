# lslint, AI-assisted edition

`lslint` reads a Second Life LSL script without running it and lists every
mistake with its line, its column and a code, offline, in a fraction of a
second, on Windows, macOS and Linux. It is made for people and for AI coding
assistants alike: `lslcheck` gives its reports to editors, CI and assistants,
`lsltest` runs scripts and their tests outside Second Life, and a
ready-made skill teaches an assistant to write LSL that works.

This is a maintained fork of [Makopo/lslint](https://github.com/Makopo/lslint),
developed by **Wens Darkheart / Dark Creations**.

## Example

This script compiles in Second Life. It still opens its listener for
everybody who touches it, never hears the answer, and starts a timer for
nothing:

```lsl
integer gChannel = -7421;

default
{
    touch_start(integer n)
    {
        key who = llDetectedKey(0);
        if (who == llGetOwner() && llListen(gChannel, "", who, ""))
            llDialog(who, "Open the door?", ["Yes", "No"], gChannel);
        llSetTimerEvent(30.0);
    }
}
```

```
$ lslcheck door.lsl
door.lsl:8:36: warning: [E20026] State `default' calls `llListen' (directly or through a function) but has no `listen' event, and listens are released on a state change: add the event to this state.
door.lsl:8:36: warning: [E20024] Call to a builtin that acts in the right operand of `&&' always runs: LSL does not short-circuit && and ||, and the right operand is evaluated first. Use a nested if.
door.lsl:10:9: warning: [E20027] `llSetTimerEvent' is called but no state has a `timer' event, so the timer fires for nothing: add the event or remove the call.
1 file(s), 0 error(s), 3 warning(s)
```

## Install and use

No compiler needed. With [uv](https://docs.astral.sh/uv/) (or `pipx`), on every
platform:

```sh
uvx --from git+https://github.com/MrWENS69/DARK_LSL_AI_LLM lslcheck script.lsl
```

It downloads the `lslint` binary of your platform from the latest release,
verifies it and keeps it up to date. To install the commands for good:

```sh
pip install git+https://github.com/MrWENS69/DARK_LSL_AI_LLM
```

Then:

```sh
lslcheck script.lsl             # one script, or a folder: every .lsl in it
lslcheck --strict src/          # warnings fail too, for CI and assistants
lslcheck --doc llListen         # the reference of a function, offline
lsltest tests/                  # run the tests of your scripts
```

To install only the `lslint` binary: `brew install MrWENS69/tap/lslint-llm`
(macOS, Linux), or Scoop on Windows, see
[Installation](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Installation).

With an AI assistant, give it the skill: copy `skills/lsl-dev/` into
`.claude/skills/` for Claude Code, or see
[The skill for assistants](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/The-skill-for-assistants).

## Documentation

Everything else is in the **[wiki](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki)**:
[options and checks](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Using-lslcheck),
[error codes](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Error-codes),
[writing tests](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Using-lsltest),
[building from source](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Installation),
[automatic updates](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Builtins-and-automatic-updates),
[contributing](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki/Contributing).

## Credits

`lslint` exists thanks to the people below. This fork only builds on their work.

**The people who wrote it**

- **masa**, **Doran Zemlja / Adam Wozniak** ([awozniak](https://github.com/awozniak))
  and the **W-Hat crew**: the original `lslint`, published in
  [pclewis/lslint](https://github.com/pclewis/lslint).
- **[Makopoppo](https://github.com/Makopo)**: nmake support, `-p`, and
  [Makopo/lslint](https://github.com/Makopo/lslint), the upstream this fork
  tracks. Fixes that make sense for everybody are offered back there.
- **[Sei-Lisa](https://github.com/Sei-Lisa)**: Mono mode, switch and lazy
  lists, god mode, many fixes ([Sei-Lisa/lslint](https://github.com/Sei-Lisa/lslint)),
  and two more tools of the LSL world:
  [kwdb](https://github.com/Sei-Lisa/kwdb), the keyword database that fed
  `builtins.txt` for years, retired in September 2026 in favour of
  lsl-definitions, and
  [LSL-PyOptimizer](https://github.com/Sei-Lisa/LSL-PyOptimizer), an optimizer
  that goes well with this linter.
- **[Xenhat](https://github.com/XenHat)**: Visual Studio 2015 support.
- **[mikelittman](https://github.com/mikelittman/lslint)**: an active fork, the
  first to take the builtins from lsl-definitions with daily updates and to
  move the CI to GitHub Actions. Taken from it: the `fabs()` fix in the
  float-to-string conversion, the macOS CI job and the daily cadence.
- **Wens Darkheart / Dark Creations**: the AI-assisted edition, `lslcheck`,
  `lsltest` and the skill.

**The projects it relies on**

- [secondlife/lsl-definitions](https://github.com/secondlife/lsl-definitions):
  Linden Lab's official description of LSL. Everything the linter knows about
  functions, events and constants comes from there.
- [secondlife/create](https://github.com/secondlife/create): Linden Lab's
  documentation site ([create.secondlife.com](https://create.secondlife.com)),
  the source of the examples and notes of `lslcheck --doc`.
- [Second Life wiki, LSL Portal](https://wiki.secondlife.com/wiki/LSL_Portal)
  and everybody who wrote it: the source of the facts in the skill.
- [AVsitter](https://github.com/AVsitter/AVsitter): the open-source furniture
  and animation scripts the linter is tested on.

**Special thanks**: Strife Onizuka, Howie Lament, Cory Linden, Huns Valen,
Doran Zemlja / Adam Wozniak. **Shout outs**: Daniel Linden, Bakuzelas Khan,
One Song, Otacon Falcone, Shokra Patel.

## License

This repository's code is licensed under the Apache License, Version 2.0 (see
`LICENSE`); earlier upstream code from `Makopo/lslint` and `pclewis/lslint` was
originally released into the public domain. LSL scripts in `scripts/`
are from various sources and the property of their respective owners. The
scripts of `scripts/wiki_examples/` and the code in `lsltest/data/lsl_examples.json`
are content adapted from the Second Life Wiki, copyright Linden Research,
Inc., licensed under CC BY-SA 3.0 (or CC0 1.0 where their header or entry
says so); see the README of that folder. The
scripts of `scripts/avsitter/` are subject to the Mozilla Public License
2.0, copyright the AVsitter Contributors (`LICENSE` in that folder). The
`.l` and `.y` files are based on samples provided by Linden Lab. `builtins.txt`,
`lsltest/data/lsl_doc.json` and the builtins compiled into `lslint` are derived
from Linden Lab's lsl-definitions (MIT license). `NOTICE.md` carries the
notices of this third-party material; the package and every release zip ship
it, together with `LICENSE`.
