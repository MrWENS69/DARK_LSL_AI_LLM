# Second Life wiki examples

The example scripts of the Second Life wiki's LSL reference, as Linden Lab
publishes them in [secondlife/create](https://github.com/secondlife/create),
the source of [create.secondlife.com](https://create.secondlife.com). They
show how lslint and lsltest behave on the code most scripters, and most AI
assistants, learn from.

Only complete scripts (with a `default` state) are here; fragments (a lone
function or statement) are left out. `SOURCE.txt` names the commit and the
counts.

The same import writes `lsltest/data/lsl_examples.json`: every LSL block of
every reference page, fragments included, with its page and, for a complete
script, what lslint says about it, and the introduction, caveats and notes
of each page as plain text. `lslcheck --doc NAME --examples` and `--notes`
print them.

## License

These files are **not** under the Apache-2.0 license of the rest of the repository.

Each script's header names its page on create.secondlife.com and on the
wiki. Pages derived from the Second Life Wiki carry its license: content
adapted from the [Second Life Wiki](https://wiki.secondlife.com/), copyright
Linden Research, Inc., licensed under
[CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). Linden Lab
dedicates the code examples of its other pages to the public domain under
[CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/); the header
says which applies (see `LICENSE.md` of secondlife/create). The code below
each header is unchanged; the header is the only addition.

## How they are tested

`sh test.sh` runs every script in Mono and LSO with `-s -e`, like `lslcheck`
does, and fails on any diagnostic. A script that comes with a `.expected`
file is checked another way: `lslint -m -s -e -#` must print exactly that file.
Those are the examples lslint finds fault with. All of them are mistakes in
the published code, not false alarms of lslint (secondlife/create
`b87dd79`):

| Script | What lslint reports | Why it is right |
| --- | --- | --- |
| `llacos_2` | E10019 syntax error | `;` missing after the `llAcos` line |
| `llcloud_1` | E10003 deprecated | `llCloud` is deprecated |
| `llsound_1` | E10004 deprecated | `llSound` is deprecated |
| `llgetmass_1`, `llgetmassmks_1` | E10029 too few parameters | `touch_start()` without its `integer` parameter |
| `llsetlinkrendermaterial_1` | E10006 undeclared | `my_material` is a placeholder never declared |
| `llupdatekeyvalue_2` | E10011 wrong argument type | a `key` passed where `llListFindList` wants a `list` |
| `llsetkeyframedmotion_6` | E20002 assignment as condition | `if (gON = !gON)`: deliberate here, the warning is still fair |
| `llopenremotedatachannel_1` | E20007 empty if | an `if` with an empty body |
| `llclearcameraparams_1` | E20028 `!` precedence | `!llGetPermissions() & PERMISSION_CONTROL_CAMERA` is always 0: the permission test never holds |
| `llgetowner_3` | E20026 listen without its event | a listen opened in `default`, which has no `listen` event: the messages are never received |
| `llfrand_8` | E20027 timer without its event | `llSetTimerEvent` with no `timer` event in any state |
| `llapplyimpulse_1`, `llejectfromland_1`, `lltriggersoundlimited_2` | E20001 shadowing | a local declared with the name of a global |
| `llgetlinknumber_2`, `lllistsortstrided_2`, `llmessagelinked_4`, `llsettext_11` | E20009 unused | variables declared and never used (a colour table, sort orders...) |

`python -m unittest test_lsltest` runs them through lsltest too: its parser
must accept every script lslint accepts and reject the one with a syntax
error, and every script lslint accepts must survive a smoke run (load,
`state_entry`, one touch) without a script error. The few that do not are
listed in `WIKI_KNOWN_FAILURES` of `test_lsltest.py` with the reason
(deliberate endless loops, builtins lsltest does not model yet).

## Refreshing

The files are generated: never edit them by hand.

```sh
python import_examples.py                  # the commit pinned in SOURCE.txt
python import_examples.py --ref main       # move to the current docs
python import_examples.py --from-dir PATH  # a local checkout, offline
python import_examples.py --refresh-expected   # after a change to lslint: rewrite the .expected files only
```

Read the `.expected` files in the diff before committing: they record what
lslint says, which is only right if lslint is.
