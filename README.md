# lslint, AI-assisted edition

One project, three names: the repository is `DARK_LSL_AI_LLM`, the checker it
builds is `lslint`, and the command most people will type is `lslcheck`.

`lslint` is a *linter* for Second Life LSL scripts (Linden Scripting
Language): it reads a script without running it and lists every mistake with
its line, column and a code. It runs offline, in a fraction of a second, on
Windows, macOS and Linux.

This repository is a maintained fork of [Makopo/lslint](https://github.com/Makopo/lslint)
(itself a fork of pclewis/lslint). It stays compatible with upstream and adds
what is needed to make `lslint` the reference checker for **AI coding
assistants** and for the people, beginners or experts, who build Second Life
content with them.

LLM-oriented development by **Wens Darkheart / Dark Creations**. Licensed under
the Apache License 2.0 (earlier upstream code is public domain), see the License
section.

## Why this fork

LSL looks like C or JavaScript, and that is exactly the problem. An AI
assistant trained mostly on mainstream languages will write `if (x != 0 && f(x))`
and expect `f()` to be skipped, use a ternary, build an array, or rely on a
short-circuit guard against a division by zero. All of this compiles nowhere,
or worse, compiles and misbehaves in-world. A beginner cannot tell the
difference and will spend hours on it.

The idea is simple:

- **The linter says what is wrong**, exactly, with a code and a position, in a
  format a program can read.
- **The docs say why**, in a form an assistant can load into its context:
  verified facts about the language and the simulator limits, not folklore.
- **The skill says how to work**: write, lint, fix, repeat, and only then hand
  the script to the human.

A novice who opens an AI assistant and says "make my door open when a group
member touches it" should get a script that compiles and behaves the first
time. An experienced scripter gets the same tool in CI, with a JSON report and
exit codes. Both get builtins that match the live grid.

## Words used here

- **Diagnostic**: one error or warning. An **error** (`E1xxxx`) means the
  script will not compile in Second Life. A **warning** (`E2xxxx`) means it
  compiles but very likely does not do what you meant. Codes are printed with
  `-#`, which `lslcheck` always passes.
- **Builtins**: the functions, events and constants Second Life provides
  (`llSay`, `touch_start`, `TRUE`). They live in `builtins.txt`.
- **Mono / LSO**: the current and the legacy script engines of Second Life.
  Mono gives a script 64 KiB, LSO 16 KiB. `-m` (default) checks Mono rules,
  `-m-` LSO rules.
- **Skill**: a ready-made instruction set for an AI assistant (Claude Code
  reads `skills/*/SKILL.md`; any assistant can read it as a checklist).
- **In-world**: inside Second Life, on the live servers (the "grid").

## What this fork adds

- **Current builtins.** `builtins.txt` is generated from Linden Lab's official
  [lsl-definitions](https://github.com/secondlife/lsl-definitions) repository.
  `python update_builtins.py` refreshes it, `builtins_version.txt` records the
  exact source commit. The previous source (kwdb) is retired.
- **New check `-s`** (warnings 20024 and 20025, printed `[E20024]` and
  `[E20025]`): LSL evaluates both
  operands of `&&` and `||` unconditionally, right operand first. The check
  reports an operand that acts or can fail: a call to a builtin that acts
  (`llSay`, `llListen`, `llGetNotecardLine`...), a call to one of your own
  functions that acts, writes a global, can raise a Math Error or changes
  state (directly or through the functions it calls), an assignment,
  `++`/`--`, a division or a modulo by a non-literal. Pure reads and
  computations (`llGetOwner`, `llList2*`, `llAbs`, a helper of yours that
  only reads and computes) are not reported, and neither is a forced delay alone
  (`llModPow`, `llXorBase64Strings`, `llGetParcelPrimOwners`): the script
  stalls, nothing changes. The left operand runs in C too, LSL only runs it
  second, so an effect there is reported when it acts on the world, or
  writes a variable that the right operand reads or writes (directly or
  through the functions either side calls): `i++ < n && found == FALSE` is
  fine. The second rule (warning 20025) reports a
  variable written in one function argument, list element, vector or
  rotation component and used in another, the writes made by the user
  functions it calls included: Linden Lab does not document the order those
  are evaluated in.
- **New check `-e`** (warnings 20026 and 20027): a request whose answer is
  an event the script cannot receive. A state that opens a listen or a
  repeating sensor (directly or through a function) must have the `listen`,
  `sensor` or `no_sensor` event itself, since a state change releases them;
  a timer, a one-shot sensor, a URL or a target outlives a state change, so
  one state with the event is enough. Left out on purpose: `llHTTPRequest`
  and the dataserver requests (their events reach the other scripts of the
  prim too), `llRequestPermissions` (a script may poll `llGetPermissions`)
  and `llTakeControls` (taken to keep running in no-script areas). On the
  real corpus it finds a listen and a timer the wiki examples never handle,
  and nothing on AVsitter. `lslcheck` passes `-e` by default.
- **New warning 20028, on by default**: `!x & MASK` is always 0, since `!`
  binds tighter than `&`, `|`, `==` and `!=` and `!x` is 0 or 1. Reported
  when the other operand is a constant other than 0 and 1 and the result is
  therefore constant (`& K` with K even, `| K`, `== K`, `!= K`); `(!x) & K`,
  with its parentheses, is left alone. The official llClearCameraParams
  example writes `if (!llGetPermissions() & PERMISSION_CONTROL_CAMERA)`, a
  test that never holds.
- **`lslcheck --doc NAME`**: the reference of any function, event or
  constant without leaving the terminal: signature, what it does, each
  parameter, forced delay and energy, the wiki page. Generated from Linden
  Lab's `lsl_definitions.yaml` by `update_builtins.py` into
  `lsltest/data/lsl_doc.json`, so it is as current as the builtins. A prefix
  lists the signatures of the matching names, case-insensitive, sixty at
  most (`lslcheck --doc CHANGED_`); `--json` gives the entries as data. Put
  `--doc` last: every argument after it is a name. `--examples` adds the
  official examples of the Second Life wiki for the name (738 code blocks on
  386 function pages, complete scripts and fragments, each complete script
  with what lslint says about it), and `--notes` the introduction, caveats
  and notes of its official page (410 pages), where the traps are. Both come
  from `lsltest/data/lsl_examples.json`, which `import_examples.py` writes
  with the corpus; the card says what the page offers.
- **Three bug fixes** in the analyzer: an uninitialized switch-depth counter
  made error 10033 (break outside switch) appear or vanish depending on the
  environment, a dangling symbol pointer in `-F` mode produced random "Not all
  code paths return a value" errors at line 1, and `isprint()` was called
  with parser token codes (undefined behaviour). On Windows, aborts and
  assertions now go to stderr instead of a modal dialog.
- **`lslcheck`**, a front end for automation (CI, editors) and assistants:
  GCC-style `file:line:col: error: [E10033] message` lines, directory scan,
  `--json`, `--strict`, exit codes, `-s` on by default. Installable with `uvx`
  or `pipx`; downloads and caches the release binary for the platform when
  none is installed, after checking its SHA-256 against the release's
  `SHA256SUMS.txt`, and replaces it when a new release comes out.
- **`lsltest`**, LSL unit tests outside Second Life: a Python interpreter
  with LSL semantics (strict types, 32-bit integers, truncating division,
  both operands of `&&` / `||` evaluated right to left, single-precision
  floats, states, jumps) and a fake simulator that captures chat, dialogs,
  listens, timers, link messages, notecards, HTTP out and in, permissions
  and linkset data. `python -m lsltest tests/` runs `unittest` files written
  with `LslTestCase`; `lsltest script.lsl` does a smoke run. Every template
  of the skill ships with its tests. Standard library only, same package as
  `lslcheck`.
- **A corpus of real-world code**: `scripts/wiki_examples/` holds the 490
  complete example scripts of the Second Life wiki's LSL reference, as Linden
  Lab publishes them in [secondlife/create](https://github.com/secondlife/create)
  (create.secondlife.com), unchanged below an attribution header.
  `import_examples.py` refreshes them from a pinned commit. lslint finds no
  fault with 471 of them, in Mono and LSO with `-s -e`; the 19 others are real
  mistakes in the published code (a missing `;`, `touch_start()` without its
  parameter, an undeclared placeholder, a listen without its event...),
  recorded in `.expected` files and listed in the folder's README. `scripts/avsitter/` adds a large open-source
  product, [AVsitter](https://github.com/AVsitter/AVsitter) (38 scripts,
  about 14,000 lines, Mozilla Public License 2.0), copied byte for byte:
  no error, its warnings recorded in `.expected` files.
- **`build_win64.cmd`**: builds on Windows with the free Visual Studio Build
  Tools and winflexbison, no IDE.
- **GitHub Actions**: build and test on Linux, macOS and Windows for every
  push; daily builtins refresh that opens a pull request when Linden Lab
  changed something and closes the older ones it supersedes; a weekly
  refresh of the wiki examples and AVsitter that does the same when an
  example changed (not when only the upstream commit did), and says in the
  pull request how lslint and lsltest took the new code. A dedicated GitHub
  App opens those sync pull requests, so CI runs on them; the safe ones
  (tests green, reference rebuilt, no new or changed lslint report on the
  examples) are labelled `automerge`, and `sync-automerge.yml` approves and
  merges them once CI is green, while the others wait for a person; release
  binaries for the four platforms as soon as a release pull request (a new
  version in `lsltest/_version.py`) reaches master: the workflow tags it and
  publishes, with the ChangeLog entry as release notes (Linux and Windows at
  once, macOS as soon as GitHub's macOS runners have built it). The upstream CircleCI
  configuration is removed. A workflow publishes pages to the GitHub wiki
  on demand (`wiki.yml`).
- **Knowledge for assistants**: `skills/lsl-dev/` is a ready-to-install
  skill for Claude Code and a readable checklist for any other assistant. Its
  `references/` folder holds the verified LSL facts (`lsl-for-ai.md`), the
  patterns that survive the simulator (`patterns.md`), the testing ladder
  from linter to in-world plan (`testing.md`) and the diagnostic code table
  (`error-codes.md`). `templates/` holds complete scripts, lint-clean in CI,
  to start from. `AGENTS.md` explains the repository to an agent working on
  it.

## Quick start

No compiler needed. [uv](https://docs.astral.sh/uv/) is a Python tool runner
(one-line install on every platform, see its site); `pipx` works the same way.

```sh
uvx --from git+https://github.com/MrWENS69/DARK_LSL_AI_LLM lslcheck script.lsl
```

`lslcheck` finds `lslint` next to it, on `PATH`, or downloads the binary
published for your platform (Windows x64, Linux x64, macOS Intel and Apple
Silicon) from the latest release, verifies its SHA-256 and caches it. At
most once a day it looks for a new release and replaces the cached binary
when there is one. With `uvx`, no Visual C++ runtime, package manager, or manual setup is required
(Homebrew and Scoop are optional alternatives below).

Or install the prebuilt `lslint` binary with a package manager:

- **macOS and Linux (Homebrew)**:

```sh
brew install MrWENS69/tap/lslint-llm
```

- **Windows (Scoop)**:

```powershell
scoop bucket add mrwens69 https://github.com/MrWENS69/scoop-bucket
scoop install mrwens69/lslint-llm
```

From a clone:

```sh
lslint -m script.lsl                  # Mono rules (default), plain output
lslint -m -# -s script.lsl            # with codes and the && / || check
python lslcheck.py src/               # every .lsl under src/, GCC-style lines
python lslcheck.py --json src/ > report.json
python lslcheck.py --strict script.lsl   # warnings fail too (CI)
```

AI assistants:

1. Run `lslcheck` as above, or build `lslint` and keep it next to
   `lslcheck.py` (or set `LSLINT`).
2. Claude Code: copy `skills/lsl-dev/` into `.claude/skills/` of the project
   (or `~/.claude/skills/` for every project). Other assistants: paste
   `skills/lsl-dev/SKILL.md` and `skills/lsl-dev/references/lsl-for-ai.md`
   into the context.
3. Every script goes through `lslcheck --strict script.lsl` before it is
   shown to a human. Zero errors, every warning read.

## lslcheck reference

```
lslcheck [options] PATH...        files, or directories scanned for *.lsl
lslcheck --doc NAME...            reference of functions, events, constants (exact name or prefix)
lslcheck --doc NAME... --examples the same, with the official examples of the Second Life wiki
lslcheck --doc NAME... --notes    the same, with the introduction, caveats and notes of the official page
  --strict          warnings fail too
  --json            JSON report on stdout instead of text
  -q, --quiet       only the summary line
  --lso             LSO rules instead of Mono
  -b FILE           alternate builtins.txt
  --no-side-effects disable the -s checks (side effects in && / ||, writes across siblings)
  --no-missing-events disable the -e check (a request whose event no state can receive)
  --lslint PATH     the lslint binary (also: LSLINT environment variable)
  --no-download     never fetch the binary, nor check a cached one (also: LSLCHECK_NO_DOWNLOAD=1)
  -w -z -i -u -G -F forwarded to lslint (switch, lazy lists, ignore
                    preprocessor, unused event parameters, god mode,
                    later user function definitions replace earlier ones)
```

Exit codes: 0 clean, 1 at least one error (or a warning with `--strict`),
2 tool failure (binary missing, a path that does not exist, lslint crashed
or timed out, no `.lsl` file found). With `--doc`: 0 every name found, 1 at
least one name matched nothing, 2 `lsl_doc.json` not found.

JSON report: `{"lslint": path, "flags": [...], "files": [{"path", "errors",
"warnings", "messages": [{"level": "ERROR"|"WARN"|"INFO", "line", "col",
"end_line", "end_col", "code", "message"}]}], "failures": [{"path",
"error"}], "total": {"files", "errors", "warnings"}, "ok": bool}`. Positions
and `code` are `null` when lslint printed none. `ok` is true exactly when the
exit code is 0.

JSON of `--doc`: `{"source": "secondlife/lsl-definitions", "results":
[{"query": NAME, "matches": [ENTRY...]}]}`. An `ENTRY` is the
`lsl_doc.json` entry plus `kind` (`function`, `event` or `constant`),
`name`, `signature` and `url`. A function has `return`, `args`, `tooltip`,
`sleep` (the forced delay in seconds, 0 when none), `energy`, and when they
apply `deprecated`, `pure`, `god-mode`, `experience` (true) and
`requires-permission` (a list of `PERMISSION_*`). An event has `args` and
`tooltip`; a constant `type`, `value` (text, as in `builtins.txt`), `tooltip`
and when deprecated `use`. `args` is a list of `[name, type, tooltip]`
triples. The hyphenated keys are Linden Lab's own field names. With
`--examples`, a name that has examples also has `examples`: `{"url", "wiki",
"license", "blocks": [{"code", "complete", "script", "lslint"}]}` (`script`
and `lslint` for complete scripts only), and the report has
`examples_source`: `{"source", "commit", "copyright", "attribution"}`. With
`--notes`, a name whose page has some also has `notes`: `{"url", "wiki",
"license", "sections": [{"heading", "text"}]}`, the text being plain (links
reduced to their text, an LSL block replaced by a pointer to `--examples`).

## Building

POSIX (Linux, macOS): `flex`, `bison` and a C++ compiler, then

```sh
make DEBUG= BUILD_VERSION_NUMBER=1.5.5
sh test.sh
```

Windows: install the free
[Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/)
with the "Desktop development with C++" workload, unpack
[winflexbison](https://github.com/lexxmark/winflexbison/releases) into
`C:\flexandbison` (or set `WINFLEXBISON`), then

```bat
rem release build, lslint.exe in the repository root
build_win64.cmd 1.5.5
rem debuggable build (debug CRT, symbols)
build_win64.cmd 1.5.5 debug
```

and run the tests from Git Bash with `sh test.sh`.

## Tests

`sh test.sh` runs every script under `scripts/` (the corpus). A corpus
script declares the diagnostics it expects with markers in comments,
`$[E20024]` for instance, and `-A` fails the run on any missing or unexpected
diagnostic. Each option has its own folder (`scripts/switch/`,
`scripts/side_effects/`, ...) and its own line in `test.sh`. Third-party
scripts are kept verbatim instead: one that lslint finds fault with comes
with a `.expected` file, and `lslint -m -s -e -#` must print exactly that file.
`python -m unittest test_lslcheck test_lsltest test_update_builtins
test_import_examples` covers the Python side; `test_lsltest` also runs every
wiki example through lsltest (same verdict as lslint from its parser, a
smoke run without script error).

## Updating the builtins

```sh
python update_builtins.py            # from the main branch of lsl-definitions
python update_builtins.py --ref <tag-or-sha>
```

The script rewrites `builtins.txt`, `builtins_txt.cc`,
`builtins_version.txt`, the copy bundled in `lsltest/data/` and
`lsltest/data/lsl_doc.json` (the `--doc` reference, from
`lsl_definitions.yaml` of the same commit), and prints the added and removed
names plus a count of changed signatures. Rebuild and run the tests
afterwards. When `lsl_definitions.yaml` cannot be parsed or disagrees with
`builtins.txt`, the builtins are refreshed all the same, `lsl_doc.json` is
left as it was and the script exits 3 after a warning. Exit codes: 0
everything written, 3 builtins written and `lsl_doc.json` kept, anything
else a failure, normally before anything was written. The daily GitHub
Actions job does the same, opens a pull request (which says so when the
reference was kept, and is merged automatically once CI is green when it was
not) and closes the older builtins pull requests it supersedes; when nothing else changed, the run fails instead so that the
broken reference is noticed.

## Options of lslint

```
-m          Use Mono rules (default on, -m- for LSO)
-b <file>   Load builtin functions from file
-t          Show tree structure
-l          Show line/column information as range
-p          Add the file path to the result
-v          Be verbose
-S          Don't sort log messages
-#          Show diagnostic codes
-A          Check the $[E...] assertion markers (tests)
-a          Don't report marked warnings/errors (default on)
-i          Ignore preprocessor directives
-u          Warn about unused event parameters
-s          Warn about calls, assignments, ++/-- and divisions in && / || operands,
            and about a variable written in one function argument, list element
            or vector component and used in another
-e          Warn about a listen, sensor, timer, target or URL request whose event
            no state can receive
-w          Enable switch statements
-z          Enable lazy list syntax
-G          Enable god mode
-F          Allow a later definition of a user function to replace an earlier one
-V          Long version info
--version   Short version info
--help      This list
```

Flags accept a trailing `-` to disable them (`-m-`).

## Sources and related projects

- [Makopo/lslint](https://github.com/Makopo/lslint): the upstream this fork
  tracks. Fixes that make sense for everybody are offered back as pull
  requests.
- [mikelittman/lslint](https://github.com/mikelittman/lslint): an active fork
  that moved the builtins to lsl-definitions (as a pinned submodule) and the
  CI to GitHub Actions first, with daily builtins updates. Taken from it: the
  `fabs()` fix in the float-to-string conversion (`values.cc`), the macOS CI
  job, the daily cadence, and the decision to drop CircleCI.
- [secondlife/lsl-definitions](https://github.com/secondlife/lsl-definitions):
  Linden Lab's canonical YAML description of LSL. Its `generated/builtins.txt`
  is what `update_builtins.py` fetches, pinned to an exact commit in
  `builtins_version.txt`. Everything the linter knows about functions, events
  and constants comes from there.
- [secondlife/create](https://github.com/secondlife/create): Linden Lab's
  documentation site (create.secondlife.com), which publishes the pages of
  the Second Life wiki's LSL reference with their examples. The source of
  `scripts/wiki_examples/`, pinned to an exact commit in its `SOURCE.txt`.
- [AVsitter](https://github.com/AVsitter/AVsitter): open-source furniture
  and animation scripts (MPL 2.0), the source of `scripts/avsitter/`.
- [Second Life wiki, LSL Portal](https://wiki.secondlife.com/wiki/LSL_Portal):
  the source of every fact in `skills/lsl-dev/references/lsl-for-ai.md`. Each
  entry names the page it was read from.
- [Sei-Lisa/kwdb](https://github.com/Sei-Lisa/kwdb): the keyword database
  that fed `builtins.txt` for years, and the syntax-highlighting files of
  several editors. Its author retired it in September 2026 in favour of
  lsl-definitions, which now generates those files too. Still used by
  LSL-PyOptimizer.
- [Sei-Lisa/LSL-PyOptimizer](https://github.com/Sei-Lisa/LSL-PyOptimizer):
  a complementary tool (optimizer and another parser) that uses the same
  `builtins.txt` format.

## Contributing

Fixes and checks that help everybody are welcome as pull requests to `master`.
Keep the upstream style (C++98 compatible, three-space indent), add a corpus
script with assertion markers for every new diagnostic, never edit
`builtins.txt` by hand. See `AGENTS.md` for the full checklist.

## Credits

Original `lslint` by masa, Doran Zemlja and the W-Hat crew. Later work by
Makopoppo (nmake support, `-p`), Xenhat (VS2015 support) and Sei-Lisa (Mono
mode, switch and lazy lists, god mode, many fixes). AI-assisted edition by
Wens Darkheart / Dark Creations.

Special thanks: Strife Onizuka, Howie Lament, Cory Linden, Huns Valen,
Doran Zemlja / Adam Wozniak. Shout outs: Daniel Linden, Bakuzelas Khan,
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

**Warning** (from upstream, still true): `lslint` faithfully reproduces the
quirks of the LSL compiler circa 2006, with constants as lexer tokens, events
in the grammar and lots of right recursion. It is a lint tool, not a base for a
compiler.
