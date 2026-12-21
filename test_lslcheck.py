#!/usr/bin/env python3
"""Unit tests for lslcheck.py. Run with: python -m unittest -v test_lslcheck

The integration test needs a built lslint binary next to lslcheck.py and is
skipped otherwise.
"""

import io
import json
import os
import sys
import tempfile
import time
import unittest
from contextlib import redirect_stderr, redirect_stdout
from unittest import mock

import lslcheck

HERE = os.path.dirname(os.path.abspath(__file__))
BINARY = os.path.join(HERE, lslcheck.BINARY)


class ParseOutputTest(unittest.TestCase):
    def test_messages_with_codes_ranges_and_total(self):
        text = (
            "ERROR:: ( 12,  5)-( 12, 20): [E10026] Not all code paths return a value.\n"
            " WARN:: ( 22,  9): [E20009] variable `x' declared but never used.\n"
            "TOTAL:: Errors: 1  Warnings: 1\n"
        )
        messages, errors, warnings = lslcheck.parse_output(text)
        self.assertEqual((errors, warnings), (1, 1))
        self.assertEqual(len(messages), 2)
        first = messages[0]
        self.assertEqual((first["level"], first["line"], first["col"], first["end_line"], first["end_col"]), ("ERROR", 12, 5, 12, 20))
        self.assertEqual(first["code"], "E10026")
        self.assertEqual(messages[1]["message"], "variable `x' declared but never used.")

    def test_message_without_location_and_continuation(self):
        text = (
            " WARN:: (  3,  1): [E20017] No default label in switch statement.\n"
            "      See: https://example.invalid/FIRE-17710\n"
            "ERROR:: Assertion failed: error 10033 on line 41.\n"
            "TOTAL:: Errors: 1  Warnings: 1\n"
        )
        messages, errors, warnings = lslcheck.parse_output(text)
        self.assertEqual(len(messages), 2)
        self.assertIn("See: https://example.invalid/FIRE-17710", messages[0]["message"])
        self.assertIsNone(messages[1]["line"])
        self.assertEqual(messages[1]["message"], "Assertion failed: error 10033 on line 41.")

    def test_counts_without_total_line(self):
        text = "ERROR:: (  1,  1): [E10001] bad\nERROR:: (  2,  1): [E10001] bad\n WARN:: (  3,  1): meh\n"
        _, errors, warnings = lslcheck.parse_output(text)
        self.assertEqual((errors, warnings), (2, 1))

    def test_empty_output(self):
        self.assertEqual(lslcheck.parse_output(""), ([], 0, 0))


class FormatTextTest(unittest.TestCase):
    def test_gcc_style_lines(self):
        result = {"path": "a.lsl", "messages": [
            {"level": "ERROR", "line": 3, "col": 7, "end_line": None, "end_col": None, "code": "E10033", "message": "break outside switch"},
            {"level": "WARN", "line": None, "col": None, "end_line": None, "end_col": None, "code": None, "message": "no location"},
        ]}
        self.assertEqual(lslcheck.format_text(result), [
            "a.lsl:3:7: error: [E10033] break outside switch",
            "a.lsl: warning: no location",
        ])


class PlatformTest(unittest.TestCase):
    def test_asset_suffix_is_known_or_none(self):
        suffix = lslcheck.platform_asset()
        self.assertIn(suffix, (None, "win64", "linux64", "macos-arm64", "macos-x64"))

    def test_cache_dir_is_absolute(self):
        self.assertTrue(os.path.isabs(lslcheck.cache_dir()))


class FindBinaryTest(unittest.TestCase):
    def test_explicit_path_wins(self):
        self.assertEqual(lslcheck.find_lslint(__file__, False, lambda _: None), __file__)

    def test_missing_without_download_returns_none(self):
        env = os.environ.get("LSLINT")
        os.environ["LSLINT"] = os.path.join(HERE, "does-not-exist")
        try:
            if os.path.isfile(BINARY) or lslcheck.shutil.which("lslint") or lslcheck.cached_binary():
                self.skipTest("a binary is available, lookup would succeed")
            self.assertIsNone(lslcheck.find_lslint(None, False, lambda _: None))
        finally:
            if env is None:
                del os.environ["LSLINT"]
            else:
                os.environ["LSLINT"] = env


class CacheRefreshTest(unittest.TestCase):
    """A cached binary follows the latest release, looked up at most once a day (#43)."""

    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.cache = tmp.name
        patcher = mock.patch.object(lslcheck, "cache_dir", return_value=self.cache)
        patcher.start()
        self.addCleanup(patcher.stop)
        os.makedirs(os.path.join(self.cache, "v1.3.0"))
        self.cached = os.path.join(self.cache, "v1.3.0", lslcheck.BINARY)
        open(self.cached, "wb").close()
        self.stamp = os.path.join(self.cache, ".last-check")

    def stamp_at(self, when):
        open(self.stamp, "w").close()
        os.utime(self.stamp, (when, when))

    def refresh(self, release, downloaded=None):
        with mock.patch.object(lslcheck, "latest_release", return_value=release) as latest, \
                mock.patch.object(lslcheck, "download_binary", return_value=downloaded) as download:
            found = lslcheck.refresh_cached(self.cached, lambda _: None)
        return found, latest, download

    def test_a_recent_look_stays_offline(self):
        self.stamp_at(time.time() - 60)
        found, latest, _ = self.refresh({"tag_name": "v1.3.1"})
        self.assertEqual(found, self.cached)
        latest.assert_not_called()

    def test_an_old_or_future_look_looks_again(self):
        for when in (time.time() - lslcheck.CHECK_EVERY - 60, time.time() + 3600):
            self.stamp_at(when)
            _, latest, _ = self.refresh({"tag_name": "v1.3.0"})
            latest.assert_called_once()
            self.assertLess(abs(time.time() - os.path.getmtime(self.stamp)), 60)

    def test_same_release_keeps_the_cached_binary(self):
        found, _, download = self.refresh({"tag_name": "v1.3.0"})
        self.assertEqual(found, self.cached)
        download.assert_not_called()
        self.assertTrue(os.path.isfile(self.stamp))

    def test_another_latest_release_is_downloaded(self):
        release, new = {"tag_name": "v1.3.1"}, os.path.join(self.cache, "v1.3.1", lslcheck.BINARY)
        found, _, download = self.refresh(release, downloaded=new)
        self.assertEqual(found, new)
        download.assert_called_once_with(mock.ANY, release)

    def test_offline_or_a_failed_download_keeps_the_cached_binary(self):
        for release in (None, {"tag_name": "v1.3.1"}):
            if os.path.exists(self.stamp):
                os.remove(self.stamp)
            found, _, _ = self.refresh(release, downloaded=None)
            self.assertEqual(found, self.cached)
            self.assertTrue(os.path.isfile(self.stamp))

    def test_a_failed_install_keeps_the_cached_binary(self):
        with mock.patch.object(lslcheck, "latest_release", return_value={"tag_name": "v1.3.1"}), \
                mock.patch.object(lslcheck, "download_binary", side_effect=PermissionError("read-only")):
            self.assertEqual(lslcheck.refresh_cached(self.cached, lambda _: None), self.cached)

    def test_a_cache_that_cannot_be_written_stays_offline(self):
        os.makedirs(self.stamp)    # the stamp cannot be opened for writing
        old = time.time() - lslcheck.CHECK_EVERY - 60
        os.utime(self.stamp, (old, old))
        found, latest, _ = self.refresh({"tag_name": "v1.3.1"})
        self.assertEqual(found, self.cached)
        latest.assert_not_called()

    def test_tags_that_are_not_plain_directory_names_are_refused(self):
        for tag in (".", ".last-check", "..", "a/b", "v1..2"):
            logs = []
            with mock.patch.object(lslcheck, "platform_asset", return_value="win64"):
                release = {"tag_name": tag, "assets": [
                    {"name": "lslint_x_win64.zip", "browser_download_url": "u"},
                    {"name": "SHA256SUMS.txt", "browser_download_url": "u"}]}
                self.assertIsNone(lslcheck.download_binary(logs.append, release))
            self.assertEqual(logs, ["release tag %r is not a safe directory name" % tag])

    def test_download_uses_the_release_it_is_given(self):
        logs = []
        with mock.patch.object(lslcheck, "latest_release") as latest, \
                mock.patch.object(lslcheck, "platform_asset", return_value="win64"):
            self.assertIsNone(lslcheck.download_binary(logs.append, {"tag_name": "v9.9.9", "assets": []}))
        latest.assert_not_called()
        self.assertEqual(logs, ["release v9.9.9 has no asset for win64"])

    def test_find_lslint_checks_the_cache_only_when_downloads_are_allowed(self):
        with mock.patch.object(lslcheck, "HERE", self.cache), \
                mock.patch.object(lslcheck.shutil, "which", return_value=None), \
                mock.patch.dict(os.environ, {"LSLINT": ""}), \
                mock.patch.object(lslcheck, "refresh_cached", return_value="refreshed") as refresh:
            self.assertEqual(lslcheck.find_lslint(None, False, lambda _: None), self.cached)
            refresh.assert_not_called()
            self.assertEqual(lslcheck.find_lslint(None, True, lambda _: None), "refreshed")


DOC_FIXTURE = {
    "source": "fixture",
    "functions": {
        "llListen": {"return": "integer", "sleep": 0.0, "energy": 10.0,
                     "tooltip": "Sets a callback for msg on channel from name and id.",
                     "args": [["channel", "integer", "Channel to listen on."], ["name", "string", ""],
                              ["id", "key", ""], ["msg", "string", ""]]},
        "llSleep": {"return": "void", "sleep": 0.0, "energy": 0.0,
                    "tooltip": "Puts the script to sleep for sec seconds.", "args": [["sec", "float", "Seconds to pause."]]},
    },
    "events": {
        "listen": {"tooltip": "Triggered by chat on a channel the script listens to.",
                   "args": [["channel", "integer", ""], ["name", "string", ""], ["id", "key", ""], ["msg", "string", ""]]},
        "changed": {"tooltip": "Triggered when something about the object changes.", "args": [["changes", "integer", ""]]},
    },
    "constants": {
        "CHANGED_INVENTORY": {"type": "integer", "value": "0x1", "tooltip": "The inventory changed."},
        "CHANGED_REGION_START": {"type": "integer", "value": "0x400", "tooltip": "The region restarted."},
        "ATTACH_RPEC": {"type": "integer", "value": "29", "tooltip": "Attachment point for the avatar's left pectoral.",
                        "deprecated": True, "use": "ATTACH_LEFT_PEC"},    # the real quirk: RPEC is the left one
    },
}


class DocTest(unittest.TestCase):
    """--doc needs no binary. The tests read DOC_FIXTURE, so an upstream tooltip rewrite cannot turn them red."""

    @classmethod
    def setUpClass(cls):
        cls.folder = tempfile.TemporaryDirectory()
        cls.fixture = os.path.join(cls.folder.name, "lsl_doc.json")
        with open(cls.fixture, "w", encoding="utf-8") as handle:
            json.dump(DOC_FIXTURE, handle)

    @classmethod
    def tearDownClass(cls):
        cls.folder.cleanup()

    def setUp(self):
        patcher = mock.patch.object(lslcheck, "doc_file", lambda: self.fixture)
        patcher.start()
        self.addCleanup(patcher.stop)
        patcher = mock.patch.object(lslcheck, "examples_file", lambda: None)     # no examples: see DocExamplesTest
        patcher.start()
        self.addCleanup(patcher.stop)

    def run_doc(self, *argv):
        out = io.StringIO()
        with redirect_stdout(out):
            code = lslcheck.main(["--doc"] + list(argv))
        return code, out.getvalue()

    def test_exact_function(self):
        code, out = self.run_doc("llListen")
        self.assertEqual(code, 0, out)
        self.assertTrue(out.startswith("integer llListen(integer channel, string name, key id, string msg)"), out)
        self.assertIn("channel:", out)
        self.assertIn("wiki.secondlife.com/wiki/LlListen", out)

    def test_event_constant_and_prefix(self):
        code, out = self.run_doc("listen", "CHANGED_INVENTORY", "CHANGED_")
        self.assertEqual(code, 0, out)
        self.assertIn("event listen(integer channel", out)
        self.assertIn("integer CHANGED_INVENTORY = 0x1", out)
        self.assertIn("CHANGED_: ", out)
        self.assertIn("CHANGED_REGION_START", out)

    def test_a_word_that_is_an_event_also_lists_the_constants(self):
        code, out = self.run_doc("CHANGED")
        self.assertEqual(code, 0, out)
        self.assertTrue(out.startswith("event changed(integer "), out)
        self.assertIn("CHANGED_INVENTORY", out)

    def test_doc_mixed_with_paths_is_a_usage_error(self):
        for argv in (["--doc", "llSay", "script.lsl"], ["script.lsl", "--doc", "llSay"]):
            with self.assertRaises(SystemExit):
                with redirect_stdout(io.StringIO()), redirect_stderr(io.StringIO()):
                    lslcheck.main(argv)

    def test_unknown_name_fails(self):
        code, out = self.run_doc("llNoSuchThing")
        self.assertEqual(code, 1)
        self.assertIn("no function, event or constant", out)

    def test_json(self):
        out = io.StringIO()
        with redirect_stdout(out):
            code = lslcheck.main(["--json", "--doc", "llSleep"])
        report = json.loads(out.getvalue())
        self.assertEqual(code, 0)
        hit = report["results"][0]["matches"][0]
        self.assertEqual(hit["kind"], "function")
        self.assertEqual(hit["args"][0][:2], ["sec", "float"])
        self.assertIn("sleep", hit["tooltip"].lower())

    def test_no_paths_and_no_doc_is_a_usage_error(self):
        with self.assertRaises(SystemExit):
            with redirect_stdout(io.StringIO()):
                lslcheck.main([])

    def test_deprecated_constant_names_its_replacement(self):
        code, out = self.run_doc("ATTACH_RPEC")
        self.assertEqual(code, 0, out)
        self.assertIn("deprecated, use ATTACH_LEFT_PEC", out)


EXAMPLES_FIXTURE = {
    "source": "fixture", "commit": "0" * 40, "date": "2026-10-22", "copyright": "2007-2026 Linden Research, Inc.",
    "attribution": "fixture attribution",
    "examples": {
        "llListen": {"url": "https://create.secondlife.com/script/lsl-reference/functions/lllisten/",
                     "wiki": "https://wiki.secondlife.com/wiki/LlListen", "license": "CC BY-SA 3.0",
                     "blocks": [{"code": "default { state_entry() { llListen(0, \"\", NULL_KEY, \"\"); } }\n",
                                 "complete": True, "script": "lllisten_1", "lslint": "clean"},
                                {"code": "llListen(5, \"\", llGetOwner(), \"\");\n", "complete": False},
                                {"code": "default { touch_start() { } }\n", "complete": True, "script": "lllisten_3",
                                 "lslint": "1 error"}],
                     "notes": [{"heading": "Details", "text": "- Listens are released on a state change."},
                               {"heading": "Caveats", "text": "- At most 65 listens per script.\x1b[2J"}]},
        "llSleep": {"url": "https://create.secondlife.com/script/lsl-reference/functions/llsleep/", "wiki": "",
                    "license": "CC0 1.0", "blocks": [{"code": "llSleep(1.0);\x1b[31m\n", "complete": False}]},
    },
}


class DocExamplesTest(DocTest):
    """--doc with lsl_examples.json: the hint on the card, --examples in text and JSON, a missing file."""

    @classmethod
    def setUpClass(cls):
        DocTest.setUpClass()
        cls.examples = os.path.join(cls.folder.name, "lsl_examples.json")
        with open(cls.examples, "w", encoding="utf-8") as handle:
            json.dump(EXAMPLES_FIXTURE, handle)

    def setUp(self):
        DocTest.setUp(self)
        patcher = mock.patch.object(lslcheck, "examples_file", lambda: self.examples)
        patcher.start()
        self.addCleanup(patcher.stop)

    def test_the_card_says_how_many_examples(self):
        code, out = self.run_doc("llListen")
        self.assertEqual(code, 0, out)
        self.assertIn("official page: 3 examples, caveats and notes: lslcheck --doc llListen --examples --notes", out)
        self.assertNotIn("--- example", out)
        code, out = self.run_doc("listen")                     # nothing for the event: no hint
        self.assertNotIn("official page", out)
        code, out = self.run_doc("llSleep")
        self.assertIn("official page: 1 example: lslcheck --doc llSleep --examples", out)

    def test_examples_follow_the_card(self):
        code, out = self.run_doc("llListen", "--examples")
        self.assertEqual(code, 0, out)
        card, _, examples = out.partition("Examples of llListen: https://create.secondlife.com/")
        self.assertTrue(card.startswith("integer llListen("))
        self.assertIn("Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlListen, "
                      "copyright 2007-2026 Linden Research, Inc., CC BY-SA 3.0", examples)
        self.assertIn("--- example 1 of 3: complete script, lslint: clean\ndefault { state_entry()", examples)
        self.assertIn("--- example 2 of 3: fragment\nllListen(5,", examples)
        self.assertIn("--- example 3 of 3: complete script, lslint: 1 error", examples)

    def test_cc0_page_and_control_characters(self):
        code, out = self.run_doc("llSleep", "--examples")
        self.assertIn("Linden Lab, dedicated to the public domain under CC0 1.0", out)
        self.assertNotIn("\x1b", out)

    def test_json_carries_the_examples_when_asked(self):
        code, out = self.run_doc("llListen", "--json")
        self.assertNotIn("examples", json.loads(out)["results"][0]["matches"][0])
        code, out = self.run_doc("llListen", "--examples", "--json")
        report = json.loads(out)
        self.assertEqual(len(report["results"][0]["matches"][0]["examples"]["blocks"]), 3)
        self.assertEqual(report["examples_source"]["commit"], "0" * 40)

    def test_notes_follow_the_card(self):
        code, out = self.run_doc("llListen", "--notes")
        self.assertEqual(code, 0, out)
        card, _, notes = out.partition("Notes of llListen: https://create.secondlife.com/")
        self.assertTrue(card.startswith("integer llListen("))
        self.assertIn("CC BY-SA 3.0", notes)
        self.assertIn("--- Details\n- Listens are released on a state change.\n--- Caveats\n- At most 65", notes)
        self.assertNotIn("\x1b", out)
        self.assertNotIn("--- example", out)
        self.assertNotIn("official page", out)

    def test_notes_and_examples_together(self):
        code, out = self.run_doc("llListen", "--notes", "--examples")
        self.assertLess(out.index("Notes of llListen"), out.index("Examples of llListen"))

    def test_json_carries_the_notes_when_asked(self):
        code, out = self.run_doc("llListen", "--notes", "--json")
        match = json.loads(out)["results"][0]["matches"][0]
        self.assertEqual([s["heading"] for s in match["notes"]["sections"]], ["Details", "Caveats"])
        self.assertNotIn("examples", match)
        code, out = self.run_doc("llListen", "--examples", "--json")
        match = json.loads(out)["results"][0]["matches"][0]
        self.assertNotIn("notes", match["examples"])
        self.assertNotIn("notes", match)

    def test_a_missing_examples_file_is_a_note(self):
        err = io.StringIO()
        with mock.patch.object(lslcheck, "examples_file", lambda: None), redirect_stderr(err):
            code, out = self.run_doc("llListen", "--examples")
        self.assertEqual(code, 0, out)
        self.assertTrue(out.startswith("integer llListen("))
        self.assertIn("lsl_examples.json not found", err.getvalue())

    def test_examples_without_doc_is_a_usage_error(self):
        with self.assertRaises(SystemExit), redirect_stdout(io.StringIO()), redirect_stderr(io.StringIO()):
            lslcheck.main(["--examples", "script.lsl"])
        with self.assertRaises(SystemExit), redirect_stdout(io.StringIO()), redirect_stderr(io.StringIO()):
            lslcheck.main(["--notes", "script.lsl"])


@unittest.skipUnless(os.path.isfile(BINARY), "lslint binary not built")
class IntegrationTest(unittest.TestCase):
    def run_main(self, *argv):
        out = io.StringIO()
        with redirect_stdout(out):
            code = lslcheck.main(["--lslint", BINARY, "--no-download"] + list(argv))
        return code, out.getvalue()

    def test_clean_script_exits_zero(self):
        code, out = self.run_main(os.path.join(HERE, "scripts", "test1.lsl"))
        self.assertEqual(code, 0, out)
        self.assertTrue(out.strip().endswith("0 error(s), 0 warning(s)"), out)

    def test_side_effects_corpus_reports_w20024(self):
        code, out = self.run_main("--strict", os.path.join(HERE, "scripts", "side_effects", "logical_ops.lsl"))
        # the $[E20024] markers in the corpus suppress the expected warnings (-a is on by default)
        self.assertEqual(code, 0, out)

    def test_sibling_writes_corpus_is_clean_under_strict(self):
        # every W20025 of siblings.lsl is marked, so -s under --strict reports nothing unmarked
        code, out = self.run_main("--strict", os.path.join(HERE, "scripts", "side_effects", "siblings.lsl"))
        self.assertEqual(code, 0, out)

    def test_missing_events_corpus_is_clean_under_strict(self):
        # every W20026 / W20027 of the corpus is marked, so -e under --strict reports nothing unmarked
        for name in ("per_state.lsl", "script_wide.lsl"):
            code, out = self.run_main("--strict", os.path.join(HERE, "scripts", "missing_events", name))
            self.assertEqual(code, 0, out)

    def test_missing_events_can_be_turned_off(self):
        code, out = self.run_main("--json", "--no-missing-events", os.path.join(HERE, "scripts", "test1.lsl"))
        self.assertNotIn("-e", json.loads(out)["flags"])

    def test_json_report_shape(self):
        code, out = self.run_main("--json", os.path.join(HERE, "scripts", "test1.lsl"))
        report = json.loads(out)
        self.assertEqual(code, 0)
        self.assertTrue(report["ok"])
        self.assertEqual(report["total"]["files"], 1)
        self.assertIn("-s", report["flags"])
        self.assertIn("-e", report["flags"])
        self.assertEqual(report["files"][0]["errors"], 0)

    def test_directory_scan_and_missing_path(self):
        code, out = self.run_main("-q", os.path.join(HERE, "scripts", "uep"))
        self.assertIn("file(s)", out)
        code, _ = self.run_main(os.path.join(HERE, "no-such-dir"))
        self.assertEqual(code, 2)


if __name__ == "__main__":
    unittest.main()
