#!/usr/bin/env python3
"""Unit tests for import_examples.py (code block extraction, naming, headers, the whole offline run).
Run: python -m unittest test_import_examples"""

import io
import json
import os
import pathlib
import shutil
import subprocess
import tarfile
import tempfile
import unittest
from contextlib import redirect_stdout
from unittest import mock

import import_examples as ie

PAGE = """---
title: llFrand
description: |-
  Returns a pseudo random number.
---

import LSLFunction from '@components/LSLFunction.astro';

## Examples

```lsl
default
{
    state_entry()
    {
        llSay(0, (string)llFrand(1.0));
    }
}
```

A fragment:

```lsl
integer coin_toss()
{
    return llFrand(1.0) < 0.5;
}
```

```lua
-- not LSL
```

1. In a list:

   ```lsl
   default
   {
       touch_start(integer n)
       {
           llOwnerSay("x");
       }
   }
   ```

~~~~lsl
default { state_entry() { llSay(0, "```"); } }
~~~~

<WikiAttribution />
"""

PLAIN_PAGE = """---
title: llOwnerSay
---

```lsl
default{state_entry(){llOwnerSay("hi");}}
```
"""


class CodeBlocks(unittest.TestCase):
    def test_lsl_blocks_only_in_order(self):
        blocks = ie.code_blocks(PAGE)
        self.assertEqual(len(blocks), 4)
        self.assertTrue(blocks[0].startswith("default\n{\n    state_entry()"))
        self.assertIn("coin_toss", blocks[1])

    def test_indented_fence_loses_its_indentation(self):
        block = ie.code_blocks(PAGE)[2]
        self.assertTrue(block.startswith("default\n{\n    touch_start(integer n)"))
        self.assertTrue(block.endswith("}\n"))

    def test_longer_fence_and_backticks_inside(self):
        self.assertEqual(ie.code_blocks(PAGE)[3], 'default { state_entry() { llSay(0, "```"); } }\n')

    def test_unclosed_fence_runs_to_the_end(self):
        self.assertEqual(ie.code_blocks("```lsl\ndefault {}\n"), ["default {}\n\n"])

    def test_complete_scripts(self):
        blocks = ie.code_blocks(PAGE)
        self.assertEqual([ie.is_complete(b) for b in blocks], [True, False, True, True])
        self.assertFalse(ie.is_complete("// the default state\ninteger defaults;\n"))

    def test_title_and_wiki_page(self):
        self.assertEqual(ie.page_title(PAGE, "x"), "llFrand")
        self.assertEqual(ie.page_title("no front matter", "fallback"), "fallback")
        self.assertEqual(ie.wiki_page("llFrand"), "LlFrand")
        self.assertEqual(ie.wiki_page("touch_start"), "Touch_start")


def pages(extra=None):
    found = {
        ie.PAGES + "/functions/llfrand.mdx": PAGE,
        ie.PAGES + "/functions/llownersay.mdx": PLAIN_PAGE,
        ie.PAGES + "/functions/nested/ignored.mdx": PAGE,
        "src/content/docs/script/learn-lua/from-lsl.mdx": PAGE,
    }
    found.update(extra or {})
    return found


class Collect(unittest.TestCase):
    def test_entries(self):
        found = pages()
        entries, fragments = ie.collect(found.__getitem__, list(found))
        self.assertEqual([e["name"] for e in entries], ["llfrand_1", "llfrand_3", "llfrand_4", "llownersay_1"])
        self.assertEqual(fragments, 1)
        first = entries[0]
        self.assertEqual((first["number"], first["count"], first["title"], first["wiki"]), (1, 4, "llFrand", True))
        self.assertFalse(entries[-1]["wiki"])

    def test_events_and_constants_get_a_prefix(self):
        found = pages({ie.PAGES + "/events/touch_start.mdx": PLAIN_PAGE, ie.PAGES + "/constants/touch.mdx": PLAIN_PAGE})
        names = [e["name"] for e in ie.collect(found.__getitem__, list(found))[0]]
        self.assertIn("event_touch_start_1", names)
        self.assertIn("const_touch_1", names)

    def test_name_clash_is_refused(self):
        found = {ie.PAGES + "/functions/llsay.mdx": PLAIN_PAGE, ie.PAGES + "/functions/LLSAY.mdx": PLAIN_PAGE}
        with self.assertRaises(ValueError):
            ie.collect(found.__getitem__, list(found))

    def test_unexpected_page_name_is_refused(self):
        found = {ie.PAGES + "/functions/ll-say.mdx": PLAIN_PAGE}
        with self.assertRaises(ValueError):
            ie.collect(found.__getitem__, list(found))


class Header(unittest.TestCase):
    def entry(self, wiki):
        return {"number": 2, "count": 5, "title": "llFrand", "kind": "functions", "slug": "llfrand",
                "wiki": wiki, "path": ie.PAGES + "/functions/llfrand.mdx"}

    def test_wiki_page(self):
        text = ie.header(self.entry(True), "b87dd794787d8f327e5a07c0dbe9a553d092c6cf", "2026")
        self.assertIn("example 2 of 5 on the page llFrand", text)
        self.assertIn("https://create.secondlife.com/script/lsl-reference/functions/llfrand/", text)
        self.assertIn("https://wiki.secondlife.com/wiki/LlFrand", text)
        self.assertIn("Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0", text)
        self.assertIn("secondlife/create b87dd794787d,", text)
        self.assertTrue(all(line.startswith("//") for line in text.splitlines()[:-1]))
        self.assertTrue(text.endswith("\n\n"))
        self.assertTrue(all(ord(c) < 128 for c in text))

    def test_page_without_wiki_content(self):
        text = ie.header(self.entry(False), "0" * 40, "2026")
        self.assertIn("CC0 1.0", text)
        self.assertNotIn("CC BY-SA", text)


def tarball(found, top="create-" + "a" * 40):
    data = io.BytesIO()
    with tarfile.open(fileobj=data, mode="w:gz") as tar:
        for name, text in found.items():
            raw = text.encode("utf-8")
            info = tarfile.TarInfo("%s/%s" % (top, name))
            info.size = len(raw)
            tar.addfile(info, io.BytesIO(raw))
        info = tarfile.TarInfo(top + "/../evil.mdx")
        info.size = 1
        tar.addfile(info, io.BytesIO(b"x"))
    return data.getvalue()


class Sources(unittest.TestCase):
    def test_tarball_read_in_memory(self):
        read, names = ie.read_tarball(tarball(pages()), ie.SOURCES["wiki"]["wanted"])
        self.assertIn(ie.PAGES + "/functions/llfrand.mdx", names)
        self.assertNotIn("src/content/docs/script/learn-lua/from-lsl.mdx", names)
        self.assertEqual(read(ie.PAGES + "/functions/llownersay.mdx"), PLAIN_PAGE.encode("utf-8"))
        self.assertFalse([n for n in names if ".." in n])

    def test_download_resolves_the_ref_then_fetches_that_commit(self):
        sha = "c" * 40
        calls = []

        def fake_fetch(url, limit=None):
            calls.append(url)
            if url.startswith("https://api.github.com/"):
                return ('{"sha": "%s", "commit": {"committer": {"date": "2026-10-22T02:24:53Z"}}}' % sha).encode()
            return tarball(pages())

        with mock.patch.object(ie, "fetch", fake_fetch):
            read, names, got_sha, date = ie.download("secondlife/create", "main", ie.SOURCES["wiki"]["wanted"])
        self.assertEqual((got_sha, date), (sha, "2026-10-22"))
        self.assertEqual(calls, ["https://api.github.com/repos/secondlife/create/commits/main",
                                 "https://codeload.github.com/secondlife/create/tar.gz/" + sha])

    def test_download_refuses_a_strange_sha(self):
        with mock.patch.object(ie, "fetch", lambda url, limit=None: b'{"sha": "../x", "commit": {}}'):
            with self.assertRaises(ValueError):
                ie.download("secondlife/create", "main", lambda path: True)

    def test_pinned_commit(self):
        with tempfile.TemporaryDirectory() as tmp:
            dest = pathlib.Path(tmp)
            self.assertIsNone(ie.pinned_commit(dest))
            (dest / ie.SOURCE_TXT).write_text("Source: x\nCommit: %s\n" % ("d" * 40), encoding="utf-8")
            self.assertEqual(ie.pinned_commit(dest), "d" * 40)


class CrlfPages(unittest.TestCase):
    def test_a_page_with_crlf_line_ends_gives_the_same_scripts(self):
        found = {name: text.replace("\n", "\r\n").encode("utf-8") for name, text in pages().items()}
        files, source, extras, summary = ie.wiki_files(found.__getitem__, list(found), "e" * 40, "2026-10-22")
        self.assertEqual(summary, "4 scripts, 1 fragments left out")
        self.assertFalse([name for name, data in files if b"\r" in data])


class WriteAll(unittest.TestCase):
    def test_files_expected_reports_and_stale_files(self):
        found = pages()
        files, source, extras, summary = ie.wiki_files(lambda path: found[path].encode("utf-8"), list(found),
                                                       "e" * 40, "2026-10-22")
        self.assertEqual(summary, "4 scripts, 1 fragments left out")

        def fake_report(lslint, path):
            if path.name == "llfrand_3.lsl":
                return " WARN:: (  3,  1): [E20009] something.\nTOTAL:: Errors: 0  Warnings: 1\n"
            return "TOTAL:: Errors: 0  Warnings: 0\n"

        with tempfile.TemporaryDirectory() as tmp:
            dest = pathlib.Path(tmp)
            (dest / "README.md").write_text("kept", encoding="utf-8")
            (dest / "gone_1.lsl").write_text("old", encoding="utf-8")
            (dest / "gone_1.expected").write_text("old", encoding="utf-8")
            (dest / "llfrand_1.expected").write_text("stale", encoding="utf-8")
            with mock.patch.object(ie, "diagnostics", fake_report):
                noisy, removed = ie.write_all(files, source, extras, "lslint", dest)
            self.assertEqual(noisy, ["llfrand_3"])
            self.assertEqual(removed, ["gone_1.expected", "gone_1.lsl"])     # llfrand_1.expected: clean now, removed by record()
            self.assertEqual(sorted(p.name for p in dest.iterdir()),
                             ["README.md", "SOURCE.txt", "llfrand_1.lsl", "llfrand_3.expected", "llfrand_3.lsl",
                              "llfrand_4.lsl", "llownersay_1.lsl"])
            script = (dest / "llfrand_1.lsl").read_bytes().decode("utf-8")
            self.assertNotIn("\r", script)
            self.assertTrue(script.endswith(ie.code_blocks(PAGE)[0]))
            source = (dest / "SOURCE.txt").read_text(encoding="utf-8")
            self.assertIn("Commit: " + "e" * 40, source)
            self.assertIn("4 complete scripts (1 fragments left out), 1 with diagnostics", source)
            self.assertIn("Licenses: CC BY-SA 3.0, CC0 1.0", source)


MPL_NOTICE = b"""/*
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/.
 */
"""


def avsitter_repo():
    return {
        "AVsitter2/[AV]sitA.lsl": MPL_NOTICE + b"default { state_entry() { llOwnerSay(\"\xe2\x84\xa2\"); } }\n",
        "AVsitter2/Plugins/AVcontrol/Xcite!-Sensations/[AV]Xcite!.lsl": MPL_NOTICE + b"default { state_entry() { } }\n",
        "AVsitter1/Root.lsl": MPL_NOTICE + b"default { state_entry() { } }\n",
        "LICENSE": b"Mozilla Public License Version 2.0\n",
    }


class AVsitter(unittest.TestCase):
    def test_flat_portable_names(self):
        self.assertEqual(ie.avsitter_name("AVsitter2/[AV]sitA.lsl"), "AV-sitA.lsl")
        self.assertEqual(ie.avsitter_name("AVsitter2/Plugins/AVcontrol/Xcite!-Sensations/[AV]Xcite!.lsl"), "AV-Xcite.lsl")
        self.assertEqual(ie.avsitter_name("AVsitter2/Utilities/Noob-detector.lsl"), "Noob-detector.lsl")
        self.assertEqual(ie.avsitter_name("AVsitter1/Root-Security.lsl"), "AVsitter1-Root-Security.lsl")

    def test_byte_for_byte_with_manifest_and_license(self):
        repo = avsitter_repo()
        files, source, extras, summary = ie.avsitter_files(repo.__getitem__, list(repo), "f" * 40, "2026-09-16")
        self.assertEqual(dict(files), {"AV-sitA.lsl": repo["AVsitter2/[AV]sitA.lsl"],
                                       "AV-Xcite.lsl": repo["AVsitter2/Plugins/AVcontrol/Xcite!-Sensations/[AV]Xcite!.lsl"],
                                       "AVsitter1-Root.lsl": repo["AVsitter1/Root.lsl"]})
        self.assertEqual(extras, {"LICENSE": repo["LICENSE"]})
        self.assertEqual(summary, "3 scripts")
        self.assertIn("Commit: " + "f" * 40, source)
        self.assertIn("AV-sitA.lsl  %s  AVsitter2/[AV]sitA.lsl" % ie.lf_sha256(repo["AVsitter2/[AV]sitA.lsl"]), source)
        self.assertIn(ie.NOISY + " with diagnostics", source)

    def test_crlf_reads_as_lf(self):
        self.assertEqual(ie.lf_sha256(b"a\r\nb\n"), ie.lf_sha256(b"a\nb\n"))

    def test_a_script_without_the_mpl_notice_is_refused(self):
        repo = avsitter_repo()
        repo["AVsitter2/other.lsl"] = b"default { state_entry() { } }\n"
        with self.assertRaises(ValueError):
            ie.avsitter_files(repo.__getitem__, list(repo), "f" * 40, "2026-09-16")

    def test_no_license_file_is_refused(self):
        repo = avsitter_repo()
        del repo["LICENSE"]
        with self.assertRaises(ValueError):
            ie.avsitter_files(repo.__getitem__, list(repo), "f" * 40, "2026-09-16")

    def test_name_clash_is_refused(self):
        with self.assertRaises(ValueError):
            ie.check_names([("AV-sitA.lsl", b""), ("av-sita.lsl", b"")])


@unittest.skipUnless((ie.AVSITTER_DEST / ie.SOURCE_TXT).exists(), "scripts/avsitter is not there")
class AVsitterCorpus(unittest.TestCase):
    """The AVsitter scripts of the corpus are the ones of the pinned commit, byte for byte."""

    def test_files_match_the_manifest(self):
        text = (ie.AVSITTER_DEST / ie.SOURCE_TXT).read_text(encoding="utf-8")
        listed = {}
        for line in text.split("Files (", 1)[1].splitlines()[1:]:
            if line.strip():
                name, digest, path = line.split("  ", 2)
                listed[name] = digest
        self.assertGreater(len(listed), 30)
        on_disk = sorted(p.name for p in ie.AVSITTER_DEST.glob("*.lsl"))
        self.assertEqual(on_disk, sorted(listed))
        for name, digest in listed.items():
            with self.subTest(name):
                self.assertEqual(ie.lf_sha256((ie.AVSITTER_DEST / name).read_bytes()), digest)
        self.assertIn(b"Mozilla Public License Version 2.0", (ie.AVSITTER_DEST / "LICENSE").read_bytes())


NOTES_PAGE = """---
title: llSetScale
---

import LSLFunction from '@components/LSLFunction.astro';

<LSLFunction name="llSetScale" />

{/* DO NOT EDIT ABOVE THIS LINE */}

import WikiAttribution from '@components/WikiAttribution.astro';

- Only the *prim* the script is in, **not** the object. See [llSetLinkPrimitiveParams](../llsetlinkprimitiveparams/).

### Physics

Does not work on physical prims.

## Examples

```lsl
default { state_entry() { llSetScale(<1.0, 1.0, 1.0>); } }
```

## Caveats

- Range 0.01 to 64.0:

  ```lsl
  default { state_entry() { llSetScale(<100.0, 1.0, 1.0>); } }
  ```

  ```text
  <64.00000, 1.00000, 1.00000>
  ```

## Notes

Add additional notes, caveats, or tips here.

## See Also

- [llGetScale](../llgetscale/)

<WikiAttribution />
"""


class PageNotes(unittest.TestCase):
    def test_sections_as_plain_text(self):
        notes = ie.page_notes(NOTES_PAGE, "llSetScale")
        self.assertEqual([s["heading"] for s in notes], ["Details", "Caveats"])     # Notes is the empty template
        details, caveats = notes[0]["text"], notes[1]["text"]
        self.assertEqual(details, "- Only the *prim* the script is in, not the object. See llSetLinkPrimitiveParams.\n\n"
                                  "Physics:\n\nDoes not work on physical prims.")
        self.assertIn("    [example 2: lslcheck --doc llSetScale --examples]", caveats)  # numbered like code_blocks
        self.assertIn("    <64.00000, 1.00000, 1.00000>", caveats)                          # other code kept, indented
        self.assertNotIn("```", caveats)
        self.assertNotIn("llGetScale", "".join(s["text"] for s in notes))                # See Also is left out
        self.assertNotIn("WikiAttribution", "".join(s["text"] for s in notes))

    def test_example_numbers_match_the_blocks(self):
        blocks = ie.code_blocks(NOTES_PAGE)
        self.assertEqual(len(blocks), 2)
        self.assertIn("100.0", blocks[1])

    def test_no_prose_no_notes(self):
        self.assertEqual(ie.page_notes(PLAIN_PAGE, "llOwnerSay"), [])


class ExamplesIndex(unittest.TestCase):
    """lsl_examples.json, the data of `lslcheck --doc NAME --examples`."""

    def index(self, dest):
        found = {name: text.encode("utf-8") for name, text in pages().items()}
        return ie.examples_index(found.__getitem__, list(found), "a" * 40, "2026-10-22", dest)

    def test_every_block_of_every_page(self):
        with tempfile.TemporaryDirectory() as tmp:
            dest = pathlib.Path(tmp)
            (dest / "llfrand_3.expected").write_text(
                "ERROR:: (  1,  1): [E10019] x.\n WARN:: (  2,  1): [E20009] y.\n WARN:: (  3,  1): [E20009] z.\n"
                "TOTAL:: Errors: 1  Warnings: 2\n", encoding="utf-8")
            index = self.index(dest)
        self.assertEqual((index["commit"], index["copyright"]), ("a" * 40, "2007-2026 Linden Research, Inc."))
        frand = index["examples"]["llFrand"]
        self.assertEqual(frand["url"], "https://create.secondlife.com/script/lsl-reference/functions/llfrand/")
        self.assertEqual((frand["wiki"], frand["license"]), ("https://wiki.secondlife.com/wiki/LlFrand", "CC BY-SA 3.0"))
        self.assertEqual([b["complete"] for b in frand["blocks"]], [True, False, True, True])
        self.assertEqual([b.get("script") for b in frand["blocks"]], ["llfrand_1", None, "llfrand_3", "llfrand_4"])
        self.assertEqual([b.get("lslint") for b in frand["blocks"]], ["clean", None, "1 error, 2 warnings", "clean"])
        self.assertEqual(frand["blocks"][1]["code"], ie.code_blocks(PAGE)[1])
        say = index["examples"]["llOwnerSay"]
        self.assertEqual((say["wiki"], say["license"]), ("", "CC0 1.0"))
        self.assertEqual(say["notes"], [])
        self.assertEqual(frand["notes"], [])                     # everything after "## Examples" is examples
        self.assertNotIn("from-lsl", json.dumps(index))           # only the reference pages

    def test_written_only_where_the_package_data_is(self):
        with tempfile.TemporaryDirectory() as tmp:
            index = self.index(pathlib.Path(tmp))
            self.assertFalse(ie.write_examples(index, pathlib.Path(tmp) / "missing" / "lsl_examples.json"))
            path = pathlib.Path(tmp) / "lsl_examples.json"
            self.assertTrue(ie.write_examples(index, path))
            self.assertEqual(json.loads(path.read_text(encoding="utf-8")), index)
            self.assertNotIn(b"\r", path.read_bytes())

    def test_refresh_follows_the_expected_files(self):
        with tempfile.TemporaryDirectory() as tmp:
            dest = pathlib.Path(tmp)
            path = dest / "lsl_examples.json"
            ie.write_examples(self.index(dest), path)
            (dest / "llfrand_4.expected").write_text("ERROR:: x\nTOTAL:: Errors: 2  Warnings: 0\n", encoding="utf-8")
            self.assertTrue(ie.refresh_example_status(dest, path))
            blocks = json.loads(path.read_text(encoding="utf-8"))["examples"]["llFrand"]["blocks"]
            self.assertEqual(blocks[3]["lslint"], "2 errors")
            self.assertFalse(ie.refresh_example_status(dest, dest / "absent.json"))


class RefreshExpected(unittest.TestCase):
    def test_follows_the_current_lslint(self):
        with tempfile.TemporaryDirectory() as tmp:
            dest = pathlib.Path(tmp)
            for name in ("a_1", "b_1", "c_1"):
                (dest / (name + ".lsl")).write_text("default{state_entry(){}}\n", encoding="utf-8")
            (dest / "a_1.expected").write_text("old report", encoding="utf-8")
            (dest / ie.SOURCE_TXT).write_text("Scripts: 3 complete scripts (0 fragments left out), 1 with diagnostics"
                                              " in a .expected file\n", encoding="utf-8")
            reports = {"b_1.lsl": " WARN:: (  1,  1): [E20009] x.\nTOTAL:: Errors: 0  Warnings: 1\n",
                       "c_1.lsl": "ERROR:: (  1,  1): [E10019] y.\nTOTAL:: Errors: 1  Warnings: 0\n"}
            with mock.patch.object(ie, "diagnostics",
                                   lambda lslint, path: reports.get(path.name, "TOTAL:: Errors: 0  Warnings: 0\n")):
                self.assertEqual(ie.refresh_expected("lslint", dest), ["b_1", "c_1"])
            self.assertFalse((dest / "a_1.expected").exists())
            self.assertEqual((dest / "c_1.expected").read_text(encoding="utf-8"), reports["c_1.lsl"])
            self.assertIn("left out), 2 with diagnostics", (dest / ie.SOURCE_TXT).read_text(encoding="utf-8"))


@unittest.skipUnless(shutil.which("git"), "git is needed for --from-dir")
class OfflineRun(unittest.TestCase):
    def test_main_from_a_local_checkout(self):
        with tempfile.TemporaryDirectory() as tmp:
            repo = pathlib.Path(tmp) / "create"
            for name, text in pages().items():
                path = repo / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(text, encoding="utf-8")
            git = ["git", "-C", str(repo), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
            subprocess.run(["git", "init", "-q", str(repo)], check=True)
            subprocess.run(git + ["add", "."], check=True)
            subprocess.run(git + ["commit", "-q", "-m", "pages"], check=True)
            sha = subprocess.run(["git", "-C", str(repo), "rev-parse", "HEAD"], check=True,
                                 capture_output=True, text=True).stdout.strip()
            dest = pathlib.Path(tmp) / "out"
            examples = pathlib.Path(tmp) / "data" / "lsl_examples.json"
            examples.parent.mkdir()
            with mock.patch.object(ie, "DEST", dest), mock.patch.object(ie, "EXAMPLES_JSON", examples), \
                    mock.patch.object(ie, "find_lslint", lambda given: "lslint"), \
                    mock.patch.object(ie, "diagnostics", lambda lslint, path: "TOTAL:: Errors: 0  Warnings: 0\n"), \
                    redirect_stdout(io.StringIO()) as out:
                self.assertEqual(ie.main(["--from-dir", str(repo)]), 0)
            self.assertIn("4 scripts, 1 fragments left out", out.getvalue())
            index = json.loads(examples.read_text(encoding="utf-8"))
            self.assertEqual(index["commit"], sha)
            self.assertEqual(sorted(index["examples"]), ["llFrand", "llOwnerSay"])
            self.assertIn("Commit: " + sha, (dest / "SOURCE.txt").read_text(encoding="utf-8"))
            self.assertIn(sha[:12], (dest / "llownersay_1.lsl").read_text(encoding="utf-8"))

    def test_avsitter_from_a_local_checkout(self):
        with tempfile.TemporaryDirectory() as tmp:
            repo = pathlib.Path(tmp) / "AVsitter"
            for name, data in avsitter_repo().items():
                path = repo / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(data)
            git = ["git", "-C", str(repo), "-c", "user.name=t", "-c", "user.email=t@example.invalid",
                   "-c", "core.autocrlf=false"]
            subprocess.run(["git", "init", "-q", str(repo)], check=True)
            subprocess.run(git + ["add", "."], check=True)
            subprocess.run(git + ["commit", "-q", "-m", "scripts"], check=True)
            dest = pathlib.Path(tmp) / "out"
            with mock.patch.object(ie, "AVSITTER_DEST", dest), \
                    mock.patch.object(ie, "find_lslint", lambda given: "lslint"), \
                    mock.patch.object(ie, "diagnostics", lambda lslint, path: "TOTAL:: Errors: 0  Warnings: 0\n"), \
                    redirect_stdout(io.StringIO()) as out:
                self.assertEqual(ie.main(["--source", "avsitter", "--from-dir", str(repo)]), 0)
            self.assertIn("3 scripts", out.getvalue())
            self.assertEqual((dest / "AV-sitA.lsl").read_bytes(), avsitter_repo()["AVsitter2/[AV]sitA.lsl"])
            self.assertTrue((dest / "LICENSE").exists())
            self.assertIn("0 with diagnostics", (dest / "SOURCE.txt").read_text(encoding="utf-8"))

    def test_a_checkout_is_read_from_its_commit(self):
        with tempfile.TemporaryDirectory() as tmp:
            repo = pathlib.Path(tmp) / "r"
            (repo / "sub").mkdir(parents=True)
            (repo / "sub" / "a.lsl").write_bytes(b"one\ntwo\n")
            (repo / "b.lsl").write_bytes(b"\xe2\x84\xa2\n")
            (repo / "c.txt").write_bytes(b"not wanted\n")
            git = ["git", "-C", str(repo), "-c", "user.name=t", "-c", "user.email=t@example.invalid",
                   "-c", "core.autocrlf=false"]
            subprocess.run(["git", "init", "-q", str(repo)], check=True)
            subprocess.run(git + ["add", "."], check=True)
            subprocess.run(git + ["commit", "-q", "-m", "files"], check=True)
            (repo / "sub" / "a.lsl").write_bytes(b"one\r\ntwo\r\nedited\r\n")    # not committed: ignored
            read, names, sha, date = ie.read_checkout(repo, lambda path: path.endswith(".lsl"))
            self.assertEqual(sorted(names), ["b.lsl", "sub/a.lsl"])
            self.assertEqual(read("sub/a.lsl"), b"one\ntwo\n")
            self.assertEqual(read("b.lsl"), b"\xe2\x84\xa2\n")
            self.assertRegex(sha, "^[0-9a-f]{40}$")

    def test_the_commit_date_is_the_utc_day(self):
        with tempfile.TemporaryDirectory() as tmp:
            repo = pathlib.Path(tmp) / "r"
            repo.mkdir()
            (repo / "a.lsl").write_bytes(b"x\n")
            git = ["git", "-C", str(repo), "-c", "user.name=t", "-c", "user.email=t@example.invalid"]
            env = dict(os.environ, GIT_COMMITTER_DATE="2026-10-22T19:24:53-07:00", GIT_AUTHOR_DATE="2026-10-22T19:24:53-07:00")
            subprocess.run(["git", "init", "-q", str(repo)], check=True)
            subprocess.run(git + ["add", "."], check=True)
            subprocess.run(git + ["commit", "-q", "-m", "late in Pacific time"], check=True, env=env)
            read, names, sha, date = ie.read_checkout(repo, lambda path: True)
            self.assertEqual(date, "2026-10-23")            # 02:24:53 UTC, as the GitHub API says

    def test_no_lslint_no_write(self):
        with mock.patch.object(ie, "find_lslint", lambda given: None):
            with self.assertRaises(SystemExit):
                ie.main(["--from-dir", "."])


if __name__ == "__main__":
    unittest.main()
