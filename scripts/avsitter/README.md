# AVsitter

The scripts of [AVsitter](https://github.com/AVsitter/AVsitter), an
open-source furniture and animation system for Second Life: 38 scripts,
about 14,000 lines of production code (big scripts, link-message
protocols, list-heavy code). They show how lslint behaves on a large,
maintained product rather than on short examples.

## License

These files are **not** under the Apache-2.0 license of the rest of the repository.
They are subject to the terms of the
[Mozilla Public License, v. 2.0](https://mozilla.org/MPL/2.0/), copyright
the AVsitter Contributors; the notice is at the top of every script and the
license text is in `LICENSE`. AVsitter is a trademark of its owners, see
the [trademark policy](https://avsitter.github.io/TRADEMARK.mediawiki).

Each script is a byte-for-byte copy of the file of the pinned commit, only
renamed so that the folder is flat and the names portable: `[AV]sitA.lsl`
becomes `AV-sitA.lsl`, the AVsitter 1 scripts get an `AVsitter1-` prefix.
`SOURCE.txt` names the commit and lists every file with its SHA-256 and its
path upstream; `test_import_examples.py` checks the copies against it.

## How they are tested

`sh test.sh` runs every script with `-m -s -e` (Mono only: AVsitter needs the
64 KiB of Mono). A script that comes with a `.expected` file must make
`lslint -m -s -e -#` print exactly that file; the others must be clean.

At `4cf0c3c`: no error. 82 warnings in 27 scripts:

| Code | Count | What it is |
| --- | --- | --- |
| E20009 | 67 | functions and variables declared and never used (shared code, each script uses part of it) |
| E20001 | 11 | locals that shadow a global |
| E20012 | 3 | condition always false: tests of configuration flags that are constants in the script as published |
| E20011 | 1 | condition always true: `if (1 == 1)` |

No warning 20024 any more: until #49 it reported 19 calls to helpers that only compute, such as `IsInteger()`, and until #70 the `next_POINTER++` of a `while` condition whose right operand does not use it.

## Refreshing

The files are generated: never edit them by hand.

```sh
python import_examples.py --source avsitter                 # the commit pinned in SOURCE.txt
python import_examples.py --source avsitter --ref master    # move to the current code
python import_examples.py --source avsitter --from-dir PATH # a local checkout, offline
python import_examples.py --refresh-expected                # after a change to lslint
```
