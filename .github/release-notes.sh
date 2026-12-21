#!/bin/sh
# Release notes of one version, in Markdown: its ChangeLog entry, then how to get the binaries.
# The release workflow puts them above the list of pull requests GitHub generates.
# Usage: sh .github/release-notes.sh 1.5.1 [ChangeLog]
# Exit status 3 when the ChangeLog has no entry for the version.
set -e
version="$1"
changelog="${2:-ChangeLog}"
if [ -z "$version" ]; then
  echo "usage: sh .github/release-notes.sh VERSION [ChangeLog]" >&2
  exit 2
fi
body=$(awk -v v="$version" '
  /^[0-9]+\.[0-9]+(\.[0-9]+)*: / { if (found) exit; if (index($0, v ": ") == 1) found = 1; next }
  !found { next }
  /^\t- / { if (item != "") print item; item = "- " substr($0, 4); next }
  /^\t  / { item = item " " substr($0, 4); next }
  END { if (item != "") print item; if (!found) exit 3 }
' "$changelog") || exit 3
printf '## lslint, AI-assisted edition %s\n\n%s\n\n' "$version" "$body"
printf '### Downloads\n\n'
printf 'Binaries for Linux x64, macOS Intel and Apple Silicon, Windows x64. `SHA256SUMS.txt` holds their\n'
printf 'checksums, and `lslcheck` uses it to verify what it downloads. `lslcheck` 1.4.0 and later pick up\n'
printf 'a new release on their own, at most once a day.\n'
