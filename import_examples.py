#!/usr/bin/env python3
"""Import the LSL examples of the Second Life wiki into the test corpus (scripts/wiki_examples/).

Linden Lab publishes its LSL reference, the examples of the Second Life wiki
included, in https://github.com/secondlife/create (the source of
create.secondlife.com). This script takes every complete script (a code block
with a `default` state) out of the reference pages of one commit and writes it,
unchanged, below a header that names its page, its wiki page, the copyright
notice and the license. Fragments (a lone function or statement) are left out:
they would need a wrapper and would no longer be the published code.

It also runs lslint on every script it writes. A script with diagnostics gets
a <name>.expected file holding them, which test.sh compares with a new run; a
clean script is checked with -A like the rest of the corpus. Review the
.expected files in the diff: they are what lslint says today, not a verdict.

Usage:
    python import_examples.py                 # the commit pinned in scripts/wiki_examples/SOURCE.txt
    python import_examples.py --ref main      # move to another ref of secondlife/create
    python import_examples.py --from-dir PATH # a local git checkout of secondlife/create (offline)
    python import_examples.py --lslint PATH   # the lslint binary (default: the one built in this folder)
    python import_examples.py --refresh-expected   # only rewrite the .expected files, after a change to lslint

Every .lsl and .expected file of scripts/wiki_examples/ is rewritten or
removed; README.md stays. Nothing is written when the source cannot be read,
lslint is missing, or two scripts would get the same name.

Exit status: 0 written, anything else a failure before anything was written.
Requires Python 3.8+, standard library only.
"""

import argparse
import io
import json
import os
import pathlib
import re
import subprocess
import sys
import tarfile
import urllib.parse

from update_builtins import fetch

REPO = "secondlife/create"
ROOT = pathlib.Path(__file__).resolve().parent
DEST = ROOT / "scripts" / "wiki_examples"
SOURCE_TXT = "SOURCE.txt"
PAGES = "src/content/docs/script/lsl-reference"
KINDS = ("functions", "events", "constants")
SITE = "https://create.secondlife.com/script/lsl-reference/"
WIKI = "https://wiki.secondlife.com/wiki/"
CC_BY_SA = "https://creativecommons.org/licenses/by-sa/3.0/"
CC0 = "https://creativecommons.org/publicdomain/zero/1.0/"
LSLINT_FLAGS = ["-m", "-s", "-#"]           # the flags test.sh uses for a script with a .expected file
MAX_TARBALL = 50000000
PREFIX = {"functions": "", "events": "event_", "constants": "const_"}

_FENCE = re.compile(r"^([ \t]*)(`{3,}|~{3,})[ \t]*([A-Za-z0-9_+-]*)[^\n]*$")
_DEFAULT_STATE = re.compile(r"^[ \t]*default[ \t]*(\{|$)", re.M)
_TITLE = re.compile(r"^title:[ \t]*['\"]?(.+?)['\"]?[ \t]*$", re.M)
_SHA = re.compile(r"[0-9a-f]{40}")
_DIAGNOSTIC = re.compile(r"^ *(ERROR|WARN)::", re.M)      # a clean run prints only the TOTAL line


def _write(path, text):
    """UTF-8 with LF line endings on every platform."""
    with open(str(path), "w", encoding="utf-8", newline="\n") as handle:
        handle.write(text)


def code_blocks(text, language="lsl"):
    """The bodies of the fenced code blocks of a Markdown/MDX text in the given language, in order.

    A fence may be indented (inside a list item): that indentation is removed from the lines of the body,
    as CommonMark does. The closing fence uses the same character, at least as many of them, nothing after."""
    blocks = []
    lines = text.split("\n")
    i = 0
    while i < len(lines):
        m = _FENCE.match(lines[i])
        if not m:
            i += 1
            continue
        indent, fence, lang = len(m.group(1).expandtabs()), m.group(2), m.group(3).lower()
        body = []
        i += 1
        while i < len(lines):
            close = lines[i].strip()
            if close and close[0] == fence[0] and len(close) >= len(fence) and close == close[0] * len(close):
                break
            line = lines[i]
            strip = 0
            while strip < len(line) and strip < indent and line[strip] == " ":
                strip += 1
            body.append(line[strip:])
            i += 1
        i += 1
        if lang == language:
            blocks.append("\n".join(body) + "\n")
    return blocks


def is_complete(code):
    """A complete script has a default state (fragments are a function or a few statements)."""
    return _DEFAULT_STATE.search(code) is not None


def page_title(text, fallback):
    m = _TITLE.search(text.split("\n---", 1)[0] if text.startswith("---") else "")
    return m.group(1).strip() if m else fallback


def wiki_page(title):
    """The wiki page of a reference page: MediaWiki capitalizes the first letter (llFrand -> LlFrand)."""
    name = title.replace(" ", "_")
    return name[:1].upper() + name[1:]


def header(entry, sha, year):
    lines = [
        "// Second Life wiki example %d of %d on the page %s, as published by Linden Lab:" % (
            entry["number"], entry["count"], entry["title"]),
        "//   %s%s/%s/" % (SITE, entry["kind"], entry["slug"]),
    ]
    if entry["wiki"]:
        lines += [
            "// Content adapted from the Second Life Wiki, %s%s" % (WIKI, wiki_page(entry["title"])),
            "// Copyright 2007-%s Linden Research, Inc. Licensed under CC BY-SA 3.0," % year,
            "// %s" % CC_BY_SA,
        ]
    else:
        lines += ["// Dedicated to the public domain by Linden Lab under CC0 1.0, %s" % CC0]
    lines += [
        "// Imported by import_examples.py from %s %s, %s;" % (REPO, sha[:12], entry["path"]),
        "// the code below this header is unchanged. Do not edit: run import_examples.py again.",
        "",
    ]
    return "\n".join(lines) + "\n"


def collect(read, names):
    """Every complete script of the reference pages. read(path) returns a page's text; names lists the paths."""
    entries = []
    fragments = 0
    for kind in KINDS:
        folder = "%s/%s/" % (PAGES, kind)
        for path in sorted(n for n in names if n.startswith(folder) and n.endswith(".mdx") and "/" not in n[len(folder):]):
            text = read(path)
            slug = path[len(folder):-4]
            blocks = code_blocks(text)
            for number, code in enumerate(blocks, 1):
                if not is_complete(code):
                    fragments += 1
                    continue
                entries.append({
                    "kind": kind, "slug": slug, "path": path, "number": number, "count": len(blocks),
                    "title": page_title(text, slug), "wiki": "<WikiAttribution" in text, "code": code,
                    "name": "%s%s_%d" % (PREFIX[kind], slug, number),
                })
    seen = {}
    for entry in entries:
        key = entry["name"].lower()                 # case-insensitive file systems (Windows, macOS)
        if key in seen:
            raise ValueError("two scripts would be named %s: %s and %s" % (entry["name"], seen[key], entry["path"]))
        if not re.fullmatch(r"[a-z0-9_]+", entry["name"]):
            raise ValueError("unexpected page name: %s" % entry["path"])
        seen[key] = entry["path"]
    return entries, fragments


def read_checkout(folder):
    """Pages, commit and commit date of a local git checkout."""
    folder = pathlib.Path(folder)
    run = lambda *args: subprocess.run(["git", "-C", str(folder)] + list(args), check=True,
                                       capture_output=True, text=True).stdout.strip()
    sha = run("rev-parse", "HEAD")
    date = run("log", "-1", "--format=%cI")[:10]
    names = [p.relative_to(folder).as_posix() for p in (folder / PAGES).rglob("*.mdx")]
    read = lambda path: (folder / path).read_text(encoding="utf-8")
    return read, names, sha, date


def read_tarball(data):
    """Pages of a GitHub tarball (top folder <repo>-<sha>/), read in memory: nothing is extracted to disk."""
    pages = {}
    with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as tar:
        for member in tar:
            parts = member.name.split("/", 1)
            if len(parts) == 2 and member.isfile() and parts[1].startswith(PAGES + "/") and parts[1].endswith(".mdx"):
                pages[parts[1]] = tar.extractfile(member).read().decode("utf-8")
    return pages.__getitem__, list(pages)


def download(ref):
    """Commit, date and pages of a ref of secondlife/create, from the GitHub API and the commit's tarball."""
    commit = json.loads(fetch("https://api.github.com/repos/%s/commits/%s" % (REPO, urllib.parse.quote(ref, safe="/"))))
    sha = commit["sha"]
    if not _SHA.fullmatch(sha):
        raise ValueError("unexpected commit sha from the GitHub API: %r" % sha)
    date = commit["commit"]["committer"]["date"][:10]
    data = fetch("https://codeload.github.com/%s/tar.gz/%s" % (REPO, sha), MAX_TARBALL)
    read, names = read_tarball(data)
    return read, names, sha, date


def pinned_commit(dest):
    path = dest / SOURCE_TXT
    if path.exists():
        m = re.search(r"^Commit: ([0-9a-f]{40})$", path.read_text(encoding="utf-8"), re.M)
        if m:
            return m.group(1)
    return None


def find_lslint(given):
    candidates = [given] if given else [str(ROOT / "lslint.exe"), str(ROOT / "lslint")]
    for path in candidates:
        if path and os.path.isfile(path):
            return path
    return None


def diagnostics(lslint, path):
    """lslint's report on one file, as test.sh records it (no carriage returns)."""
    proc = subprocess.run([lslint] + LSLINT_FLAGS + [str(path)], capture_output=True, text=True, timeout=60)
    return (proc.stdout + proc.stderr).replace("\r", "")


def record(lslint, lsl):
    """Write or remove the .expected file of one script; True when the script has diagnostics."""
    expected = lsl.with_suffix(".expected")
    report = diagnostics(lslint, lsl)
    if _DIAGNOSTIC.search(report):
        _write(expected, report)
        return True
    if expected.exists():
        expected.unlink()
    return False


def refresh_expected(lslint, dest):
    """Run lslint again on the scripts already imported: the .expected files follow the current lslint."""
    noisy = [lsl.stem for lsl in sorted(dest.glob("*.lsl")) if record(lslint, lsl)]
    path = dest / SOURCE_TXT
    if path.exists():
        text = re.sub(r"left out\), \d+ with diagnostics", "left out), %d with diagnostics" % len(noisy),
                      path.read_text(encoding="utf-8"))
        _write(path, text)
    return noisy


def write_all(entries, fragments, sha, date, lslint, dest):
    dest.mkdir(parents=True, exist_ok=True)
    keep = set()
    noisy = []
    for entry in entries:
        lsl = dest / (entry["name"] + ".lsl")
        _write(lsl, header(entry, sha, date[:4]) + entry["code"])
        keep.add(lsl.name)
        if record(lslint, lsl):
            keep.add(entry["name"] + ".expected")
            noisy.append(entry["name"])
    removed = []
    for old in sorted(dest.iterdir()):
        if old.suffix in (".lsl", ".expected") and old.name not in keep:
            old.unlink()
            removed.append(old.name)
    licenses = sorted(set("CC BY-SA 3.0" if e["wiki"] else "CC0 1.0" for e in entries))
    _write(dest / SOURCE_TXT, (
        "Source: https://github.com/%s\n"
        "Commit: %s\n"
        "Date: %s\n"
        "Pages: %s/{%s}/*.mdx\n"
        "Scripts: %d complete scripts (%d fragments left out), %d with diagnostics in a .expected file\n"
        "Licenses: %s\n" % (REPO, sha, date, PAGES, ",".join(KINDS), len(entries), fragments, len(noisy),
                            ", ".join(licenses))))
    return noisy, removed


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    src = ap.add_mutually_exclusive_group()
    src.add_argument("--ref", help="git ref of %s to import (default: the commit pinned in %s)" % (REPO, SOURCE_TXT))
    src.add_argument("--from-dir", help="a local git checkout of %s instead of downloading" % REPO)
    src.add_argument("--refresh-expected", action="store_true",
                     help="keep the scripts, only run lslint again and rewrite the .expected files (offline)")
    ap.add_argument("--lslint", help="the lslint binary (default: lslint or lslint.exe in this folder)")
    args = ap.parse_args(argv)

    lslint = find_lslint(args.lslint)
    if lslint is None:
        sys.exit("lslint not found: build it first (make, or build_win64.cmd) or pass --lslint")
    if args.refresh_expected:
        noisy = refresh_expected(lslint, DEST)
        print("with diagnostics (review their .expected file): %s" % (", ".join(noisy) or "none"))
        return 0
    if args.from_dir:
        read, names, sha, date = read_checkout(args.from_dir)
    else:
        ref = args.ref or pinned_commit(DEST)
        if ref is None:
            sys.exit("no commit pinned in %s: pass --ref or --from-dir" % (DEST / SOURCE_TXT))
        read, names, sha, date = download(ref)
    entries, fragments = collect(read, names)
    if not entries:
        sys.exit("no complete script found under %s: has the layout of %s changed?" % (PAGES, REPO))
    noisy, removed = write_all(entries, fragments, sha, date, lslint, DEST)
    print("%s %s (%s): %d scripts, %d fragments left out" % (REPO, sha[:12], date, len(entries), fragments))
    print("with diagnostics (review their .expected file): %s" % (", ".join(noisy) or "none"))
    if removed:
        print("removed: %s" % ", ".join(removed))
    return 0


if __name__ == "__main__":
    sys.exit(main())
