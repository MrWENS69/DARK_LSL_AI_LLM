# Third-party notices

The code of this repository is licensed under the Apache License, Version 2.0
(see `LICENSE`). Earlier upstream code from Makopo/lslint and pclewis/lslint
was originally released into the public domain.
The material listed here is not: it keeps the license of its source. The
package (`lslcheck`, `lsltest`) and the release zips carry the first two
sections; the third only concerns the test corpus.

## LSL definitions, MIT License

Files: `builtins.txt`, `builtins_txt.cc`, `builtins_version.txt`,
`lsltest/data/builtins.txt`, `lsltest/data/lsl_doc.json`, and the builtins
compiled into every `lslint` binary. `update_builtins.py` generates them from
Linden Lab's [lsl-definitions](https://github.com/secondlife/lsl-definitions)
(`generated/builtins.txt` and `lsl_definitions.yaml`, at the commit named in
`builtins_version.txt`). The license of that repository:

```
MIT License

Copyright (c) 2025 Linden Research, Inc.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Second Life Wiki content, CC BY-SA 3.0 and CC0 1.0

Files: `lsltest/data/lsl_examples.json` and `scripts/wiki_examples/`.
`import_examples.py` extracts them from the LSL reference that Linden Lab
publishes in [secondlife/create](https://github.com/secondlife/create), at the
commit named in `scripts/wiki_examples/SOURCE.txt`.

Content adapted from the [Second Life Wiki](https://wiki.secondlife.com/),
copyright Linden Research, Inc., licensed under
[CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). Linden Lab
dedicates the code examples of its other pages to the public domain under
[CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Each script's
header and each entry of `lsl_examples.json` name the page, the years of
copyright and the license that applies. Changes: the code blocks and the
introduction, caveats and notes are extracted from the pages, the code is
unchanged, and every script gets an attribution header.

## AVsitter, Mozilla Public License 2.0

Files: `scripts/avsitter/`, a test corpus that is neither in the package nor
in the binaries. Copyright the AVsitter Contributors; the license text is
`scripts/avsitter/LICENSE`.
