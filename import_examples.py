#!/usr/bin/env python3
"""Import third-party LSL code into the test corpus: the Second Life wiki examples and AVsitter.

Two sources, each in its own folder of scripts/ with its own license:

wiki (scripts/wiki_examples/, the default)
    Linden Lab publishes its LSL reference, the examples of the Second Life
    wiki included, in https://github.com/secondlife/create (the source of
    create.secondlife.com). Every complete script (a code block with a
    `default` state) of the reference pages of one commit is written,
    unchanged, below a header that names its page, its wiki page, the
    copyright notice and the license. Fragments (a lone function or
    statement) are left out: they would need a wrapper and would no longer
    be the published code.

avsitter (scripts/avsitter/)
    https://github.com/AVsitter/AVsitter, a large open-source product under
    the Mozilla Public License 2.0. Every .lsl file of one commit is copied
    byte for byte (its MPL notice is already at the top), under a flat name
    ([AV]sitA.lsl becomes AV-sitA.lsl, AVsitter 1 files get an AVsitter1-
    prefix); SOURCE.txt lists each file's SHA-256 and path upstream, and the
    MPL text is copied as LICENSE.

lslint runs on every script written. A script with diagnostics gets a
<name>.expected file holding them, which test.sh compares with a new run; a
clean script is checked with -A like the rest of the corpus. Review the
.expected files in the diff: they are what lslint says today, not a verdict.

Usage:
    python import_examples.py                     # wiki, the commit pinned in its SOURCE.txt
    python import_examples.py --source avsitter   # AVsitter, the commit pinned in its SOURCE.txt
    python import_examples.py --ref main          # move a source to another ref
    python import_examples.py --from-dir PATH     # a local git checkout of the source (offline)
    python import_examples.py --lslint PATH       # the lslint binary (default: the one built in this folder)
    python import_examples.py --refresh-expected  # every source, or the one given: only rewrite the .expected files

Every .lsl and .expected file of the source's folder is rewritten or removed;
README.md stays. The wiki source also writes lsltest/data/lsl_examples.json:
every LSL block of every page, fragments included, with its page and, for a
complete script, what lslint says about it, and the introduction, caveats and
notes of each page as plain text; `lslcheck --doc NAME --examples` and
`--notes` print them. Nothing is written when the source cannot be read, lslint is
missing, or two scripts would get the same name.

Exit status: 0 written, anything else a failure before anything was written.
Requires Python 3.8+, standard library only.
"""

import argparse
import datetime
import hashlib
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
EXAMPLES_JSON = ROOT / "lsltest" / "data" / "lsl_examples.json"     # the examples of `lslcheck --doc NAME --examples`
AVSITTER_REPO = "AVsitter/AVsitter"
AVSITTER_DEST = ROOT / "scripts" / "avsitter"
SOURCE_TXT = "SOURCE.txt"
PAGES = "src/content/docs/script/lsl-reference"
KINDS = ("functions", "events", "constants")
SITE = "https://create.secondlife.com/script/lsl-reference/"
WIKI = "https://wiki.secondlife.com/wiki/"
CC_BY_SA = "https://creativecommons.org/licenses/by-sa/3.0/"
CC0 = "https://creativecommons.org/publicdomain/zero/1.0/"
LSLINT_FLAGS = ["-m", "-s", "-#"]           # the flags test.sh uses for a script with a .expected file
MAX_TARBALL = 50000000
NOISY = "@NOISY@"                            # in a SOURCE.txt text: the number of scripts with diagnostics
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


def wiki_files(read, names, sha, date):
    """The wiki scripts as (file name, bytes), the text of SOURCE.txt, the extra files and a summary."""
    entries, fragments = collect(lambda path: read(path).decode("utf-8").replace("\r\n", "\n"), names)
    if not entries:
        raise ValueError("no complete script found under %s: has the layout of %s changed?" % (PAGES, REPO))
    files = [(e["name"] + ".lsl", (header(e, sha, date[:4]) + e["code"]).encode("utf-8")) for e in entries]
    licenses = sorted(set("CC BY-SA 3.0" if e["wiki"] else "CC0 1.0" for e in entries))
    source = (
        "Source: https://github.com/%s\n"
        "Commit: %s\n"
        "Date: %s\n"
        "Pages: %s/{%s}/*.mdx\n"
        "Scripts: %d complete scripts (%d fragments left out), @NOISY@ with diagnostics in a .expected file\n"
        "Licenses: %s\n" % (REPO, sha, date, PAGES, ",".join(KINDS), len(entries), fragments, ", ".join(licenses)))
    return files, source, {}, "%d scripts, %d fragments left out" % (len(entries), fragments)


_HEADING = re.compile(r"^(#{2,6})[ \t]+(.+?)[ \t]*#*[ \t]*$")
_NOT_NOTES = re.compile(r"^(examples?|see also|useful snippets|helper functions)\b", re.I)
_JSX_LINE = re.compile(r"^\s*(<[A-Za-z/][^>]*>\s*)+$")
_POINTER = re.compile(r"^    \[example \d+: lslcheck --doc \S+ --examples\]$")
_PLACEHOLDER = re.compile(r"^(add additional notes, caveats, or tips here|add example usage here)\.?$", re.I)


def _plain(line):
    """A Markdown line as terminal text: links and images reduced to their text, no bold markers."""
    line = re.sub(r"!\[([^\]]*)\]\([^)]*\)", r"\1", line)
    line = re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", line)
    return line.replace("**", "").rstrip()


def page_notes(text, name):
    """The prose of a reference page as plain text sections: the introduction ("Details") and every
    section but the examples and the links. An LSL code block becomes a pointer to `--examples`, numbered
    like the blocks of code_blocks(); other code is kept, indented."""
    marker = "{/* DO NOT EDIT ABOVE THIS LINE */}"
    before, found, body = text.partition(marker)
    if not found:                                 # no generated part: the prose starts after the front matter
        m = re.match(r"---\n.*?\n---\n", text, re.S)
        before, body = (text[:m.end()], text[m.end():]) if m else ("", text)
    lines = body.split("\n")
    offset = len(code_blocks(before, "lsl"))
    sections = []
    current = {"heading": "Details", "lines": []}
    skip = False
    number = offset
    fence = None                                  # (character, length, language, indentation) inside a block

    def push():
        text_ = "\n".join(current["lines"]).strip("\n")
        text_ = re.sub(r"\n{3,}", "\n\n", text_)
        prose = [l for l in text_.split("\n") if l.strip() and not _POINTER.match(l)]
        if prose and not skip and not _PLACEHOLDER.match(text_.strip()):    # not the empty template of a page
            sections.append({"heading": current["heading"], "text": text_})

    for line in lines:
        if fence:
            close = line.strip()
            if close and close[0] == fence[0] and len(close) >= fence[1] and close == close[0] * len(close):
                fence = None
            elif fence[2] != "lsl" and not skip:
                current["lines"].append("    " + line[min(fence[3], len(line) - len(line.lstrip(" "))):])
            continue
        m = _FENCE.match(line)
        if m:
            lang = m.group(3).lower()
            fence = (m.group(2)[0], len(m.group(2)), lang, len(m.group(1).expandtabs()))
            if lang == "lsl":
                number += 1
                if not skip:
                    current["lines"].append("    [example %d: lslcheck --doc %s --examples]" % (number, name))
            continue
        h = _HEADING.match(line)
        if h and len(h.group(1)) == 2:
            push()
            current = {"heading": _plain(h.group(2)), "lines": []}
            skip = bool(_NOT_NOTES.match(current["heading"]))
            continue
        if skip:
            continue
        if h:
            current["lines"].append(_plain(h.group(2)) + ":")
        elif line.startswith("import ") or _JSX_LINE.match(line) or line.strip().startswith("{/*"):
            continue
        else:
            current["lines"].append(_plain(line))
    push()
    return sections


def lint_status(dest, script):
    """What lslint says about an imported script: "clean", or the counts of its .expected report."""
    expected = dest / (script + ".expected")
    if not expected.exists():
        return "clean"
    m = re.search(r"TOTAL:: Errors: (\d+)\s+Warnings: (\d+)", expected.read_text(encoding="utf-8"))
    if not m:
        return "diagnostics"
    errors, warnings = int(m.group(1)), int(m.group(2))
    parts = []
    if errors:
        parts.append("%d error%s" % (errors, "" if errors == 1 else "s"))
    if warnings:
        parts.append("%d warning%s" % (warnings, "" if warnings == 1 else "s"))
    return ", ".join(parts) or "clean"


def examples_index(read, names, sha, date, dest):
    """Every LSL block of every reference page, fragments included, for `lslcheck --doc NAME --examples`.

    A complete script names its file in the corpus and carries what lslint says about it."""
    pages = {}
    for kind in KINDS:
        folder = "%s/%s/" % (PAGES, kind)
        for path in sorted(n for n in names if n.startswith(folder) and n.endswith(".mdx") and "/" not in n[len(folder):]):
            text = read(path).decode("utf-8").replace("\r\n", "\n")
            blocks = code_blocks(text)
            slug = path[len(folder):-4]
            title = page_title(text, slug)
            notes = page_notes(text, title)
            if not blocks and not notes:
                continue
            wiki = "<WikiAttribution" in text
            entries = []
            for number, code in enumerate(blocks, 1):
                entry = {"code": code, "complete": is_complete(code)}
                if entry["complete"]:
                    entry["script"] = "%s%s_%d" % (PREFIX[kind], slug, number)
                    entry["lslint"] = lint_status(dest, entry["script"])
                entries.append(entry)
            pages[title] = {"url": "%s%s/%s/" % (SITE, kind, slug), "wiki": WIKI + wiki_page(title) if wiki else "",
                            "license": "CC BY-SA 3.0" if wiki else "CC0 1.0", "blocks": entries, "notes": notes}
    return {
        "source": REPO, "commit": sha, "date": date, "copyright": "2007-%s Linden Research, Inc." % date[:4],
        "attribution": ("Content adapted from the Second Life Wiki, copyright 2007-%s Linden Research, Inc., licensed "
                        "under CC BY-SA 3.0 (%s); examples of other pages dedicated to the public domain under CC0 1.0 "
                        "(%s)" % (date[:4], CC_BY_SA, CC0)),
        "examples": pages,
    }


def write_examples(index, path=None):
    path = path or EXAMPLES_JSON
    if path.parent.is_dir():
        _write(path, json.dumps(index, indent=1, sort_keys=True, ensure_ascii=False) + "\n")
        return True
    return False


def refresh_example_status(dest, path=None):
    """After --refresh-expected: what lslint says about each complete script, in lsl_examples.json."""
    path = path or EXAMPLES_JSON
    if not path.exists():
        return False
    index = json.loads(path.read_text(encoding="utf-8"))
    for page in index["examples"].values():
        for block in page["blocks"]:
            if block.get("script"):
                block["lslint"] = lint_status(dest, block["script"])
    return write_examples(index, path)


def avsitter_name(path):
    """Flat, portable file name of an AVsitter script: AVsitter2/Plugins/AVprop/[AV]prop.lsl -> AV-prop.lsl."""
    name = path.rsplit("/", 1)[-1].replace("[AV]", "AV-")
    name = re.sub(r"[^A-Za-z0-9._-]", "", name)
    if path.startswith("AVsitter1/"):
        name = "AVsitter1-" + name
    return name


def lf_sha256(data):
    """SHA-256 of the bytes with CRLF read as LF: a Windows checkout may convert the line ends."""
    return hashlib.sha256(data.replace(b"\r\n", b"\n")).hexdigest()


def avsitter_files(read, names, sha, date):
    """The AVsitter scripts as (file name, bytes), byte for byte, and the body of SOURCE.txt with the manifest."""
    files = []
    manifest = []
    for path in sorted(n for n in names if n.endswith(".lsl")):
        data = read(path)
        if b"mozilla.org/MPL/2.0" not in data[:2000]:          # the notice of LICENSE_script_header
            raise ValueError("%s has no MPL notice at the top: check its license before importing it" % path)
        name = avsitter_name(path)
        if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*\.lsl", name):
            raise ValueError("unexpected file name for %s: %r" % (path, name))
        files.append((name, data))
        manifest.append("%s  %s  %s" % (name, lf_sha256(data), path))
    if not files:
        raise ValueError("no .lsl file found in %s" % AVSITTER_REPO)
    if "LICENSE" not in names:
        raise ValueError("no LICENSE file in %s" % AVSITTER_REPO)
    source = (
        "Source: https://github.com/%s\n"
        "Commit: %s\n"
        "Date: %s\n"
        "License: Mozilla Public License 2.0 (LICENSE in this folder, notice at the top of each script)\n"
        "Scripts: %d, byte for byte as in the commit, @NOISY@ with diagnostics in a .expected file\n"
        "Files (name, SHA-256 with CRLF read as LF, path in the repository):\n%s\n"
        % (AVSITTER_REPO, sha, date, len(files), "\n".join(manifest)))
    return files, source, {"LICENSE": read("LICENSE")}, "%d scripts" % len(files)


SOURCES = {
    "wiki": {"repo": REPO, "dest": lambda: DEST, "wanted": lambda path: path.startswith(PAGES + "/") and path.endswith(".mdx"),
             "build": wiki_files,
             "after": lambda read, names, sha, date, dest: write_examples(examples_index(read, names, sha, date, dest)),
             "refreshed": lambda dest: refresh_example_status(dest)},
    "avsitter": {"repo": AVSITTER_REPO, "dest": lambda: AVSITTER_DEST,
                 "wanted": lambda path: path.endswith(".lsl") or path == "LICENSE", "build": avsitter_files},
}


def check_names(files):
    seen = {}
    for name, data in files:
        key = name.lower()                          # case-insensitive file systems (Windows, macOS)
        if key in seen:
            raise ValueError("two scripts would be named %s" % name)
        seen[key] = name


def read_checkout(folder, wanted):
    """Files, commit and commit date of the HEAD commit of a local git checkout.

    The files are read from the commit (git ls-tree, git cat-file), not from the working tree: the bytes are
    the committed ones whatever the line-end settings of the checkout, and they match the commit recorded."""
    folder = pathlib.Path(folder)

    def git(args, data=None):
        return subprocess.run(["git", "-C", str(folder)] + args, input=data, check=True, capture_output=True).stdout

    sha = git(["rev-parse", "HEAD"]).decode("ascii").strip()
    # in UTC, like the GitHub API of a download: %cI is in the committer's time zone, which can be another day
    stamp = int(git(["log", "-1", "--format=%ct"]).decode("ascii").strip())
    date = datetime.datetime.fromtimestamp(stamp, datetime.timezone.utc).strftime("%Y-%m-%d")
    blobs = {}
    for entry in git(["ls-tree", "-r", "-z", "HEAD"]).split(b"\0"):
        if entry:
            meta, path = entry.split(b"\t", 1)
            mode, kind, oid = meta.split()
            path = path.decode("utf-8")
            if kind == b"blob" and wanted(path):
                blobs[path] = oid.decode("ascii")
    out = git(["cat-file", "--batch"], "".join(oid + "\n" for oid in blobs.values()).encode("ascii"))
    files = {}
    pos = 0
    for path in blobs:                          # cat-file answers in the order it was asked: "<oid> blob <size>"
        end = out.index(b"\n", pos)
        size = int(out[pos:end].split()[2])
        files[path] = out[end + 1:end + 1 + size]
        pos = end + 1 + size + 1
    return files.__getitem__, list(files), sha, date


def read_tarball(data, wanted):
    """Files of a GitHub tarball (top folder <repo>-<sha>/), read in memory: nothing is extracted to disk."""
    files = {}
    with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as tar:
        for member in tar:
            parts = member.name.split("/", 1)
            if len(parts) == 2 and member.isfile() and ".." not in parts[1].split("/") and wanted(parts[1]):
                files[parts[1]] = tar.extractfile(member).read()
    return files.__getitem__, list(files)


def download(repo, ref, wanted):
    """Commit, date and files of a ref of a GitHub repository, from the GitHub API and the commit's tarball."""
    commit = json.loads(fetch("https://api.github.com/repos/%s/commits/%s" % (repo, urllib.parse.quote(ref, safe="/"))))
    sha = commit["sha"]
    if not _SHA.fullmatch(sha):
        raise ValueError("unexpected commit sha from the GitHub API: %r" % sha)
    date = commit["commit"]["committer"]["date"][:10]
    data = fetch("https://codeload.github.com/%s/tar.gz/%s" % (repo, sha), MAX_TARBALL)
    read, names = read_tarball(data, wanted)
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
        text = re.sub(r", \d+ with diagnostics", ", %d with diagnostics" % len(noisy), path.read_text(encoding="utf-8"))
        _write(path, text)
    return noisy


def write_all(files, source, extras, lslint, dest):
    """Write the scripts byte for byte and the extra files, record the .expected files, remove stale ones."""
    check_names(files)
    dest.mkdir(parents=True, exist_ok=True)
    keep = set()
    noisy = []
    for name, data in files:
        lsl = dest / name
        with open(str(lsl), "wb") as handle:
            handle.write(data)
        keep.add(name)
        if record(lslint, lsl):
            keep.add(lsl.stem + ".expected")
            noisy.append(lsl.stem)
    for name, data in extras.items():
        with open(str(dest / name), "wb") as handle:
            handle.write(data)
    removed = []
    for old in sorted(dest.iterdir()):
        if old.suffix in (".lsl", ".expected") and old.name not in keep:
            old.unlink()
            removed.append(old.name)
    _write(dest / SOURCE_TXT, source.replace(NOISY, str(len(noisy))))
    return noisy, removed


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--source", choices=sorted(SOURCES), help="what to import (default: wiki)")
    src = ap.add_mutually_exclusive_group()
    src.add_argument("--ref", help="git ref of the source to import (default: the commit pinned in its %s)" % SOURCE_TXT)
    src.add_argument("--from-dir", help="a local git checkout of the source instead of downloading")
    src.add_argument("--refresh-expected", action="store_true",
                     help="keep the scripts, only run lslint again and rewrite the .expected files (offline); "
                          "every source unless --source is given")
    ap.add_argument("--lslint", help="the lslint binary (default: lslint or lslint.exe in this folder)")
    args = ap.parse_args(argv)

    lslint = find_lslint(args.lslint)
    if lslint is None:
        sys.exit("lslint not found: build it first (make, or build_win64.cmd) or pass --lslint")
    if args.refresh_expected:
        for key in [args.source] if args.source else sorted(SOURCES):
            dest = SOURCES[key]["dest"]()
            if dest.is_dir():
                noisy = refresh_expected(lslint, dest)
                if "refreshed" in SOURCES[key]:
                    SOURCES[key]["refreshed"](dest)
                print("%s: with diagnostics (review their .expected file): %s" % (key, ", ".join(noisy) or "none"))
        return 0
    source = SOURCES[args.source or "wiki"]
    dest = source["dest"]()
    if args.from_dir:
        read, names, sha, date = read_checkout(args.from_dir, source["wanted"])
    else:
        ref = args.ref or pinned_commit(dest)
        if ref is None:
            sys.exit("no commit pinned in %s: pass --ref or --from-dir" % (dest / SOURCE_TXT))
        read, names, sha, date = download(source["repo"], ref, source["wanted"])
    try:
        files, text, extras, summary = source["build"](read, names, sha, date)
        check_names(files)
    except ValueError as err:
        sys.exit(str(err))
    noisy, removed = write_all(files, text, extras, lslint, dest)
    if "after" in source:
        source["after"](read, names, sha, date, dest)
    print("%s %s (%s): %s" % (source["repo"], sha[:12], date, summary))
    print("with diagnostics (review their .expected file): %s" % (", ".join(noisy) or "none"))
    if removed:
        print("removed: %s" % ", ".join(removed))
    return 0


if __name__ == "__main__":
    sys.exit(main())
