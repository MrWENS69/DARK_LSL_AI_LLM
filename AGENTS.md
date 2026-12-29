# Working on this repository (guide for agents and contributors)

This is `lslint`, a syntax and semantic checker for Second Life LSL, written in
C++ with flex and bison. This fork keeps upstream compatibility and adds
tooling for AI coding assistants. The repository is public: never commit
personal data, credentials, or anything that belongs to a private project.

## Layout

| Path | Role |
| --- | --- |
| `lslmini.l`, `lslmini.y` | Lexer and grammar. Tokens such as `BOOLEAN_AND`, `ADD_ASSIGN` come from the generated `lslmini.tab.h`. |
| `lslmini.hh`, `ast.hh` | AST classes (`LLASTNode`, `LLScriptExpression`, statements, identifiers). |
| `lslmini.cc` | `main()`, option parsing, symbol definition and resolution, tree walks. |
| `final_walk.cc` | Last pass: `final_pre_checks()` / `final_post_checks()` per node, where most diagnostics live. |
| `types.cc`, `values.cc`, `operators.cc` | Type rules, constant folding, operator result types. |
| `logger.hh`, `logger.cc` | Error and warning codes (`E_*` 1xxxx, `W_*` 2xxxx), message table, assertion checking. |
| `builtins.txt`, `builtins_txt.cc`, `builtins_version.txt` | Functions, events and constants. Generated, never hand-edited. |
| `update_builtins.py` | Refreshes the three files above, the copy bundled in `lsltest/data/` and `lsltest/data/lsl_doc.json` (the `lslcheck --doc` reference, read from `lsl_definitions.yaml` with a small YAML reader) from secondlife/lsl-definitions. |
| `import_examples.py` | Refreshes the third-party corpus from pinned commits: `scripts/wiki_examples/` and `lsltest/data/lsl_examples.json` (the `lslcheck --doc NAME --examples` and `--notes` data) from secondlife/create (Linden Lab's docs, the wiki examples included), `scripts/avsitter/` from AVsitter/AVsitter (`--source avsitter`); writes the `.expected` files; `--refresh-expected` only reruns lslint. |
| `lslcheck.py` | Front end: GCC-style or JSON output, directory scan, exit codes, `--doc NAME` offline reference (`--examples` for the wiki examples, `--notes` for the caveats and notes of the page). |
| `lsltest/` | Runs LSL outside Second Life: lexer and parser (`lexer.py`, `parser.py`, `nodes.py`; same grammar as lslint), interpreter with LSL semantics (`interp.py`, `values.py`), pure builtins (`pure.py`), fake simulator (`sim.py`: world setup, clock, queues, event injection, builtin dispatch) whose acting builtins live in the mixins `sim_chat.py`, `sim_time.py`, `sim_objects.py`, `sim_http.py`, `sim_events.py` and `sim_linkset_data.py` (one `ll_Xxx` method each), records (`world.py`), constants and limits (`limits.py`), unittest helpers (`testing.py`), CLI (`__main__.py`), exceptions (`errors.py`), version (`_version.py`, read by `pyproject.toml`). `signatures.py` reads `data/builtins.txt`, the bundled copy of the signatures and constants: no LSL constant is declared anywhere else; `data/lsl_doc.json` is the `lslcheck --doc` reference. `test_lsltest.py` covers it. |
| `scripts/` | Test corpus. One folder per option that needs a flag. `scripts/wiki_examples/` (CC BY-SA 3.0) and `scripts/avsitter/` (MPL 2.0) are third-party code, generated, never hand-edited. |
| `test.sh` | Runs the corpus with `-A` assertion checking; a script with a `.expected` file must produce exactly that report instead. |
| `skills/lsl-dev/` | Installable skill for Claude Code, readable by any assistant. `references/` holds the LSL facts and the error code table. |
| `gen_error_codes.py` | Regenerates `skills/lsl-dev/references/error-codes.md` from the logger tables. |
| `.github/workflows/` | CI on Linux and Windows, plus the Python side on Python 3.8, for every pull request and on master; the same build and tests on macOS once a night (`macos.yml`, GitHub's macOS runners being scarce); re-run of the macOS jobs that found no runner (`retry.yml`); daily builtins and reference refresh (opens a pull request, closes the ones it supersedes); weekly refresh of the third-party corpus (`update-examples.yml`, same pattern, only when an example changed); both open their pull requests with the token of the sync GitHub App, label the safe ones `automerge`, and `sync-automerge.yml` has `github-actions[bot]` approve and merge those once CI is green; Dependabot updates of the pinned actions merged by `dependabot-auto-merge.yml`; releases when a version bump reaches master (`release.yml`, notes from `.github/release-notes.sh`, each platform published as soon as it is built by `.github/publish-release.sh`); pages pushed to the GitHub wiki on demand (`wiki.yml`). |

## Build and test

```sh
# POSIX
make DEBUG= BUILD_VERSION_NUMBER=dev
sh test.sh

# Windows (Git Bash for the tests)
build_win64.cmd dev
sh test.sh
```

`sh test.sh` must print `passed` for every script and exit 0 before any
commit. Run it twice when touching symbol handling or the walks: two of the
bugs fixed in this fork only showed up under certain environment sizes
because of uninitialized memory.

Debug builds: on Windows, `build_win64.cmd dev debug` uses the debug CRT,
which asserts on undefined behaviour such as `isprint()` with a token code;
on POSIX, `make` without `DEBUG=` adds `-ggdb` and debug logging. Those
assertions are real bugs: fix them, do not silence them. `main()` routes
assertions and aborts to stderr on MSVC so that no modal dialog can block a
script or a CI runner. Do not run a debug binary over the whole corpus on a
desktop machine until it is known to be assertion-free.

## Words used here

- *diagnostic*: one error or warning. Errors (`E1xxxx`) stop compilation in
  Second Life; warnings (`E2xxxx`) compile but are very likely mistakes.
- *builtins*: the functions, events and constants Second Life provides
  (`llSay`, `touch_start`, `TRUE`), listed in `builtins.txt`.
- *corpus*: the `.lsl` files under `scripts/` that `test.sh` runs.
- *assertion marker*: a `$[E20024]`-style comment in a corpus file naming the
  diagnostic expected on that line; `-A` checks them.
- *expected file*: `name.expected` next to a third-party `name.lsl` in the
  corpus, the exact report of `lslint -m -s -e -#` on it. Third-party code stays
  verbatim, so it cannot carry assertion markers.
- *Mono / LSO*: the current and the legacy script engines of Second Life.
  `-m` (default) applies Mono rules, `-m-` LSO rules.

## Adding a diagnostic

1. Append the code at the end of the enum in `logger.hh`, right before
   `E_LAST` or `W_LAST`. Never renumber or reuse a code.
2. Append the message at the end of the matching table in `logger.cc`. The
   message is a printf format; keep it one sentence, say what to do instead.
3. Implement the check in `final_walk.cc` (or `lslmini.cc` for symbol-level
   checks). Prefer a `final_pre_checks()` override on the node that owns the
   construct.
4. If the check can be noisy, put it behind a flag: `extern bool` in
   `lslmini.hh`, definition and `case` in `lslmini.cc`, usage line in
   `usage()`, and list it in `lslcheck.py` if assistants should have it.
5. Add `scripts/<feature>/<name>.lsl` with `$[Exxxxx]` markers on the lines
   where the diagnostic must fire, and a branch in `test.sh` that runs the
   folder with the right flag. Every expected diagnostic needs a marker, and
   `-A` fails on unexpected ones.
6. Regenerate the error code table with `python gen_error_codes.py`. If the
   check changes what lslint says about the third-party corpus, run
   `python import_examples.py --refresh-expected` and read the diff of the
   `.expected` files: each new report must be right.
7. Document the new option on the wiki page Using lslcheck and the code on
   Error codes (see "Documentation"). If the check enforces an LSL rule,
   state the rule in `skills/lsl-dev/SKILL.md` and source it in
   `skills/lsl-dev/references/lsl-for-ai.md`.
8. A check that assistants should always run gets an opt-out in
   `lslcheck.py` (like `--no-side-effects`), not an opt-in.

## Style

- C++98 compatible (upstream builds with `-std=c++98 -pedantic-errors` on
  Linux and macOS): declare variables at the top of the block, no `auto`, no
  range-for, no `nullptr`.
- Three-space indentation in `.cc` and `.hh`, Allman-ish braces as in the
  surrounding code.
- Initialize every member in every constructor. Grep for the pattern that bit
  us: a second constructor added later without the initializer list.
- Python helpers: standard library only, Python 3.8+, no third-party packages.
- Line endings are LF in the repository (git normalizes). Windows checkouts
  may show CRLF locally; do not commit conversions.

## Builtins

Never edit `builtins.txt`, `builtins_txt.cc` or `builtins_version.txt` by
hand, nor `lsltest/data/builtins.txt`, `lsltest/data/lsl_doc.json` and
`lsltest/data/lsl_examples.json` (written by `import_examples.py`). Run
`python update_builtins.py`, rebuild, run the tests, commit the files that
changed (five when the reference was rebuilt) together with a message that
names the lsl-definitions commit. Exit 3 is not a failure: the builtins were
refreshed and `lsltest/data/lsl_doc.json` left as it was, the warning says
why. Commit the refreshed files and open a ticket for the reference.

## Third-party examples

Real-world code in the corpus comes from public sources under a license that
allows it, never from a private project. The code stays as published; the
importer only adds an attribution header (source, copyright holder,
license) to files that lack one, and the folder's README says which license
applies. Refresh it
with its importer (`python import_examples.py`, `--source` for another
source), never by hand, and commit
the scripts, the `.expected` files and `SOURCE.txt` together with a message
that names the source commit. The weekly `update-examples.yml` run does it
and opens the pull request. When its tests passed and no `.expected` file was
added or changed, it is labelled `automerge` and `sync-automerge.yml` merges
it once CI is green; otherwise read its `.expected` diff and its test verdict
before merging.

## Documentation

One place per subject, so that nothing has to be corrected twice:

- `README.md`: what the tool does, one example, the installation and the few
  useful commands, the link to the wiki, the credits (people and projects, with
  their links: never shorten them) and the license. Nothing else goes there. The output in its example is what `lslcheck` really prints:
  run it again when a message changes.
- The [wiki](https://github.com/MrWENS69/DARK_LSL_AI_LLM/wiki): the user
  documentation (options, checks, codes, tests, build, automatic updates).
  Its pages are published with `wiki.yml`; clone the wiki, edit the
  pages, send them as described at the top of the workflow. There is no copy
  of them in this repository.
- `AGENTS.md`: the rules for working on the repository.
- `skills/lsl-dev/`: the facts about LSL and the method for assistants.

## Commits and releases

- One topic per commit, imperative subject, body explains why.
- Pull requests target `master`. Development happens on short-lived
  branches that are fast-forwarded onto `master` once reviewed; there is no
  other long-lived branch.
- A release pull request merged on master starts the release: when
  `lsltest/_version.py` reaches a version that has no tag, the release
  workflow tags `vX.Y.Z` on that commit, builds Linux, macOS (Apple Silicon
  and Intel) and Windows binaries, publishes `SHA256SUMS.txt` and attaches
  everything to a GitHub release whose notes are the `ChangeLog` entry
  (`.github/release-notes.sh`) and the generated list of pull requests. The
  platforms never wait for each other (hosted macOS runners can be queued for
  hours): `publish-linux`, `publish-windows` and `publish-macos` each run
  `.github/publish-release.sh` right after their build, which creates the
  release if needed, attaches the zips and rewrites `SHA256SUMS.txt` from
  every zip on the release, repeating while another platform's zips arrive.
  `retry.yml` re-runs a build that found no runner, and its publish job
  follows. A tag
  pushed by hand works too. `lslcheck.py` downloads from there, so the asset
  names (`lslint_<tag>_<platform>.zip`) are a contract.
- Numbering and rhythm: patch releases (v1.6.1, v1.6.2...), one at the end
  of a series of work, not one per pull request; the owner decides when the
  minor or major number changes. A release commit sets
  `lsltest/_version.py`, adds the `ChangeLog` entry (the release notes) and
  updates the version example of `build_win64.cmd`.
- Delete a branch once its pull request is merged.

## Keeping up with the other forks

Two remotes are worth tracking: `upstream` (Makopo/lslint, the parent) and
`mikelittman` (https://github.com/mikelittman/lslint, the most active fork:
daily builtins from lsl-definitions, GitHub Actions). Before a release:

```sh
git fetch upstream mikelittman
git log --oneline master..upstream/master
git diff --stat mikelittman/master master -- '*.cc' '*.hh' '*.y' '*.l'
```

Cherry-pick code fixes, credit them in the README "Credits" section, and
leave their builtins alone: ours come from the same lsl-definitions file
through `update_builtins.py`.

## Public repository rules

- No real names, UUIDs, region names, URLs of private services, API keys, or
  scripts from private projects, not even in tests or examples.
- Test scripts must be self-contained and generic.
- Third-party code published under an open license (see "Third-party
  examples") is kept as published, with the public asset UUIDs, example
  addresses and URLs it contains; it never contains anything about the
  maintainers or their projects.
- Issues and commit messages describe the change, not the person.
